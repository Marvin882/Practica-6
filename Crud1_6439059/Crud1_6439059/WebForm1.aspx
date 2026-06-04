<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Crud1_6439059.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <title></title>
</head>
<body class="bg-light">
    <form id="form1" runat="server">
        <div class="container crud-container">
            
            <div class="card crud-card">
                <div class="card-header bg-primary text-white">
                    <h3 class="card-title mb-0">Gestión de Empleados</h3>
                </div>
                <div class="card-body">
                    
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:SportsPlay_DB %>"
                        SelectCommand="SELECT * FROM Empleados"
                        InsertCommand="INSERT INTO Empleados (Nombre, Cargo, Sueldo) VALUES (@Nombre, @Cargo, @Sueldo)"
                        UpdateCommand="UPDATE Empleados SET Nombre=@Nombre, Cargo=@Cargo, Sueldo=@Sueldo WHERE Id=@Id"
                        DeleteCommand="DELETE FROM Empleados WHERE Id=@Id">
                        
                        <InsertParameters>
                            <asp:Parameter Name="Nombre" Type="String" />
                            <asp:Parameter Name="Cargo" Type="String" />
                            <asp:Parameter Name="Sueldo" Type="Decimal" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Nombre" Type="String" />
                            <asp:Parameter Name="Cargo" Type="String" />
                            <asp:Parameter Name="Sueldo" Type="Decimal" />
                            <asp:Parameter Name="Id" Type="Int32"/>
                        </UpdateParameters>
                        <DeleteParameters>
                            <asp:Parameter Name="Id" Type="Int32" />
                        </DeleteParameters>
                    </asp:SqlDataSource>

                    <div class="table-responsive">
                        <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                            DataKeyNames="Id" InsertItemPosition="LastItem">
                            
                            <LayoutTemplate>
                                <table class="table table-striped table-hover table-empleados">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Nombre</th>
                                            <th>Cargo</th>
                                            <th>Sueldo</th>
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
                                    <td><%# Eval("Nombre") %></td>
                                    <td><%# Eval("Cargo") %></td>
                                    <td><%# string.Format("{0:C}", Eval("Sueldo")) %></td>
                                    <td class="celda-acciones">
                                        <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-sm btn-warning me-1" />
                                        <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-sm btn-danger" OnClientClick="return confirm('¿De verdad quieres eliminar este empleado?');" />
                                    </td>
                                </tr>
                            </ItemTemplate>

                            <EditItemTemplate>
                                <tr class="fila-edicion">
                                    <td><asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" /></td>
                                    <td><asp:TextBox ID="txtCargo" runat="server" Text='<%# Bind("Cargo") %>' CssClass="form-control form-control-sm" /></td>
                                    <td><asp:TextBox ID="txtSueldo" runat="server" Text='<%# Bind("Sueldo") %>' CssClass="form-control form-control-sm" Type="number" step="0.01" /></td>
                                    <td class="celda-acciones">
                                        <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Guardar" CssClass="btn btn-sm btn-success me-1" />
                                        <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-sm btn-secondary" />
                                    </td>
                                </tr>
                            </EditItemTemplate>

                            <InsertItemTemplate>
                                <tr class="fila-insercion">
                                    <td><asp:TextBox ID="txtNombreInsert" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control form-control-sm" placeholder="Ej: Juan Pérez" /></td>
                                    <td><asp:TextBox ID="txtCargoInsert" runat="server" Text='<%# Bind("Cargo") %>' CssClass="form-control form-control-sm" placeholder="Ej: Desarrollador" /></td>
                                    <td><asp:TextBox ID="txtSueldoInsert" runat="server" Text='<%# Bind("Sueldo") %>' CssClass="form-control form-control-sm" Type="number" step="0.01" placeholder="0.00" /></td>
                                    <td class="celda-acciones">
                                        <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Agregar" CssClass="btn btn-sm btn-primary me-1" />
                                        <asp:Button ID="btnCancelarInsert" runat="server" CommandName="Cancel" Text="Limpiar" CssClass="btn btn-sm btn-secondary" />
                                    </td>
                                </tr>
                            </InsertItemTemplate>

                        </asp:ListView>
                    </div>

                </div>
            </div>

        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
