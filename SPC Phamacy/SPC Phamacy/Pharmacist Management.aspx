<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pharmacist_Management.aspx.cs" Inherits="PharmacySystem.PharmacistManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pharmacy Management</title>
    <style>
        .form-group { margin-bottom: 15px; }
        .gridview { margin-top: 20px; }
        .error-message { color: red; }
        .form-container { max-width: 800px; margin: 20px auto; padding: 20px; }
        .form-field { display: inline-block; width: 150px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2>Pharmacy Management</h2>
            
            <div class="form-group">
                <asp:Label ID="lblPharmacyId" runat="server" Text="Pharmacy ID:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtPharmacyId" runat="server" Enabled="false"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblPharmacyName" runat="server" Text="Pharmacy Name:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtPharmacyName" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPharmacyName" runat="server" 
                    ControlToValidate="txtPharmacyName" 
                    ErrorMessage="Pharmacy Name is required" 
                    CssClass="error-message">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Label ID="lblEmail" runat="server" Text="Email:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                    ControlToValidate="txtEmail"
                    ErrorMessage="Invalid email format"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    CssClass="error-message">
                </asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <asp:Label ID="lblPhoneNumber" runat="server" Text="Phone Number:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtPhoneNumber" runat="server"></asp:TextBox>
            </div>

            <div class="form-group">
                <asp:Label ID="lblCompanyOwner" runat="server" Text="Company Owner:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtCompanyOwner" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCompanyOwner" runat="server" 
                    ControlToValidate="txtCompanyOwner" 
                    ErrorMessage="Company Owner is required" 
                    CssClass="error-message">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Label ID="lblPassword" runat="server" Text="Password:" CssClass="form-field"></asp:Label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                    ControlToValidate="txtPassword" 
                    ErrorMessage="Password is required" 
                    CssClass="error-message">
                </asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="button" />
                <asp:Button ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" CssClass="button" />
                <asp:Button ID="btnDelete" runat="server" Text="Delete" OnClick="btnDelete_Click" 
                    OnClientClick="return confirm('Are you sure you want to delete this record?');" CssClass="button" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CausesValidation="false" CssClass="button" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

            <div class="gridview">
                <asp:GridView ID="gvPharmacists" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="PharmacyID" OnSelectedIndexChanged="gvPharmacists_SelectedIndexChanged"
                    OnRowDeleting="gvPharmacists_RowDeleting" CssClass="grid">
                    <Columns>
                        <asp:BoundField DataField="PharmacyID" HeaderText="ID" />
                        <asp:BoundField DataField="PharmacyName" HeaderText="Pharmacy Name" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="PhoneNumber" HeaderText="Phone Number" />
                        <asp:BoundField DataField="CompanyOwner" HeaderText="Company Owner" />
                        <asp:CommandField ShowSelectButton="True" ButtonType="Button" SelectText="Select" />
                        <asp:CommandField ShowDeleteButton="True" ButtonType="Button" />
                    </Columns>
                </asp:GridView>
                <asp:LinkButton ID="lnkLogout" runat="server" OnClick="lnkLogout_Click" CssClass="logout-link" OnClientClick="return confirmLogout();">
    <i class="fas fa-sign-out-alt"></i> Logout
</asp:LinkButton>
            </div>
        </div>
    </form>
</body>
</html>