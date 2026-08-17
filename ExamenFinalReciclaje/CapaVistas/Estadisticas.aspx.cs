using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ExamenFinalReciclaje.CapaVistas
{
    public partial class Estadisticas : System.Web.UI.Page
    {
        string conexion =
            ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MostrarEstadisticas();
            }
        }

        private void MostrarEstadisticas()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand(
                    "sp_EstadisticasReciclaje",
                    cn
                );

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvEstadisticas.DataSource = dt;

                gvEstadisticas.DataBind();

                decimal total = 0;

                foreach (DataRow fila in dt.Rows)
                {
                    total += Convert.ToDecimal(
                        fila["TotalKilogramos"]
                    );
                }

                lblTotal.Text =
                    "Total reciclado: " +
                    total.ToString("N2") +
                    " kg";
            }
        }
    }
} 