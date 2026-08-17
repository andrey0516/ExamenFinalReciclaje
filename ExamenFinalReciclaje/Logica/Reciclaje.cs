using System;

namespace ExamenFinalReciclaje.Logica
{
    public class Reciclaje
    {
        public int ReciclajeID { get; set; }

        public int UsuarioID { get; set; }

        public int TipoMaterialID { get; set; }

        public decimal Kilogramos { get; set; }

        public DateTime FechaReciclaje { get; set; }
    }
}