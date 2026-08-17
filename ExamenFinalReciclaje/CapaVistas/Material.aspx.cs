using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ExamenFinalReciclaje.CapaVistas
{
    public partial class Material : System.Web.UI.Page
    {
        string conexion =
            ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MostrarMateriales();
            }
        }

        private void MostrarMateriales()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand(
                    "sp_ConsultarTiposMaterial",
                    cn
                );

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvMateriales.DataSource = dt;

                gvMateriales.DataBind();
            }
        }
    }
} 