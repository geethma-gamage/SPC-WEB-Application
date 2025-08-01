<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="staffRegister.aspx.cs" Inherits="YourNamespace.staffRegister" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Register</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .form-container {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 350px;
        }
        .form-group {
            margin-bottom: 15px;
            position: relative;
        }
        .form-group input {
            width: 70%;
            padding: 10px 40px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .form-group i {
            position: absolute;
            left: 10px;
            top: 50%;
            transform: translateY(-50%);
            color: gray;
        }
        .register-btn {
            width: 100%;
            padding: 10px;
            background: #007BFF;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        .register-btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <form runat="server">
        <div class="form-container">
            <h2>Staff Register</h2>
            <div class="form-group">
                <i class="fa fa-user"></i>
                <asp:TextBox ID="txtFullName" runat="server" placeholder="Full Name" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-home"></i>
                <asp:TextBox ID="txtAddress" runat="server" placeholder="Address" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-phone"></i>
                <asp:TextBox ID="txtContact" runat="server" placeholder="Contact Number" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-briefcase"></i>
                <asp:TextBox ID="txtPosition" runat="server" placeholder="Position" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-envelope"></i>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" TextMode="Email" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-lock"></i>
                <asp:TextBox ID="txtPassword" runat="server" placeholder="Password" TextMode="Password" required></asp:TextBox>
            </div>
            <div class="form-group">
                <i class="fa fa-lock"></i>
                <asp:TextBox ID="txtConfirmPassword" runat="server" placeholder="Confirm Password" TextMode="Password" required></asp:TextBox>
            </div>
            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="register-btn" OnClick="btnRegister_Click" />
        </div>
    </form>
</body>
</html>
