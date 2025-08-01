<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PharmacyManagement.aspx.cs" Inherits="PharmacySystem.PharmacyManagement" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pharmacy Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        body {
            background-color: #f0f2f5;
        }

        .sidebar {
            height: 100vh;
            width: 280px;
            position: fixed;
            z-index: 1;
            top: 0;
            left: 0;
            background: linear-gradient(135deg, #2b4d6f 0%, #1e88e5 100%);
            padding: 25px 20px;
            color: white;
            box-shadow: 4px 0 15px rgba(0,0,0,0.1);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            display: flex;
            flex-direction: column;
        }

        .sidebar h3 {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
            text-align: center;
        }

        .sidebar .btn {
            width: 100%;
            margin-bottom: 15px;
            padding: 12px 20px;
            font-size: 15px;
            text-align: left;
            border: none;
            border-radius: 8px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .sidebar .btn:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .sidebar .btn-primary {
            background: rgba(255,255,255,0.1);
            color: white;
        }

        .sidebar .btn-primary:hover {
            background: rgba(255,255,255,0.2);
        }

        .sidebar .btn-secondary {
            background: rgba(255,255,255,0.08);
            color: white;
        }

        .sidebar .btn-secondary:hover {
            background: rgba(255,255,255,0.15);
        }

        .sidebar .btn-info {
            background: rgba(255,255,255,0.06);
            color: white;
        }

        .sidebar .btn-info:hover {
            background: rgba(255,255,255,0.12);
        }

        .btn-danger {
            background: rgba(220, 53, 69, 0.8);
            color: white;
            margin-top: auto;
        }

        .btn-danger:hover {
            background: rgba(220, 53, 69, 1);
            color: white;
        }

        .content {
            margin-left: 300px;
            padding: 30px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            padding: 30px !important;
        }

        .card h2 {
            color: #2b4d6f;
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .form-control {
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #e0e0e0;
            margin-bottom: 10px;
        }

        .form-control:focus {
            border-color: #1e88e5;
            box-shadow: 0 0 0 0.2rem rgba(30,136,229,0.25);
        }

        label {
            color: #546e7a;
            font-weight: 500;
            margin-bottom: 8px;
        }

        .btn-success {
            background: #1e88e5;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            font-weight: 500;
            margin-top: 10px;
        }

        .btn-success:hover {
            background: #1976d2;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(30,136,229,0.3);
        }

        .table {
            border-radius: 8px;
            overflow: hidden;
            margin-top: 20px;
        }

        .table thead th {
            background-color: #f8f9fa;
            color: #2b4d6f;
            font-weight: 600;
            border-bottom: 2px solid #e0e0e0;
        }

        .table tbody tr:hover {
            background-color: #f8f9fa;
        }

        .table td, .table th {
            padding: 15px;
            vertical-align: middle;
        }

        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .search-box .form-control {
            margin-bottom: 0;
        }

        @media (max-width: 768px) {
            .sidebar {
                width: 80px;
                padding: 20px 10px;
            }

            .sidebar h3 {
                display: none;
            }

            .sidebar .btn {
                padding: 12px;
                justify-content: center;
            }

            .sidebar .btn span {
                display: none;
            }

            .content {
                margin-left: 100px;
                padding: 20px;
            }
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
        <div class="d-flex">
            <!-- Sidebar -->
           <div class="sidebar">
                <h3>Pharmacy Management</h3>
                <asp:LinkButton ID="btnAddOrder" runat="server" CssClass="btn btn-primary" OnClick="btnAddOrder_Click">
                    <i class="fas fa-plus-circle"></i> <span>Add Order</span>
                </asp:LinkButton>
                <asp:LinkButton ID="btnViewDrugs" runat="server" CssClass="btn btn-secondary" OnClick="btnViewDrugs_Click">
                    <i class="fas fa-pills"></i> <span>View Drugs</span>
                </asp:LinkButton>
                <asp:LinkButton ID="btnViewOrders" runat="server" CssClass="btn btn-info" OnClick="btnViewOrders_Click">
                    <i class="fas fa-clipboard-list"></i> <span>View Orders</span>
                </asp:LinkButton>
                
                <!-- Logout Button -->
                <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn btn-danger" OnClick="btnLogout_Click" OnClientClick="return confirmLogout();">
                    <i class="fas fa-sign-out-alt"></i> <span>Logout</span>
                </asp:LinkButton>
            </div>
            <!-- Main Content -->
            <div class="content">
                <!-- Add Order Panel -->
                <asp:Panel ID="pnlAddOrder" runat="server">
                    <div class="card">
                        <h2><i class="fas fa-plus-circle me-2"></i>Add New Order</h2>
                        <div class="mb-3">
                            <label><i class="fas fa-hospital me-2"></i>Pharmacy ID:</label>
                            <asp:TextBox ID="txtPharmacyID" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label><i class="fas fa-clinic-medical me-2"></i>Pharmacy Name:</label>
                            <asp:TextBox ID="txtPharmacyName" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label><i class="fas fa-pills me-2"></i>Select Drug:</label>
                            <asp:DropDownList ID="ddlDrugID" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label><i class="fas fa-sort-amount-up me-2"></i>Quantity:</label>
                            <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSubmitOrder" runat="server" CssClass="btn btn-success" Text="Submit Order" OnClick="btnSubmitOrder_Click" />
                    </div>
                </asp:Panel>
                <!-- View Drugs Panel -->
                <asp:Panel ID="pnlViewDrugs" runat="server" Visible="false">
    <div class="card">
        <h2><i class="fas fa-pills me-2"></i>Available Drugs</h2>
        <!-- Search Box for Drugs -->
        <div class="search-box">
            <asp:TextBox ID="txtDrugSearch" runat="server" CssClass="form-control" placeholder="Search by drug name, ID, or category..."></asp:TextBox>
            <asp:Button ID="btnSearchDrugs" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearchDrugs_Click" />
            <asp:Button ID="btnClearSearch" runat="server" CssClass="btn btn-secondary" Text="Clear" OnClick="btnClearSearch_Click" />
        </div>
        
        <!-- Add this message label -->
        <asp:Label ID="lblSearchResult" runat="server" CssClass="mt-3 d-block"></asp:Label>
        
        <asp:GridView ID="gvDrugs" runat="server" CssClass="table table-striped"></asp:GridView>
    </div>
</asp:Panel>
                <!-- View Orders Panel -->
                <asp:Panel ID="pnlViewOrders" runat="server" Visible="false">
                    <div class="card">
                        <h2><i class="fas fa-clipboard-list me-2"></i>Order History</h2>
                        <asp:GridView ID="gvOrders" runat="server" CssClass="table table-bordered"></asp:GridView>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>