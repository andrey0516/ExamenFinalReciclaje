<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Usuarios.aspx.cs" Inherits="ExamenFinalReciclaje.CapaVistas.Usuarios" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Usuarios - Sistema de Reciclaje</title>

    <style>

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-color: #f1f8f4;
        }

        .contenedor {
            width: 80%;
            margin: 40px auto;
        }

        h1 {
            color: #2e7d32;
            text-align: center;
        }

        .formulario {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            margin: 30px auto;
            max-width: 500px;
            box-shadow: 0 2px 8px #ccc;
        }

        .campo {
            margin-bottom: 20px;
        }

        .campo label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .campo input {
            width: 95%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .boton {
            padding: 10px 20px;
            background-color: #2e7d32;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-right: 5px;
        }

        .boton:hover {
            background-color: #1b5e20;
        }

        .mensaje {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        .tabla {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            margin-top: 30px;
        }

        .tabla th {
            background-color: #2e7d32;
            color: white;
            padding: 12px;
        }

        .tabla td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }

        .tabla a {
            color: #2e7d32;
            font-weight: bold;
            text-decoration: none;
        }

        .tabla a:hover {
            text-decoration: underline;
        }

        .volver {
            display: block;
            text-align: center;
            margin-top: 30px;
            color: #2e7d32;
            text-decoration: none;
            font-weight: bold;
        }

    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="contenedor">

            <h1>Administración de Usuarios</h1>

            <div class="formulario">

                <div class="campo">

                    <asp:Label ID="lblNombre" runat="server"
                        Text="Nombre del usuario:">
                    </asp:Label>

                    <asp:TextBox ID="txtNombre" runat="server">
                    </asp:TextBox>

                </div>

                <div class="campo">

                    <asp:Label ID="lblCasa" runat="server"
                        Text="Número de casa:">
                    </asp:Label>

                    <asp:TextBox ID="txtNumeroCasa" runat="server"
                        TextMode="Number">
                    </asp:TextBox>

                </div>


                <asp:Button ID="btnAgregar" runat="server"
                    Text="Agregar usuario"
                    CssClass="boton"
                    OnClick="btnAgregar_Click"
                    Visible="true" />


                <asp:Button ID="btnActualizar" runat="server"
                    Text="Actualizar usuario"
                    CssClass="boton"
                    OnClick="btnActualizar_Click"
                    Visible="false" />


                <asp:Button ID="btnCancelar" runat="server"
                    Text="Cancelar"
                    CssClass="boton"
                    OnClick="btnCancelar_Click"
                    Visible="false" />

                <asp:Label ID="lblMensaje" runat="server"
                    CssClass="mensaje">
                </asp:Label>

            </div>


            <asp:GridView ID="gvUsuarios" runat="server"
                AutoGenerateColumns="false"
                CssClass="tabla"
                DataKeyNames="UsuarioID"
                OnRowDeleting="gvUsuarios_RowDeleting"
                OnRowEditing="gvUsuarios_RowEditing">

                <Columns>

                    <asp:BoundField
                        DataField="UsuarioID"
                        HeaderText="ID" />

                    <asp:BoundField
                        DataField="Nombre"
                        HeaderText="Nombre" />

                    <asp:BoundField
                        DataField="NumeroCasa"
                        HeaderText="Número de Casa" />

                    <asp:CommandField
                        ShowEditButton="true"
                        EditText="Editar"
                        ShowDeleteButton="true"
                        DeleteText="Eliminar" />

                </Columns>

            </asp:GridView>

            <a href="Default.aspx" class="volver">
                Volver al inicio
            </a>

        </div>

    </form>

</body>

</html>