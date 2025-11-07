import { useEffect, useState } from "react"
import { appsettings } from "../../settings/appsetings"
import { Link } from "react-router"
import Swal from "sweetalert2"
import type { ICategoria } from "../../Interfaces/ICategoria"
import { Container, Row, Col, Table, Button } from "reactstrap"

export function ListaCategoria() {
     const [categorias, setCategorias] = useState<ICategoria[]>([]);

     const obtenerCategorias = async () => {
          try {
               const response = await fetch(`${appsettings.apiUrl}Categorias/Obtener`)
               if (response.ok) {
                    const data = await response.json();
                    setCategorias(data)
               }
          } catch (error) {
               console.error("Error al obtener categorías:", error);
               Swal.fire("Error", "No se pudo cargar la lista de categorías.", "error")
          }
     }

     useEffect(() => {
          obtenerCategorias()
     }, [])

     const Eliminar = (id: number) => {
          Swal.fire({
               title: "¿Estás seguro?",
               text: "Se eliminará la categoría seleccionada.",
               icon: "warning",
               showCancelButton: true,
               confirmButtonColor: "#3085d6",
               cancelButtonColor: "#d33",
               confirmButtonText: "Sí, eliminar"
          }).then(async (result) => {
               if (result.isConfirmed) {
                    const response = await fetch(`${appsettings.apiUrl}Categorias/Eliminar/${id}`, { method: "DELETE" })
                    if (response.ok) {
                         Swal.fire("Eliminado!", "La categoría fue eliminada correctamente.", "success")
                         await obtenerCategorias()
                    } else {
                         Swal.fire("Error", "No se pudo eliminar la categoría.", "error")
                    }
               }
          });
     }

     return (
          <Container className="mt-5">
               <Row>
                    <Col sm={{ size: 8, offset: 2 }}>
                         <h4>Lista de categorias</h4>
                         <hr />
                         <Link className="btn btn-success mb-3" to="/categorias/nuevacategoria" >Nueva categoria</Link>

                         <Table bordered>
                              <thead>
                                   <tr>
                                        <th>Codigo</th>
                                        <th>Nombre Categoria</th>
                                        <th>Descripcion Categoria</th>
                                        <th>Acciones</th>                                        
                                   </tr>
                              </thead>
                              <tbody>
                                   {categorias.length > 0 ? (
                                        categorias.map((item) => (
                                             <tr key={item.codigoCategoria}>
                                                  <td>{item.codigoCategoria}</td>
                                                  <td>{item.nombreCategoria}</td>
                                                  <td>{item.descripcionCategoria}</td>                                                                                                
                                                  <td>
                                                       <Link className="btn btn-primary me-2" to={`/categorias/editarcategoria/${item.codigoCategoria}`} >Editar</Link>
                                                       <Button color="danger" onClick={() => Eliminar(item.codigoCategoria!)}>
                                                            Eliminar
                                                       </Button>
                                                  </td>
                                             </tr>
                                        ))
                                   ) : (
                                        <tr>
                                             <td colSpan={4} className="text-center">
                                                  No hay categorías disponibles.
                                             </td>
                                        </tr>
                                   )}
                              </tbody>
                         </Table>
                    </Col>
               </Row>
          </Container>
     )
}