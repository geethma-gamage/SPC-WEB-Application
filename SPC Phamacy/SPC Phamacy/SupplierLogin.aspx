<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SupplierLogin.aspx.cs" Inherits="SPC_Phamacy.SupplierLogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Supplier Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-container {
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            width: 300px;
            text-align: center;
            font-size: medium;
        }
        .input-group {
            margin-bottom: 10px;
            position: relative;
            font-size: medium;
        }
        .input-group input {
            width: 80%;
            padding: 10px;
            padding-left: 35px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: medium;
        }
        .input-group i {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: #555;
            font-size: medium;
        }
        .btn {
            background-color: #28a745;
            color: white;
            padding: 10px;
            width: 100%;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: medium;
        }
        .btn:hover {
            background-color: #218838;
        }
        .error-message {
            color: red;
            margin-top: 10px;
            font-size: medium;
        }
        .register-link {
            margin-top: 10px;
            font-size: medium;
        }
        .register-btn {
            background: none;
            border: none;
            color: #007bff;
            cursor: pointer;
            font-size: medium;
            text-decoration: underline;
        }
        .register-btn:hover {
            color: #0056b3;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Supplier Login</h2>
            <div class="input-group">
                <i class="fa fa-envelope"></i>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Email"></asp:TextBox>
            </div>
            <div class="input-group">
                <i class="fa fa-lock"></i>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>
            </div>
            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>
            <div class="register-link">
                <span>Don't have an account?</span>
                <asp:HyperLink ID="lnkRegister" runat="server" NavigateUrl="Register.aspx" CssClass="register-btn">Register Now</asp:HyperLink>
            </div>
        </div>
    </form>
</body>
</html>
