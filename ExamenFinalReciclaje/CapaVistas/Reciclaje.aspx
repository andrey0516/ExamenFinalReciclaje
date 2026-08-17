<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reciclaje.aspx.cs" Inherits="ExamenFinalReciclaje.CapaVistas.Reciclaje" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Registro de Reciclaje</title>

    <style>

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-color: #f1f8f4;
        }

        .contenedor {
            width: 85%;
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
            max-width: 500px;
            margin: 30px auto;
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

        .campo input,
        .campo select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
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

        <h1>Registro de Material Reciclado</h1>

        <div class="formulario">


            <div class="campo">

                <asp:Label ID="lblUsuario" runat="server"
                    Text="Usuario:">
                </asp:Label>

                <asp:DropDownList ID="ddlUsuario" runat="server">
                </asp:DropDownList>

            </div>



            <div class="campo">

                <asp:Label ID="lblMaterial" runat="server"
                    Text="Tipo de material:">
                </asp:Label>

                <asp:DropDownList ID="ddlMaterial" runat="server">
                </asp:DropDownList>

            </div>



            <div class="campo">

                <asp:Label ID="lblKilogramos" runat="server"
                    Text="Cantidad de kilogramos:">
                </asp:Label>

                <asp:TextBox ID="txtKilogramos" runat="server"
                    TextMode="Number">
                </asp:TextBox>

            </div>



            <asp:Button ID="btnAgregar" runat="server"
                Text="Registrar reciclaje"
                CssClass="boton"
                OnClick="btnAgregar_Click"
                Visible="true" />



            <asp:Button ID="btnActualizar" runat="server"
                Text="Actualizar reciclaje"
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



        <asp:GridView ID="gvReciclajes" runat="server"
            AutoGenerateColumns="false"
            CssClass="tabla"
            DataKeyNames="ReciclajeID"
            OnRowDeleting="gvReciclajes_RowDeleting"
            OnRowEditing="gvReciclajes_RowEditing">

            <Columns>

                <asp:BoundField
                    DataField="ReciclajeID"
                    HeaderText="ID" />

                <asp:BoundField
                    DataField="Nombre"
                    HeaderText="Usuario" />

                <asp:BoundField
                    DataField="NumeroCasa"
                    HeaderText="Casa" />

                <asp:BoundField
                    DataField="NombreMaterial"
                    HeaderText="Material" />

                <asp:BoundField
                    DataField="Kilogramos"
                    HeaderText="Kilogramos" />

                <asp:BoundField
                    DataField="FechaReciclaje"
                    HeaderText="Fecha" />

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