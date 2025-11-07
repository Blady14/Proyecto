import { useState, type ChangeEvent } from "react"
import { appsettings } from "../../settings/appsetings"
import { useNavigate } from "react-router"
import Swal from "sweetalert2"
import { Container, Row, Col, Form, FormGroup, Button, Label, Input } from "reactstrap"    
import type { ICategoria } from "../../Interfaces/ICategoria"


const initialICategoria = {  
  nombreCategoria: "",
  descripcionCategoria: "",    
  codigoEstado: 1
}


export function NuevaCategoria(){
     const navigate = useNavigate();
     const [categorias, setCategorias] = useState<ICategoria>(initialICategoria);
     
     const inputChangeValue = (event: ChangeEvent<HTMLInputElement>) => {
          const inputName = event.target.name;
          const inputValue = event.target.value;
          setCategorias({
               ...categorias,
               [inputName]: inputName === "codigoEstado" 
                    ? Number(inputValue) 
                    : inputValue
          })
     }

     const guardar = async () => {
          try {
               const response = await fetch(`${appsettings.apiUrl}Categorias/Crear`, {
                    method: 'POST',
                    headers: {
                         'Content-Type': 'application/json'
                    },
                    body: JSON.stringify(categorias)
               })
               if (response.ok) {
                    Swal.fire({
                         title: "Éxito",
                         text: "Categoría creada correctamente",
                         icon: "success",
                         timer: 3000,
                         showConfirmButton: false
                    });
                    navigate("/categorias/listacategoria")
               } else {
                    Swal.fire({
                         title: "Error!",
                         text: "No se pudo guardar la categoría",
                         icon: "error"
                    });
               }
          } catch (error) {
               console.error(error);
               Swal.fire({
                    title: "Error!",
                    text: "No se pudo guardar la categoría",
                    icon: "error"
               });
          }
     }

     const volver = () => {
          navigate("/categorias/listacategoria")
     }

    return(
         <Container className="mt-5">
               <Row>
                    <Col sm={{size:8, offset:2}}>
                         <h4>Nueva Categoria</h4>
                         <hr/>
                         <Form>
                              <FormGroup>
                                   <Label for="nombreCategoria">Nombre</Label>
                                   <Input type="text" name="nombreCategoria" onChange={inputChangeValue} value={categorias.nombreCategoria} />
                              </FormGroup>
                              <FormGroup>
                                   <Label for="descripcionCategoria">Descripción Categoría</Label>
                                   <Input type="text" name="descripcionCategoria" onChange={inputChangeValue} value={categorias.descripcionCategoria} />
                              </FormGroup>
                              <FormGroup>
                                   <Label for="codigoEstado">Estado</Label>
                                   <Input type="number" name="codigoEstado" onChange={inputChangeValue} value={categorias.codigoEstado} />
                              </FormGroup>                        
                         </Form>
                         <div className="d-flex justify-content-end mt-3">
                              <Button color="primary" className="me-3" onClick={guardar}>Guardar</Button>
                              <Button color="secondary" onClick={volver}>Volver</Button>
                         </div>
                    </Col>
               </Row>
         </Container>
     )
}