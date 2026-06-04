using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace Num_Positivo_Negativo_6439059
{
	public partial class WebForm1 : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

		}
        protected void btnEvaluar_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtNumero.Text))
            {
                try
                {
                    double numero = Convert.ToDouble(txtNumero.Text);
                    string resultadoAlgoritmo = "";
                    pnlResultado.Visible = true;
                    if (numero > 0)
                    {
                        resultadoAlgoritmo = "POSITIVO";
                        divAlerta.Attributes["class"] = "alert alert-success d-block";
                        litMensaje.Text = $"<i class='fa-solid fa-circle-check me-2'></i> El número <strong>{numero}</strong> es <strong>POSITIVO</strong>.";
                    }
                    else if (numero < 0)
                    {
                        resultadoAlgoritmo = "NEGATIVO";
                        divAlerta.Attributes["class"] = "alert alert-danger d-block";
                        litMensaje.Text = $"<i class='fa-solid fa-circle-minus me-2'></i> El número <strong>{numero}</strong> es <strong>NEGATIVO</strong>.";
                    }
                    else
                    {
                        resultadoAlgoritmo = "CERO";
                        divAlerta.Attributes["class"] = "alert alert-info d-block";
                        litMensaje.Text = "<i class='fa-solid fa-circle-info me-2'></i> El número ingresado es igual a <strong>CERO (0)</strong>.";
                    }
                    string conString = ConfigurationManager.ConnectionStrings["SportsPlay_DB"].ConnectionString;

                    using (SqlConnection con = new SqlConnection(conString))
                    {
                        string query = "INSERT INTO HistorialNumeros (Numero_Evaluado, Resultado) VALUES (@Numero, @Resultado)";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@Numero", numero);
                            cmd.Parameters.AddWithValue("@Resultado", resultadoAlgoritmo);

                            con.Open();
                            cmd.ExecuteNonQuery();
                        }
                    }
                    gvHistorial.DataBind();

                }
                catch (Exception ex)
                {
                    pnlResultado.Visible = true;
                    divAlerta.Attributes["class"] = "alert alert-warning d-block";
                    litMensaje.Text = "<i class='fa-solid fa-triangle-exclamation me-2'></i> Error: " + ex.Message;
                }
            }
        }
    }
}
	
