<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Crud2_6439059.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<title></title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container crud-container">
            
            <asp:SqlDataSource ID="SqlDataSourceAlumno" runat="server"
                ConnectionString="<%$ ConnectionStrings:SportsPlay_DB %>"
                SelectCommand="SELECT * FROM Alumno"
                InsertCommand="INSERT INTO Alumno (CodigoAlumno, PrimerNombre, SegundoNombre, PrimerApellido, SegundoApellido, Edad, Direccion) VALUES (@CodigoAlumno, @PrimerNombre, @SegundoNombre, @PrimerApellido, @SegundoApellido, @Edad, @Direccion)"
                UpdateCommand="UPDATE Alumno SET PrimerNombre=@PrimerNombre, SegundoNombre=@SegundoNombre, PrimerApellido=@PrimerApellido, SegundoApellido=@SegundoApellido, Edad=@Edad, Direccion=@Direccion WHERE CodigoAlumno=@CodigoAlumno"
                DeleteCommand="DELETE FROM Alumno WHERE CodigoAlumno=@CodigoAlumno">
                <InsertParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PrimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PrimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceMateria" runat="server"
                ConnectionString="<%$ ConnectionStrings:SportsPlay_DB %>"
                SelectCommand="SELECT * FROM Materia"
                InsertCommand="INSERT INTO Materia (CodigoMateria, NombreMateria, UV, Prerrequisitos) VALUES (@CodigoMateria, @NombreMateria, @UV, @Prerrequisitos)"
                UpdateCommand="UPDATE Materia SET NombreMateria=@NombreMateria, UV=@UV, Prerrequisitos=@Prerrequisitos WHERE CodigoMateria=@CodigoMateria"
                DeleteCommand="DELETE FROM Materia WHERE CodigoMateria=@CodigoMateria">
                <InsertParameters>
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerrequisitos" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerrequisitos" Type="String" />
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>


            <div class="card crud-card">
                <div class="card-header bg-dark text-white py-3">
                    <h4 class="mb-0"><i class="fa-solid fa-graduation-cap text-warning me-2"></i> Control de Registros Académicos</h4>
                </div>
                
                <ul class="nav nav-tabs bg-light" id="academicTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="alumnos-tab" data-bs-toggle="tab" data-bs-target="#alumnos-pane" type="button" role="tab"><i class="fa-solid fa-user-graduate me-2"></i>Alumnos</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="materias-tab" data-bs-toggle="tab" data-bs-target="#materias-pane" type="button" role="tab"><i class="fa-solid fa-book me-2"></i>Materias</button>
                    </li>
                </ul>

                <div class="tab-content" id="academicTabsContent">
                    
                    <div class="tab-pane fade show active p-3" id="alumnos-pane" role="tabpanel">
                        <div class="table-responsive">
                            <asp:ListView ID="ListViewAlumnos" runat="server" DataSourceID="SqlDataSourceAlumno" DataKeyNames="CodigoAlumno" InsertItemPosition="LastItem">
                                <LayoutTemplate>
                                    <table class="table table-hover table-custom">
                                        <thead class="table-secondary">
                                            <tr>
                                                <th>Código</th>
                                                <th>Primer Nombre</th>
                                                <th>Segundo Nombre</th>
                                                <th>Primer Apellido</th>
                                                <th>Segundo Apellido</th>
                                                <th>Edad</th>
                                                <th>Dirección</th>
                                                <th class="col-acciones">Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr runat="server" id="itemPlaceholder" />
                                        </tbody>
                                    </table>
                                </LayoutTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-bold text-secondary"><%# Eval("CodigoAlumno") %></td>
                                        <td><%# Eval("PrimerNombre") %></td>
                                        <td><%# Eval("SegundoNombre") %></td>
                                        <td><%# Eval("PrimerApellido") %></td>
                                        <td><%# Eval("SegundoApellido") %></td>
                                        <td><%# Eval("Edad") %></td>
                                        <td><%# Eval("Direccion") %></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnEditar" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-outline-warning me-1"><i class="fa-solid fa-pen"></i></asp:LinkButton>
                                            <asp:LinkButton ID="btnEliminar" runat="server" CommandName="Delete" CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('¿Eliminar alumno?');"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <tr class="fila-edicion">
                                        <td class="fw-bold"><%# Eval("CodigoAlumno") %></td>
                                        <td><asp:TextBox ID="txtPNombre" runat="server" Text='<%# Bind("PrimerNombre") %>' CssClass="form-control form-control-sm" maxlength="20" required="required" /></td>
                                        <td><asp:TextBox ID="txtSNombre" runat="server" Text='<%# Bind("SegundoNombre") %>' CssClass="form-control form-control-sm" maxlength="20" /></td>
                                        <td><asp:TextBox ID="txtPApellido" runat="server" Text='<%# Bind("PrimerApellido") %>' CssClass="form-control form-control-sm" maxlength="20" required="required" /></td>
                                        <td><asp:TextBox ID="txtSApellido" runat="server" Text='<%# Bind("SegundoApellido") %>' CssClass="form-control form-control-sm" maxlength="20" /></td>
                                        <td><asp:TextBox ID="txtEdad" runat="server" Text='<%# Bind("Edad") %>' CssClass="form-control form-control-sm" Type="number" min="0" max="120" /></td>
                                        <td><asp:TextBox ID="txtDireccion" runat="server" Text='<%# Bind("Direccion") %>' CssClass="form-control form-control-sm" maxlength="100" /></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnActualizar" runat="server" CommandName="Update" CssClass="btn btn-sm btn-success me-1"><i class="fa-solid fa-floppy-disk"></i></asp:LinkButton>
                                            <asp:LinkButton ID="btnCancelar" runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-secondary"><i class="fa-solid fa-xmark"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <tr class="fila-insercion">
                                        <td><asp:TextBox ID="txtCodigoIns" runat="server" Text='<%# Bind("CodigoAlumno") %>' CssClass="form-control form-control-sm" placeholder="CHAR(8)" maxlength="8" required="required" /></td>
                                        <td><asp:TextBox ID="txtPNombreIns" runat="server" Text='<%# Bind("PrimerNombre") %>' CssClass="form-control form-control-sm" placeholder="Obligatorio" maxlength="20" required="required" /></td>
                                        <td><asp:TextBox ID="txtSNombreIns" runat="server" Text='<%# Bind("SegundoNombre") %>' CssClass="form-control form-control-sm" placeholder="Opcional" maxlength="20" /></td>
                                        <td><asp:TextBox ID="txtPApellidoIns" runat="server" Text='<%# Bind("PrimerApellido") %>' CssClass="form-control form-control-sm" placeholder="Obligatorio" maxlength="20" required="required" /></td>
                                        <td><asp:TextBox ID="txtSApellidoIns" runat="server" Text='<%# Bind("SegundoApellido") %>' CssClass="form-control form-control-sm" placeholder="Opcional" maxlength="20" /></td>
                                        <td><asp:TextBox ID="txtEdadIns" runat="server" Text='<%# Bind("Edad") %>' CssClass="form-control form-control-sm" Type="number" placeholder="Edad" min="0" max="120" /></td>
                                        <td><asp:TextBox ID="txtDireccionIns" runat="server" Text='<%# Bind("Direccion") %>' CssClass="form-control form-control-sm" placeholder="Dirección..." maxlength="100" /></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnInsertar" runat="server" CommandName="Insert" CssClass="btn btn-sm btn-primary me-1"><i class="fa-solid fa-plus"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </InsertItemTemplate>
                            </asp:ListView>
                        </div>
                    </div>

                    <div class="tab-pane fade p-3" id="materias-pane" role="tabpanel">
                        <div class="table-responsive">
                            <asp:ListView ID="ListViewMaterias" runat="server" DataSourceID="SqlDataSourceMateria" DataKeyNames="CodigoMateria" InsertItemPosition="LastItem">
                                <LayoutTemplate>
                                    <table class="table table-hover table-custom">
                                        <thead class="table-secondary">
                                            <tr>
                                                <th>Código Materia</th>
                                                <th>Nombre de Materia</th>
                                                <th>UV (Unidades Valorativas)</th>
                                                <th>Prerrequisitos</th>
                                                <th class="col-acciones">Acciones</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr runat="server" id="itemPlaceholder" />
                                        </tbody>
                                    </table>
                                </LayoutTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-bold text-secondary"><%# Eval("CodigoMateria") %></td>
                                        <td><%# Eval("NombreMateria") %></td>
                                        <td><span class="badge bg-info text-dark"><%# Eval("UV") %> UV</span></td>
                                        <td><%# Eval("Prerrequisitos") %></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnEditarM" runat="server" CommandName="Edit" CssClass="btn btn-sm btn-outline-warning me-1"><i class="fa-solid fa-pen"></i></asp:LinkButton>
                                            <asp:LinkButton ID="btnEliminarM" runat="server" CommandName="Delete" CssClass="btn btn-sm btn-outline-danger" OnClientClick="return confirm('¿Eliminar materia?');"><i class="fa-solid fa-trash"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <tr class="fila-edicion">
                                        <td class="fw-bold"><%# Eval("CodigoMateria") %></td>
                                        <td><asp:TextBox ID="txtNombreMat" runat="server" Text='<%# Bind("NombreMateria") %>' CssClass="form-control form-control-sm" maxlength="25" /></td>
                                        <td><asp:TextBox ID="txtUV" runat="server" Text='<%# Bind("UV") %>' CssClass="form-control form-control-sm" Type="number" min="0" max="10" /></td>
                                        <td><asp:TextBox ID="txtPrereq" runat="server" Text='<%# Bind("Prerrequisitos") %>' CssClass="form-control form-control-sm" maxlength="150" /></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnActualizarM" runat="server" CommandName="Update" CssClass="btn btn-sm btn-success me-1"><i class="fa-solid fa-floppy-disk"></i></asp:LinkButton>
                                            <asp:LinkButton ID="btnCancelarM" runat="server" CommandName="Cancel" CssClass="btn btn-sm btn-secondary"><i class="fa-solid fa-xmark"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </EditItemTemplate>
                                <InsertItemTemplate>
                                    <tr class="fila-insercion">
                                        <td><asp:TextBox ID="txtCodigoMatIns" runat="server" Text='<%# Bind("CodigoMateria") %>' CssClass="form-control form-control-sm" placeholder="CHAR(5)" maxlength="5" required="required" /></td>
                                        <td><asp:TextBox ID="txtNombreMatIns" runat="server" Text='<%# Bind("NombreMateria") %>' CssClass="form-control form-control-sm" placeholder="Ej: Matemáticas" maxlength="25" /></td>
                                        <td><asp:TextBox ID="txtUVIns" runat="server" Text='<%# Bind("UV") %>' CssClass="form-control form-control-sm" Type="number" placeholder="Valor UV" min="0" max="10" /></td>
                                        <td><asp:TextBox ID="txtPrereqIns" runat="server" Text='<%# Bind("Prerrequisitos") %>' CssClass="form-control form-control-sm" placeholder="Ninguno / Código" maxlength="150" /></td>
                                        <td class="celda-acciones">
                                            <asp:LinkButton ID="btnInsertarM" runat="server" CommandName="Insert" CssClass="btn btn-sm btn-primary me-1"><i class="fa-solid fa-plus"></i></asp:LinkButton>
                                        </td>
                                    </tr>
                                </InsertItemTemplate>
                            </asp:ListView>
                        </div>
                    </div>

                </div>
            </div>

        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
