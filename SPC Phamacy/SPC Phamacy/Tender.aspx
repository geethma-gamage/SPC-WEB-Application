<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Tender.aspx.cs" Inherits="SPC_Phamacy.Tender" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SPC Supplier Tender Form</title>
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/jquery-validation@1.19.5/dist/jquery.validate.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .form-container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 20px;
        }
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        .form-column {
            flex: 1;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-label {
            font-weight: bold;
        }
        .error {
            color: red;
            font-size: 0.875em;
        }
        .success-message {
            color: green;
            font-weight: bold;
            margin-top: 10px;
        }
        .form-actions {
            text-align: center;
            margin-top: 20px;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 8px;
        }
        .page-title {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
            }
            .form-column {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2 class="page-title">SPC Supplier Tender Form</h2>

            <div class="form-row">
                <!-- Left Column -->
                <div class="form-column">
                    <div class="form-group">
                        <asp:Label ID="lblSupplierName" runat="server" CssClass="form-label" Text="Supplier Name:" />
                        <asp:TextBox ID="txtSupplierName" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvSupplierName" runat="server" 
                            ControlToValidate="txtSupplierName" 
                            ErrorMessage="Supplier name is required" CssClass="error" 
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblTenderNo" runat="server" CssClass="form-label" Text="Tender Number:" />
                        <asp:TextBox ID="txtTenderNo" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvTenderNo" runat="server" 
                            ControlToValidate="txtTenderNo" 
                            ErrorMessage="Tender number is required" CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblItemCode" runat="server" CssClass="form-label" Text="Item Code:" />
                        <asp:TextBox ID="txtItemCode" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvItemCode" runat="server" 
                            ControlToValidate="txtItemCode" 
                            ErrorMessage="Item code is required" CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblDescription" runat="server" CssClass="form-label" Text="Item Description:" />
                        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblQuantity" runat="server" CssClass="form-label" Text="Quantity:" />
                        <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvQuantity" runat="server" 
                            ControlToValidate="txtQuantity" 
                            ErrorMessage="Quantity is required" CssClass="error"
                            Display="Dynamic" />
                        <asp:RangeValidator ID="rvQuantity" runat="server"
                            ControlToValidate="txtQuantity"
                            Type="Integer"
                            MinimumValue="1"
                            MaximumValue="999999"
                            ErrorMessage="Please enter a valid quantity"
                            CssClass="error"
                            Display="Dynamic" />
                    </div>
                </div>

                <!-- Right Column -->
                <div class="form-column">
                    <div class="form-group">
                        <asp:Label ID="lblUnitPrice" runat="server" CssClass="form-label" Text="Unit Price:" />
                        <asp:TextBox ID="txtUnitPrice" runat="server" TextMode="Number" step="0.01" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvUnitPrice" runat="server" 
                            ControlToValidate="txtUnitPrice" 
                            ErrorMessage="Unit price is required" CssClass="error"
                            Display="Dynamic" />
                        <asp:RangeValidator ID="rvUnitPrice" runat="server"
                            ControlToValidate="txtUnitPrice"
                            Type="Double"
                            MinimumValue="0.01"
                            MaximumValue="9999999.99"
                            ErrorMessage="Please enter a valid price"
                            CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblDeliveryPeriod" runat="server" CssClass="form-label" Text="Delivery Period (Days):" />
                        <asp:TextBox ID="txtDeliveryPeriod" runat="server" TextMode="Number" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvDeliveryPeriod" runat="server" 
                            ControlToValidate="txtDeliveryPeriod" 
                            ErrorMessage="Delivery period is required" CssClass="error"
                            Display="Dynamic" />
                        <asp:RangeValidator ID="rvDeliveryPeriod" runat="server"
                            ControlToValidate="txtDeliveryPeriod"
                            Type="Integer"
                            MinimumValue="1"
                            MaximumValue="365"
                            ErrorMessage="Please enter a valid delivery period (1-365 days)"
                            CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblManufacturer" runat="server" CssClass="form-label" Text="Manufacturer:" />
                        <asp:TextBox ID="txtManufacturer" runat="server" CssClass="form-control" />
                        <asp:RequiredFieldValidator ID="rfvManufacturer" runat="server" 
                            ControlToValidate="txtManufacturer" 
                            ErrorMessage="Manufacturer is required" CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <asp:Label ID="lblCountryOrigin" runat="server" CssClass="form-label" Text="Country of Origin:" />
                        <asp:DropDownList ID="ddlCountryOrigin" runat="server" CssClass="form-control">
                            <asp:ListItem Text="-- Select Country --" Value="" />
                            <asp:ListItem Text="Sri Lanka" Value="LK" />
                            <asp:ListItem Text="India" Value="IN" />
                            <asp:ListItem Text="China" Value="CN" />
                            <asp:ListItem Text="Other" Value="OTHER" />
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCountryOrigin" runat="server" 
                            ControlToValidate="ddlCountryOrigin" 
                            ErrorMessage="Country of origin is required" CssClass="error"
                            Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <div class="form-check">
                            <asp:CheckBox ID="chkTerms" runat="server" CssClass="form-check-input" />
                            <asp:Label CssClass="form-check-label" AssociatedControlID="chkTerms" runat="server">
                                I agree to the terms and conditions
                            </asp:Label>
                        </div>
                        <asp:CustomValidator ID="cvTerms" runat="server" 
                            ErrorMessage="You must accept the terms and conditions" 
                            ClientValidationFunction="ValidateTerms" 
                            CssClass="error"
                            Display="Dynamic" />
                    </div>
                </div>
            </div>

            <div class="form-actions">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Tender" 
                    OnClick="btnSubmit_Click" CssClass="btn btn-primary" />
                <asp:Button ID="btnReset" runat="server" Text="Reset Form" 
                    OnClick="btnReset_Click" CssClass="btn btn-secondary ms-2" 
                    CausesValidation="false" />
                <asp:Label ID="lblMessage" runat="server" CssClass="success-message d-block mt-3" />
            </div>
        </div>
    </form>

    <script type="text/javascript">
        function ValidateTerms(source, args) {
            args.IsValid = document.getElementById('<%= chkTerms.ClientID %>').checked;
        }
    </script>
</body>
</html>