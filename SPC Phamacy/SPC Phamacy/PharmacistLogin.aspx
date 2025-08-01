<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PharmacistLogin.aspx.cs" Inherits="SPC_Phamacy.PharmacistLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>Pharmacist Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" 
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <style>
        body { 
            font-family: Arial, sans-serif; 
            margin: 20px;
            background-color: #f8f9fa;
        }
        .login-container { 
            max-width: 400px; 
            padding: 20px; 
            border: 1px solid #ddd; 
            border-radius: 5px; 
            margin: 50px auto;
            background-color: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .form-group { 
            margin-bottom: 15px; 
        }
        .btn-login {
            width: 100%;
            padding: 10px;
            background-color: #0d6efd;
            border: none;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2 class="text-center mb-4">Pharmacist Login</h2>
            
            <div class="form-group">
                <label for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="txtEmail" CssClass="text-danger" 
                    ErrorMessage="Email is required" Display="Dynamic" EnableClientScript="true">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtPassword">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="txtPassword" CssClass="text-danger" 
                    ErrorMessage="Password is required" Display="Dynamic" EnableClientScript="true">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Button ID="btnLogin" runat="server" Text="Login" 
                    CssClass="btn btn-primary btn-login" OnClick="btnLogin_Click" />
            </div>

            <div class="text-center mt-3">
                <p>Don't have an account? <a href="PharmacistRegister.aspx">Register here</a></p>
            </div>

            <asp:Label ID="lblError" runat="server" CssClass="text-danger" Visible="false"></asp:Label>
        </div>
    </form>
</body>
</html>
