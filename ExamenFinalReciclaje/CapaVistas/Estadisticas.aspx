<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Estadisticas.aspx.cs" Inherits="ExamenFinalReciclaje.CapaVistas.Estadisticas" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Estadísticas de Reciclaje</title>

    <style>

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-color: #f1f8f4;
        }

        .contenedor {
            width: 80%;
            margin: 50px auto;
        }

        h1 {
            color: #2e7d32;
            text-align: center;
            margin-bottom: 10px;
        }

        .descripcion {
            text-align: center;
            color: #555;
            font-size: 17px;
            margin-bottom: 30px;
        }

        .estadistica {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ccc;
            margin-bottom: 30px;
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

        .tabla tr:nth-child(even) {
            background-color: #f5f5f5;
        }

        .total {
            margin-top: 25px;
            padding: 15px;
            background-color: #e8f5e9;
            border-radius: 8px;
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            color: #2e7d32;
        }

        .volver {
            display: block;
            text-align: center;
            margin-top: 30px;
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

        <h1>Estadísticas de Reciclaje</h1>

        <p class="descripcion">
            Cantidad total de kilogramos reciclados por tipo de material.
        </p>

        <div class="estadistica">

            <asp:GridView
                ID="gvEstadisticas"
                runat="server"
                AutoGenerateColumns="false"
                CssClass="tabla">

                <Columns>

                    <asp:BoundField
                        DataField="Material"
                        HeaderText="Tipo de Material" />

                    <asp:BoundField
                        DataField="TotalKilogramos"
                        HeaderText="Kilogramos Reciclados"
                        DataFormatString="{0:N2}" />

                </Columns>

            </asp:GridView>

            <div class="total">

                <asp:Label
                    ID="lblTotal"
                    runat="server"
                    Text="Total reciclado: 0 kg">
                </asp:Label>

            </div>

        </div>

        <a href="Default.aspx" class="volver">
            Volver al inicio
        </a>

    </div>

</form>

</body>

</html> 