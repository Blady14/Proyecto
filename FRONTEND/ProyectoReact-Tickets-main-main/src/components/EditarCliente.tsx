import { useEffect, useState, type ChangeEvent } from "react"
import { useNavigate, useParams } from "react-router"
import Swal from "sweetalert2"
import {
  Container,
  Row,
  Col,
  Form,
  FormGroup,
  Label,
  Input,
  Button
} from "reactstrap"
import { appsettings } from "../settings/appsetings"
import type { ICliente } from "../Interfaces/ICliente"

const initialICliente: ICliente = {
  codigoCliente: 0,
  nombreCliente: "",
  apellidoCliente: "",
  correoCliente: "",
  direccionCliente: "",
  codigoEstado: 1
};

export function EditarCliente() {
  const { id } = useParams<{ id: string }>();
  const [cliente, setCliente] = useState<ICliente>(initialICliente);
  const [cargando, setCargando] = useState<boolean>(true);
  const navigate = useNavigate();

  /** 🔹 Cargar cliente al montar el componente */
  useEffect(() => {
    const obtenerCliente = async () => {
      try {
        const response = await fetch(`${appsettings.apiUrl}Clientes/ObtenerCodigo/${id}`);
        if (!response.ok) throw new Error("Error al obtener el cliente");
        const data: ICliente | ICliente[] = await response.json();
        if (Array.isArray(data) && data.length > 0) {
          setCliente(data[0]);
        } else if (!Array.isArray(data)) {
          setCliente(data);
        }
      } catch (error) {
        console.error(error);
        Swal.fire("Error", "No se pudo cargar la información del cliente", "error");
      } finally {
        setCargando(false);
      }
    };

    if (id) {
      obtenerCliente();
    }
  }, [id]);

  /** 🔹 Actualizar el estado cuando cambian los inputs */
  const inputChangeValue = (event: ChangeEvent<HTMLInputElement>) => {
    const inputName = event.target.name;
    const inputValue = event.target.value;  
    setCliente({
      ...cliente,
      [inputName]: inputName === "codigoCliente" || inputName === "codigoEstado" 
        ? Number(inputValue) 
        : inputValue
    }); 
  };

  /** 🔹 Guardar cambios */
  const guardar = async () => {
    try {
      const response = await fetch(`${appsettings.apiUrl}Clientes/Editar`, {
        method: "PUT",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(cliente),
      });

      if (!response.ok) throw new Error("Error al guardar");

      Swal.fire({
        title: "Éxito",
        text: "Cliente editado correctamente",
        icon: "success",
        timer: 4000,
        showConfirmButton: false,
      });

      navigate("/lista");
    } catch (error) {
      console.error(error);
      Swal.fire("Error", "No se pudo editar el cliente", "error");
    }
  };

  /** 🔹 Regresar */
  const volver = () => navigate("/lista");

  if (cargando) {
    return (
      <Container className="mt-5 text-center">
        <h5>Cargando cliente...</h5>
      </Container>
    );
  }

  return (
    <Container className="mt-5">
      <Row>
        <Col sm={{ size: 8, offset: 2 }}>
          <h4>Editar Cliente</h4>
          <hr />
          <Form>
            <FormGroup>
              <Label for="codigoCliente">Código Cliente</Label>
              <Input type="text" name="codigoCliente" onChange={inputChangeValue} value={cliente.codigoCliente || ""} readOnly />
            </FormGroup>

            <FormGroup>
              <Label for="nombreCliente">Nombre</Label>
              <Input type="text" name="nombreCliente" onChange={inputChangeValue} value={cliente.nombreCliente} />
            </FormGroup>

            <FormGroup>
              <Label for="apellidoCliente">Apellidos</Label>
              <Input type="text" name="apellidoCliente" onChange={inputChangeValue} value={cliente.apellidoCliente} />
            </FormGroup>

            <FormGroup>
              <Label for="correoCliente">Correo</Label>
              <Input type="email" name="correoCliente" onChange={inputChangeValue} value={cliente.correoCliente} />
            </FormGroup>

            <FormGroup>
              <Label for="direccionCliente">Dirección</Label>
              <Input type="text" name="direccionCliente" onChange={inputChangeValue} value={cliente.direccionCliente} />
            </FormGroup>

            <FormGroup>
              <Label for="codigoEstado">Estado</Label>
              <Input type="number" name="codigoEstado" onChange={inputChangeValue} value={cliente.codigoEstado} />
            </FormGroup>
          </Form>

          <div className="d-flex justify-content-end mt-3">
            <Button color="primary" className="me-3" onClick={guardar}>
              Guardar
            </Button>
            <Button color="secondary" onClick={volver}>
              Volver
            </Button>
          </div>
        </Col>
      </Row>
    </Container>
  )
}