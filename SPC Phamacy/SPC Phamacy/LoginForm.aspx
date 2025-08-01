<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginForm.aspx.cs" Inherits="SPC_Phamacy.LoginForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Form</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <style>
    body { font-family: Arial, sans-serif; margin: 20px; }
    .form-container { max-width: 400px; padding: 20px; border: 1px solid #ccc; border-radius: 5px; margin: auto; }
    .form-group { margin-bottom: 15px; }
    label { font-weight: bold; }
    input { width: 100%; padding: 8px; }
    .btn { background-color: #007bff; color: white; padding: 10px; border: none; cursor: pointer; width: 100%; }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="login-panel text-center">
                        <h2 class="mb-4">Login</h2>
                        <div class="mb-3">
                            <asp:Label ID="Label1" runat="server" Text="Email" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEmail" CssClass="text-danger" ErrorMessage="Email required" EnableClientScript="False"></asp:RequiredFieldValidator>
                        </div>
                        <div class="mb-3">
                            <asp:Label ID="Label4" runat="server" Text="Password" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="txtPw" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:Label ID="Label5" runat="server" Text="Confirm Password" CssClass="form-label"></asp:Label>
                            <asp:TextBox ID="txtConfirmPw" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            <asp:CompareValidator ID="CompareValidator3" runat="server" ControlToCompare="txtPw" ControlToValidate="txtConfirmPw" CssClass="text-danger" ErrorMessage="Passwords do not match" EnableClientScript="False"></asp:CompareValidator>
                            <br />
                        </div>
                        <asp:Button ID="Button1" runat="server" CssClass="btn btn-primary w-100" Text="Login" />
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>