|<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ExamenFinalReciclaje.CapaVistas.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />

    <title>Sistema de Gestión de Reciclaje</title>

    <style>

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-color: #f1f8f4;
        }

        .contenedor {
            width: 80%;
            margin: 70px auto;
            text-align: center;
        }

        h1 {
            color: #2e7d32;
            font-size: 40px;
            margin-bottom: 15px;
        }

        .descripcion {
            color: #555;
            font-size: 18px;
            margin-bottom: 40px;
        }

        .botones {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .boton {
            display: inline-block;
            width: 220px;
            padding: 20px;
            background-color: #2e7d32;
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 18px;
            font-weight: bold;
        }

        .boton:hover {
            background-color: #1b5e20;
        }

        .informacion {
            background-color: white;
            max-width: 700px;
            margin: 50px auto 0 auto;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ccc;
        }

        .informacion h2 {
            color: #2e7d32;
        }

        .informacion p {
            color: #555;
            font-size: 16px;
            line-height: 1.6;
        }

        .pie {
            margin-top: 40px;
            color: #777;
            font-size: 14px;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="contenedor">

        <h1>Sistema de Gestión de Reciclaje</h1>

        <p class="descripcion">
            Registra y controla los materiales reciclados
            de nuestra comunidad.
        </p>



        <div class="botones">

            <a href="Usuarios.aspx" class="boton">
                Administrar Usuarios
            </a>

            <a href="Reciclaje.aspx" class="boton">
                Registrar Reciclaje
            </a>

            <a href="Material.aspx" class="boton">
                Tipos de Material
            </a>

            <a href="Estadisticas.aspx" class="boton">
                Ver Estadísticas
            </a>

        </div>


        <div class="pie">

            <p>
                Cuidar el ambiente comienza con pequeñas acciones.
            </p>

            <p>
                Sistema de Gestión de Reciclaje
            </p>

        </div>

    </div>

</form>

</body>

</html>