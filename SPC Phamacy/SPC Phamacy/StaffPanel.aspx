<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StaffPanel.aspx.cs" Inherits="PharmacySystem.StaffPanel" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Staff Panel</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        .container {
            display: flex;
            min-height: 100vh;
        }

        .sidebar {
            width: 250px;
            background: #2c3e50;
            color: white;
            transition: all 0.3s ease;
        }

        .main-content {
            flex: 1;
            padding: 20px;
            background: #f5f6fa;
        }

        .logo {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid #34495e;
        }

        .logo h2 {
            color: #ecf0f1;
            font-size: 24px;
        }

        .menu {
            padding: 20px 0;
        }

        .menu-item {
            padding: 15px 20px;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
            text-decoration: none;
            color: #ecf0f1;
        }

        .menu-item:hover {
            background: #34495e;
            cursor: pointer;
        }

        .menu-item i {
            margin-right: 10px;
            font-size: 20px;
        }

        .menu-item span {
            font-size: 16px;
        }

        .header {
            background: white;
            padding: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .content-card {
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-top: 20px;
        }

        .error-message {
            color: red;
            font-size: 14px;
            margin-top: 10px;
        }

        .success-message {
            color: green;
            font-size: 14px;
            margin-top: 10px;
        }

        .gridview {
            margin-top: 20px;
            border-collapse: collapse;
            width: 100%;
        }

        .gridview th, .gridview td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            font-size: 16px;
        }

        .gridview th {
            background-color: #2c3e50;
            color: white;
            height: 50px;
        }

        .gridview td {
            height: 45px;
        }

        .gridview tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .panel-title {
            font-size: 24px;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        .panel {
            display: none;
        }

        .panel.active {
            display: block;
        }

        .logout-link {
    margin-top: auto;
    padding: 15px 25px;
    text-decoration: none;
    font-size: 16px;
    color: white;
    display: block;
    transition: all 0.3s ease;
    border-left: 4px solid transparent;
    background-color: rgba(231, 76, 60, 0.8);
    margin-bottom: 20px;
}

    .logout-link:hover {
    background-color: darkturquoise;
    border-left: 4px solid #fff;
}
    </style>
     <script type="text/javascript">
        function confirmLogout() {
            return confirm("Do you want Logout!");
        }
     </script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="sidebar">
                <div class="logo">
                    <h2>Staff Panel</h2>
                </div>
                <div class="menu">
                    <asp:LinkButton ID="btnViewTenders" runat="server" CssClass="menu-item" OnClick="btnViewTenders_Click">
                        <i class="fas fa-file-contract"></i>
                        <span>View Tenders</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnDrugAdd" runat="server" CssClass="menu-item" OnClick="btnDrugAdd_Click">
                        <i class="fas fa-pills"></i>
                        <span>Drug Management</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnOrderView" runat="server" CssClass="menu-item" OnClick="btnOrderView_Click">
                        <i class="fas fa-shopping-cart"></i>
                        <span>Order View</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnViewDrugs" runat="server" CssClass="menu-item" OnClick="btnViewDrugs_Click">
                        <i class="fas fa-database"></i>
                        <span>View Drugs</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnStockManage" runat="server" CssClass="menu-item" OnClick="btnStockManage_Click">
                        <i class="fas fa-box"></i>
                        <span>Stock Management</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnViewStock" runat="server" CssClass="menu-item" OnClick="btnViewStock_Click">
                        <i class="fas fa-boxes"></i>
                        <span>View Stock</span>
                    </asp:LinkButton>

                    
                    <!-- New Supplier Management Button -->
                    <asp:LinkButton ID="btnSupplierManagement" runat="server" CssClass="menu-item" OnClick="btnSupplierManagement_Click">
                        <i class="fas fa-truck"></i>
                        <span>Supplier Management</span>
                    </asp:LinkButton>

                    <!-- New Pharmacist Management Button -->
                    <asp:LinkButton ID="btnPharmacistManagement" runat="server" CssClass="menu-item" OnClick="btnPharmacistManagement_Click">
                        <i class="fas fa-user-md"></i>
                        <span>Pharmacist Management</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="lnkLogout" runat="server" OnClick="lnkLogout_Click" CssClass="logout-link" OnClientClick="return confirmLogout();">
    <i class="fas fa-sign-out-alt"></i> Logout
</asp:LinkButton>

                   
                </div>
            </div>

            <div class="main-content">
                <div class="header">
                    <h1>Welcome, <asp:Label ID="lblUserName" runat="server"></asp:Label></h1>
                </div>

                <asp:Panel ID="pnlWelcome" runat="server" CssClass="content-card panel active">
                    <h2 class="panel-title">Welcome to Staff Panel</h2>
                    <p>Please select an option from the sidebar to get started.</p>
                </asp:Panel>

            <!-- Add this search bar after the panel title in pnlDrugs -->
<asp:Panel ID="pnlDrugs" runat="server" CssClass="content-card panel">
    <h2 class="panel-title">Drugs List</h2>
    
    <!-- Add this search section -->
    <div class="search-container" style="margin-bottom: 20px; display: flex; gap: 10px;">
        <asp:TextBox ID="txtDrugSearch" runat="server" placeholder="Enter drug name to search" 
            style="padding: 8px; width: 300px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
        <asp:Button ID="btnSearchDrug" runat="server" Text="Search" OnClick="btnSearchDrug_Click"
            style="padding: 8px 15px; background-color: #2c3e50; color: white; border: none; border-radius: 4px; cursor: pointer;" />
        <asp:Button ID="btnClearSearch" runat="server" Text="Clear" OnClick="btnClearSearch_Click"
            style="padding: 8px 15px; background-color: #95a5a6; color: white; border: none; border-radius: 4px; cursor: pointer;" />
    </div>
    
    <asp:GridView ID="gvDrugs" runat="server" CssClass="gridview" 
        AllowPaging="True" OnPageIndexChanging="gvDrugs_PageIndexChanging" 
        AutoGenerateColumns="True" PageSize="10">
    </asp:GridView>
</asp:Panel>

                <asp:Panel ID="pnlOrders" runat="server" CssClass="content-card panel">
                    <h2 class="panel-title">Orders List</h2>
                    <asp:GridView ID="gvOrders" runat="server" CssClass="gridview" 
                        AllowPaging="True" OnPageIndexChanging="gvOrders_PageIndexChanging" 
                        AutoGenerateColumns="False" PageSize="10">
                        <Columns>
                            <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                            <asp:BoundField DataField="PharmacyID" HeaderText="PharmacyID" />
                            <asp:BoundField DataField="PharmacyName" HeaderText="PharmacyName" />
                            <asp:BoundField DataField="DrugID" HeaderText="DrugID"  />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="OrderDate" HeaderText="OrderDate" />
                        </Columns>
                    </asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlStock" runat="server" CssClass="content-card panel">
                    <h2 class="panel-title">Stock Details</h2>
                    <asp:GridView ID="gvStock" runat="server" CssClass="gridview" 
                        AllowPaging="True" OnPageIndexChanging="gvStock_PageIndexChanging" 
                        AutoGenerateColumns="False" PageSize="10">
                        <Columns>
                            <asp:BoundField DataField="StockID" HeaderText="Stock ID" />
                            <asp:BoundField DataField="ItemName" HeaderText="ItemName" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="Price" HeaderText="Price" />
                            <asp:BoundField DataField="Supplier" HeaderText="Supplier"  />
                            <asp:BoundField DataField="ManufactureDate" HeaderText="ManufactureDate" />
                            <asp:BoundField DataField="ExpiryDate" HeaderText="ExpiryDate" />
                        </Columns>
                    </asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlTender" runat="server" CssClass="content-card panel">
                    <h2 class="panel-title">Tender List</h2>
                    <asp:GridView ID="gvTenders" runat="server" CssClass="gridview" 
                        AllowPaging="True" OnPageIndexChanging="gvTenders_PageIndexChanging" 
                        AutoGenerateColumns="False" PageSize="10">
                        <Columns>
                            <asp:BoundField DataField="TenderID" HeaderText="Tender ID" />
                            <asp:BoundField DataField="SupplierName" HeaderText="SupplierName" />
                            <asp:BoundField DataField="TenderNumber" HeaderText="TenderNumber" />
                            <asp:BoundField DataField="ItemCode" HeaderText="ItemCode" />
                            <asp:BoundField DataField="ItemDescription" HeaderText="ItemDescription"  />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="UnitPrice" HeaderText="UnitPrice" />
                        </Columns>
                    </asp:GridView>
                </asp:Panel>

       <!-- First, add this script to the head section -->
<script type="text/javascript">
    function confirmDelete() {
        return confirm("Do you want to delete this supplier?");
    }
</script>

<!-- Then update the Suppliers Panel section -->
<asp:Panel ID="pnlSuppliers" runat="server" CssClass="content-card panel">
    <h2 class="panel-title">Supplier Management</h2>
    <asp:GridView ID="gvSuppliers" runat="server" CssClass="gridview" 
        AllowPaging="True" AutoGenerateColumns="False" 
        DataKeyNames="Email" OnRowDeleting="gvSuppliers_RowDeleting" PageSize="10">
        <Columns>
            <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="True" />
            <asp:BoundField DataField="SupplierName" HeaderText="Supplier Name" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="CompanyName" HeaderText="Company Name" />
            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <div class="action-cell">
                        <asp:Button ID="btnDelete" runat="server" 
                            Text="Delete" 
                            CommandName="Delete" 
                            OnClientClick="return confirmDelete();"
                            CssClass="btn btn-danger"
                            style="background-color: #dc3545;
                                   color: white;
                                   padding: 6px 12px;
                                   border: none;
                                   border-radius: 4px;
                                   cursor: pointer;
                                   font-size: 14px;" />
                    </div>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</asp:Panel>

<!-- Add these styles to your existing CSS -->
<style>
    .btn-danger:hover {
        background-color: #c82333 !important;
    }
    
    .action-cell {
        display: flex;
        gap: 8px;
        justify-content: center;
    }
</style>
                <script type="text/javascript">
                    function confirmDelete() {
                        return confirm("Do you want to delete this phamacist?");
                    }
                </script>

                <asp:Panel ID="pnlPharmacist" runat="server" CssClass="content-card panel">
    <h2 class="panel-title">Pharmacy Management</h2>
    <div class="table-responsive">
        <asp:GridView ID="gvPharmacist" runat="server" 
            AutoGenerateColumns="False" 
            DataKeyNames="Email"
            OnRowDeleting="gvPharmacist_RowDeleting"
            CssClass="gridview"
            AllowPaging="True"
            OnPageIndexChanging="gvPharmacist_PageIndexChanging"
            PageSize="10"
            EmptyDataText="No pharmacy records found. Please add new records.">
            <Columns>
                <asp:BoundField DataField="PharmacyID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="PharmacyName" HeaderText="Pharmacy Name" />
                <asp:BoundField DataField="Email" HeaderText="Email Address" />
                <asp:BoundField DataField="PhoneNumber" HeaderText="Phone Number" />
                <asp:BoundField DataField="CompanyOwner" HeaderText="Owner" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-cell">
                            <asp:Button ID="btnDelete" runat="server" 
                                Text="Delete" 
                                CommandName="Delete" 
                                OnClientClick="return confirmDelete();"
                                CssClass="btn btn-danger"
                                style="background-color: #dc3545;
                                       color: white;
                                       padding: 6px 12px;
                                       border: none;
                                       border-radius: 4px;
                                       cursor: pointer;
                                       font-size: 14px;" />
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</asp:Panel>

<!-- Add these additional styles to your existing CSS section -->
<style>
    .table-responsive {
        overflow-x: auto;
        border-radius: 8px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        margin-top: 20px;
    }

    .btn-danger:hover {
        background-color: #c82333 !important;
    }

    .action-cell {
        display: flex;
        gap: 8px;
        justify-content: center;
    }

    .empty-message {
        text-align: center;
        padding: 30px;
        color: #607d8b;
        font-weight: 500;
        background-color: #f5f5f5;
        border-radius: 8px;
        margin-top: 20px;
    }
    .btn-danger:hover {
    background-color: #c82333 !important;
}

.action-cell {
    display: flex;
    gap: 8px;
    justify-content: center;
}
</style>






                    
               

                <asp:Label ID="lblMessage" runat="server" CssClass="error-message" />
                <asp:Label ID="lblSuccess" runat="server" CssClass="success-message" />
            </div>
        </div>
    </form>
</body>
</html>