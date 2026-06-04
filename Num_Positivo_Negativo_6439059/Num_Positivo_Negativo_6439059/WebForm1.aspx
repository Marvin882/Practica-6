<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Num_Positivo_Negativo_6439059.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
  <style>
        body { 
            background-color: #f3f4f6; 
            font-family: 'Times New Roman', system-ui, -apple-system, sans-serif; 
        }
        .main-container { 
            margin-top: 3rem; 
            margin-bottom: 3rem; 
        }
        .custom-card { 
            border: none; 
            border-radius: 12px; 
            box-shadow: 0 8px 25px rgba(0,0,0,0.05); 
            background-color: #ffffff;
        }
        .custom-card .card-header {
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container main-container">
            <div class="row g-4 justify-content-center">
                
                <div class="col-md-5">
                    <div class="card custom-card">
                        <div class="card-header bg-dark text-white text-center py-3">
                            <h5 class="mb-0"><i class="fa-solid fa-calculator text-info me-2"></i>Algoritmo de Números</h5>
                            <small class="text-secondary">Carnet: 6439059</small>
                        </div>
                        <div class="card-body p-4">
                            <p class="text-muted text-center small mb-4">Ingresa un número para analizarlo y registrarlo en SportsPlay_DB.</p>
                            
                            <div class="mb-4">
                                <label class="form-label fw-semibold text-secondary">Escribe el número:</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light"><i class="fa-solid fa-arrow-right-left"></i></span>
                                    <asp:TextBox ID="txtNumero" runat="server" CssClass="form-control form-control-lg text-center fw-bold" Type="number" step="any" placeholder="0.00" required="required"></asp:TextBox>
                                </div>
                            </div>
                            
                            <div class="d-grid mb-4">
                                <asp:Button ID="btnEvaluar" runat="server" Text="Analizar y Guardar" CssClass="btn btn-primary btn-lg shadow-sm" OnClick="btnEvaluar_Click" />
                            </div>

                            <asp:Panel ID="pnlResultado" runat="server" Visible="false">
                                <div id="divAlerta" runat="server" class="alert text-center mb-0" role="alert">
                                    <asp:Literal ID="litMensaje" runat="server"></asp:Literal>
                                </div>
                            </asp:Panel>
                        </div>
                    </div>
                </div>

                <div class="col-md-7">
                    <div class="card custom-card">
                        <div class="card-header bg-secondary text-white py-3">
                            <h5 class="mb-0"><i class="fa-solid fa-clock-rotate-left me-2"></i>Historial guardado en la BD</h5>
                        </div>
                        <div class="card-body p-0">
                            
                            <asp:SqlDataSource ID="SqlDataSourceHistorial" runat="server"
                                ConnectionString="<%$ ConnectionStrings:SportsPlay_DB %>"
                                SelectCommand="SELECT * FROM HistorialNumeros ORDER BY FechaRegistro DESC">
                            </asp:SqlDataSource>

                            <div class="table-responsive">
                                <asp:GridView ID="gvHistorial" runat="server" DataSourceID="SqlDataSourceHistorial" 
                                    AutoGenerateColumns="False" DataKeyNames="Id" 
                                    CssClass="table table-striped table-hover align-middle mb-0">
                                    <Columns>
                                        <asp:BoundField DataField="Id" HeaderText="ID" InsertVisible="False" ReadOnly="True" HeaderStyle-CssClass="ps-3 text-secondary" ItemStyle-CssClass="ps-3 text-secondary"/>
                                        <asp:BoundField DataField="Numero_Evaluado" HeaderText="Número" HeaderStyle-CssClass="fw-bold text-dark" ItemStyle-CssClass="fw-bold"/>
                                        <asp:TemplateField HeaderText="Resultado">
                                            <ItemTemplate>
                                                <span class='<%# Eval("Resultado").ToString() == "POSITIVO" ? "badge bg-success px-3 py-2" : Eval("Resultado").ToString() == "NEGATIVO" ? "badge bg-danger px-3 py-2" : "badge bg-info text-dark px-3 py-2" %>'>
                                                    <%# Eval("Resultado") %>
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="FechaRegistro" HeaderText="Fecha y Hora" DataFormatString="{0:dd/MM/yyyy HH:mm}" ItemStyle-CssClass="text-muted" />
                                    </Columns>
                                    <EmptyDataTemplate>
                                        <div class="p-4 text-center text-muted">
                                            <i class="fa-regular fa-folder-open fs-3 d-block mb-2 text-secondary"></i>
                                            No hay números registrados en el historial todavía.
                                        </div>
                                    </EmptyDataTemplate>
                                </asp:GridView>
                            </div>

                        </div>
                    </div>
                </div>

            </div>
        </div>
    </form>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
