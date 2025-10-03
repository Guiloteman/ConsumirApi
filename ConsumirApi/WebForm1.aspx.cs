using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ZXing;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;


namespace ConsumirApi
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnConsumirApi_Click(object sender, EventArgs e)
        {
            var cliente = new ServiceReference2.WebService1SoapClient();
            string _cliente= txtCliente.Text;
            string dni = txtDni.Text;
            decimal monto = Convert.ToDecimal(txtTotal.Text);
            var datos = cliente.ObtenerDatosCliente(_cliente, dni, monto);
            var codigo = cliente.GenerarCodigoDeBarras(dni);

            lblCliente.Text =
                $"<h1><strong>Detalle de la Venta</strong></h1> <hr /> <br/>" +
                $"<strong>Cliente:</strong> {datos.Cliente}<br />" +
                $"<strong>Dni:</strong> ${datos.Dni}<br />" +
                $"<strong>Total:</strong> {datos.Total}<br />" +
                $"<strong>Fecha:</strong> {datos.Fecha}<br />";

            string base64 = Convert.ToBase64String(codigo);
            string imageUrl = $"data:image/png;base64,{base64}";
            imgCodigoBarra.ImageUrl = imageUrl;


        }
    }
}

