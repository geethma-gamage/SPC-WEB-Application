<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PharmacistRegister.aspx.cs" Inherits="SPC_Phamacy.PharmacistRegister" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pharmacy Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" 
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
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
        <div class="form-container">
            <h2 class="text-center">Pharmacy Registration</h2>

            <div class="form-group">
                <label for="txtphamacyID">Pharmacy ID:</label>
                <asp:TextBox ID="txtphamacyID" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" 
                    ControlToValidate="txtphamacyID" CssClass="text-danger" 
                    EnableClientScript="False" ErrorMessage="ID Required" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtphamacyName">Pharmacy Name:</label>
                <asp:TextBox ID="txtphamacyName" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                    ControlToValidate="txtphamacyName" CssClass="text-danger" 
                    EnableClientScript="False" ErrorMessage="Name Required" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
                    ControlToValidate="txtEmail" EnableClientScript="False" 
                    ErrorMessage="Incorrect Email" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtPhone">Phone Number:</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" 
                    ControlToValidate="txtPhone" CssClass="text-danger" 
                    EnableClientScript="False" ErrorMessage="Invalid Phone Number" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtCompany">Company Owner:</label>
                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="txtPassword">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                    ControlToValidate="txtPassword" CssClass="text-danger" 
                    EnableClientScript="False" ErrorMessage="Password Required" ForeColor="Red">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label for="txtConfirmPassword">Confirm Password:</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                    ControlToValidate="txtConfirmPassword" CssClass="text-danger" 
                    EnableClientScript="False" ErrorMessage="Confirm Password Required" ForeColor="Red">
                </asp:RequiredFieldValidator>

                <asp:CompareValidator ID="CompareValidator1" runat="server" 
                    ControlToCompare="txtPassword" ControlToValidate="txtConfirmPassword" 
                    CssClass="text-danger" EnableClientScript="False" 
                    ErrorMessage="Passwords do not match" ForeColor="Red">
                </asp:CompareValidator>
            </div>

            <div class="form-group">
                <asp:Button ID="btnRegister" runat="server" Text="Register" 
                    CssClass="btn btn-primary" OnClick="btnRegister_Click" />
            </div>
        </div>
    </form>
</body>
</html>