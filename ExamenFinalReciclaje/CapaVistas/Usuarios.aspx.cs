using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ExamenFinalReciclaje.CapaVistas
{
    public partial class Usuarios : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MostrarUsuarios();
            }
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            try
            {
                string nombre = txtNombre.Text;
                int numeroCasa = Convert.ToInt32(txtNumeroCasa.Text);

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand("sp_InsertarUsuario", cn);

                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@Nombre", nombre);
                    cmd.Parameters.AddWithValue("@NumeroCasa", numeroCasa);

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text = "Usuario agregado correctamente.";

                txtNombre.Text = "";
                txtNumeroCasa.Text = "";

                MostrarUsuarios();
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error: " + ex.Message;
            }
        }

        private void MostrarUsuarios()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand("sp_ConsultarUsuarios", cn);

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvUsuarios.DataSource = dt;

                gvUsuarios.DataBind();
            }
        }

        protected void gvUsuarios_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int usuarioID = Convert.ToInt32(
                    gvUsuarios.DataKeys[e.RowIndex].Value
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_EliminarUsuario",
                        cn
                    );

                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue(
                        "@UsuarioID",
                        usuarioID
                    );

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text = "Usuario eliminado correctamente.";

                MostrarUsuarios();
            }
            catch (Exception ex)
            {
                lblMensaje.Text = "Error: " + ex.Message;
            }
        }

        protected void gvUsuarios_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int usuarioID = Convert.ToInt32(
                gvUsuarios.DataKeys[e.NewEditIndex].Value
            );

            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand(
                    "sp_ConsultarUsuarios",
                    cn
                );

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                DataRow[] filas = dt.Select(
                    "UsuarioID = " + usuarioID
                );

                if (filas.Length > 0)
                {
                    txtNombre.Text = filas[0]["Nombre"].ToString();

                    txtNumeroCasa.Text =
                        filas[0]["NumeroCasa"].ToString();

                    ViewState["UsuarioID"] = usuarioID;

                    btnAgregar.Visible = false;
                    btnActualizar.Visible = true;
                }
            }
        }

        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            try
            {
                int usuarioID = Convert.ToInt32(
                    ViewState["UsuarioID"]
                );

                string nombre = txtNombre.Text;

                int numeroCasa = Convert.ToInt32(
                    txtNumeroCasa.Text
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_ActualizarUsuario",
                        cn
                    );

                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue(
                        "@UsuarioID",
                        usuarioID
                    );

                    cmd.Parameters.AddWithValue(
                        "@Nombre",
                        nombre
                    );

                    cmd.Parameters.AddWithValue(
                        "@NumeroCasa",
                        numeroCasa
                    );

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text =
                    "Usuario actualizado correctamente.";

                txtNombre.Text = "";
                txtNumeroCasa.Text = "";

                btnAgregar.Visible = true;
                btnActualizar.Visible = false;

                MostrarUsuarios();
            }
            catch (Exception ex)
            {
                lblMensaje.Text =
                    "Error: " + ex.Message;
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            txtNombre.Text = "";
            txtNumeroCasa.Text = "";

            btnAgregar.Visible = true;
            btnActualizar.Visible = false;

            lblMensaje.Text = "";
        }
    }
} 