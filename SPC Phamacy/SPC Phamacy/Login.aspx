<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SPC_Phamacy.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Selection - SPC Pharmacy</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: #f6f9fc;
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .login-container {
            width: 150%;
            max-width: 400px;
            margin: 0 auto;
            padding: 40px 30px;
            background-color: #ffffff;
            border-radius: 40px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.08);
        }

        h2 {
            font-size: 28px;
            font-weight: 600;
            color: #2c3e50;
            text-align: center;
            margin-bottom: 35px;
        }

        h2::after {
            content: '';
            display: block;
            width: 50px;
            height: 3px;
            background: #4CAF50;
            margin: 15px auto 0;
            border-radius: 2px;
        }

        .btn-custom {
            width: 100%;
            padding: 16px;
            margin: 12px 0;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 500;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .btn-supplier {
            background-color: #2196F3;
            color: white;
        }

        .btn-staff {
            background-color: #4CAF50;
            color: white;
        }

        .btn-pharmacist {
            background-color: #9C27B0;
            color: white;
        }

        .login-footer {
            text-align: center;
            margin-top: 25px;
            color: #666;
            font-size: 14px;
        }

        @media (max-width: 576px) {
            .login-container {
                margin: 20px;
                padding: 30px 20px;
            }

            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Welcome to SPC<br />Pharmacy</h2>
            
            <asp:LinkButton ID="btnSupplierLogin" runat="server" 
                CssClass="btn btn-custom btn-supplier"
                OnClick="btnSupplierLogin_Click">
                <i class="fas fa-truck-medical"></i>
                Supplier Login
            </asp:LinkButton>
            
            <asp:LinkButton ID="btnUserLogin" runat="server" 
                CssClass="btn btn-custom btn-staff"
                OnClick="btnUserLogin_Click">
                <i class="fas fa-user-tie"></i>
                Staff Login
            </asp:LinkButton>

            <asp:LinkButton ID="btnPharmacistLogin" runat="server" 
                CssClass="btn btn-custom btn-pharmacist"
                OnClick="btnPharmacistLogin_Click">
                <i class="fas fa-user-md"></i>
                Pharmacist Login
            </asp:LinkButton>

            <div class="login-footer">
                Select your role to access the system
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>