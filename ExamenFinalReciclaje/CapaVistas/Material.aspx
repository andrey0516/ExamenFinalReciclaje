<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Material.aspx.cs" Inherits="ExamenFinalReciclaje.CapaVistas.Material" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Tipos de Material</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f1f8f4;
            margin: 0;
            padding: 0;
        }

        .contenedor {
            width: 70%;
            margin: 50px auto;
        }

        h1 {
            color: #2e7d32;
            text-align: center;
        }

        .materiales {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ccc;
        }

        .tabla {
            width: 100%;
            border-collapse: collapse;
        }

        .tabla th {
            background-color: #2e7d32;
            color: white;
            padding: 12px;
        }

        .tabla td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        .volver {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #2e7d32;
            text-decoration: none;
            font-weight: bold;
        }

        .volver:hover {
            text-decoration: underline;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="contenedor">

        <h1>Tipos de Material Reciclable</h1>

        <div class="materiales">

            <asp:GridView ID="gvMateriales" runat="server"
                AutoGenerateColumns="false"
                CssClass="tabla">

                <Columns>

                    <asp:BoundField
                        DataField="TipoMaterialID"
                        HeaderText="Número" />

                    <asp:BoundField
                        DataField="NombreMaterial"
                        HeaderText="Tipo de Material" />

                </Columns>

            </asp:GridView>

        </div>

        <a href="Default.aspx" class="volver">
            Volver al inicio
        </a>

    </div>

</form>

</body>

</html>