using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace ExamenFinalReciclaje.CapaVistas
{
    public partial class Reciclaje : System.Web.UI.Page
    {
        string conexion = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarUsuarios();
                CargarMateriales();
                MostrarReciclajes();
            }
        }


        private void CargarUsuarios()
        {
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

                ddlUsuario.DataSource = dt;

                ddlUsuario.DataTextField = "Nombre";

                ddlUsuario.DataValueField = "UsuarioID";

                ddlUsuario.DataBind();
            }
        }


        private void CargarMateriales()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand(
                    "sp_ConsultarTiposMaterial",
                    cn
                );

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                ddlMaterial.DataSource = dt;

                ddlMaterial.DataTextField = "NombreMaterial";

                ddlMaterial.DataValueField = "TipoMaterialID";

                ddlMaterial.DataBind();
            }
        }


        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            try
            {
                int usuarioID = Convert.ToInt32(
                    ddlUsuario.SelectedValue
                );

                int tipoMaterialID = Convert.ToInt32(
                    ddlMaterial.SelectedValue
                );

                decimal kilogramos = Convert.ToDecimal(
                    txtKilogramos.Text
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_InsertarReciclaje",
                        cn
                    );

                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue(
                        "@UsuarioID",
                        usuarioID
                    );

                    cmd.Parameters.AddWithValue(
                        "@TipoMaterialID",
                        tipoMaterialID
                    );

                    cmd.Parameters.AddWithValue(
                        "@Kilogramos",
                        kilogramos
                    );

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text =
                    "Reciclaje registrado correctamente.";

                txtKilogramos.Text = "";

                MostrarReciclajes();
            }
            catch (Exception ex)
            {
                lblMensaje.Text =
                    "Error: " + ex.Message;
            }
        }


        private void MostrarReciclajes()
        {
            using (SqlConnection cn = new SqlConnection(conexion))
            {
                SqlCommand cmd = new SqlCommand(
                    "sp_ConsultarReciclajes",
                    cn
                );

                cmd.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvReciclajes.DataSource = dt;

                gvReciclajes.DataBind();
            }
        }


        protected void gvReciclajes_RowEditing(
            object sender,
            GridViewEditEventArgs e)
        {
            try
            {
                int reciclajeID = Convert.ToInt32(
                    gvReciclajes.DataKeys[e.NewEditIndex].Value
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_ConsultarReciclajes",
                        cn
                    );

                    cmd.CommandType = CommandType.StoredProcedure;

                    SqlDataAdapter da =
                        new SqlDataAdapter(cmd);

                    DataTable dt = new DataTable();

                    da.Fill(dt);

                    DataRow[] filas = dt.Select(
                        "ReciclajeID = " + reciclajeID
                    );

                    if (filas.Length > 0)
                    {
                        ddlUsuario.SelectedValue =
                            filas[0]["UsuarioID"].ToString();

                        ddlMaterial.SelectedValue =
                            filas[0]["TipoMaterialID"].ToString();

                        txtKilogramos.Text =
                            filas[0]["Kilogramos"].ToString();

                        ViewState["ReciclajeID"] =
                            reciclajeID;

                        btnAgregar.Visible = false;

                        btnActualizar.Visible = true;

                        btnCancelar.Visible = true;

                        lblMensaje.Text =
                            "Editando reciclaje.";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text =
                    "Error: " + ex.Message;
            }
        }


        protected void btnActualizar_Click(
            object sender,
            EventArgs e)
        {
            try
            {
                int reciclajeID = Convert.ToInt32(
                    ViewState["ReciclajeID"]
                );

                int tipoMaterialID = Convert.ToInt32(
                    ddlMaterial.SelectedValue
                );

                decimal kilogramos = Convert.ToDecimal(
                    txtKilogramos.Text
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_ActualizarReciclaje",
                        cn
                    );

                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue(
                        "@ReciclajeID",
                        reciclajeID
                    );

                    cmd.Parameters.AddWithValue(
                        "@TipoMaterialID",
                        tipoMaterialID
                    );

                    cmd.Parameters.AddWithValue(
                        "@Kilogramos",
                        kilogramos
                    );

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text =
                    "Reciclaje actualizado correctamente.";

                LimpiarFormulario();

                MostrarReciclajes();
            }
            catch (Exception ex)
            {
                lblMensaje.Text =
                    "Error: " + ex.Message;
            }
        }


        protected void gvReciclajes_RowDeleting(
            object sender,
            GridViewDeleteEventArgs e)
        {
            try
            {
                int reciclajeID = Convert.ToInt32(
                    gvReciclajes.DataKeys[e.RowIndex].Value
                );

                using (SqlConnection cn = new SqlConnection(conexion))
                {
                    SqlCommand cmd = new SqlCommand(
                        "sp_EliminarReciclaje",
                        cn
                    );

                    cmd.CommandType =
                        CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue(
                        "@ReciclajeID",
                        reciclajeID
                    );

                    cn.Open();

                    cmd.ExecuteNonQuery();
                }

                lblMensaje.Text =
                    "Reciclaje eliminado correctamente.";

                MostrarReciclajes();
            }
            catch (Exception ex)
            {
                lblMensaje.Text =
                    "Error: " + ex.Message;
            }
        }


        protected void btnCancelar_Click(
            object sender,
            EventArgs e)
        {
            LimpiarFormulario();

            lblMensaje.Text = "";
        }

  

        private void LimpiarFormulario()
        {
            txtKilogramos.Text = "";

            btnAgregar.Visible = true;

            btnActualizar.Visible = false;

            btnCancelar.Visible = false;

            ViewState["ReciclajeID"] = null;
        }
    }
} 