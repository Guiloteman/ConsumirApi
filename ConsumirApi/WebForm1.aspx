<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="ConsumirApi.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
</head>
<body>
    <form runat="server">
        <div class="container text-center bg-success text-white p-3">
            <h1 class="text-center">Consumir API</h1>
            <hr />
            <br />
            <div class="row d-flex justify-content-center"">
                <div class="col-md-6">
                    <asp:TextBox ID="txtCliente" runat="server" placeholder="Cliente"></asp:TextBox>
                    <br />
                    <br />
                    <asp:TextBox ID="txtDni" runat="server" placeholder="Dni"></asp:TextBox>
                    <br />
                    <br />
                    <asp:Textbox ID="txtTotal" runat="server" placeholder="Total"></asp:Textbox>
                    <br />
                    <br />
                    <asp:Button ID="btnConsumirApi" runat="server" Text="Consumir API" OnClick="btnConsumirApi_Click" />
                    <br />
                    <br />
                    <br />
                    <asp:Label ID="lblCliente" runat="server" Text=""></asp:Label>
                    <br />
                    <asp:Image ID="imgCodigoBarra" runat="server" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
