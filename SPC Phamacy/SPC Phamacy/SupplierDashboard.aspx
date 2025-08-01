<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SupplierDashboard.aspx.cs" Inherits="SPC_Phamacy.supplierpanel_aspx" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Supplier Panel - SPC Pharmacy</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f6fa;
        }

        .sidebar {
            height: 100vh;
            width: 280px;
            position: fixed;
            background: linear-gradient(180deg, #2c3e50 0%, #3498db 100%);
            padding-top: 20px;
            color: white;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
        }

        .sidebar h2 {
            text-align: center;
            padding: 20px 0;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .sidebar-link {
            padding: 15px 25px;
            text-decoration: none;
            font-size: 16px;
            color: white;
            display: block;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .sidebar-link:hover {
            background-color: rgba(255,255,255,0.1);
            border-left: 4px solid #fff;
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
            background-color: rgba(231, 76, 60, 1);
            border-left: 4px solid #fff;
        }

        .main-content {
            margin-left: 280px;
            padding: 30px;
        }

        .panel-header {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .grid-container {
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            overflow-x: auto;
        }
        .gridview {
            margin-top: 20px;
            border-collapse: collapse;
            width: 100%;
            font-size: 16px;
        }

        .gridview th, .gridview td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        .gridview th {
            background-color: #2c3e50;
            color: white;
            height: 50px;
            font-size: 17px;
        }

        .gridview td {
            height: 45px;
        }

        .gridview tr:nth-child(even) {
            background-color: #f2f2f2;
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
        <div class="sidebar">
            <h2>SPC Supplier Panel</h2>
            <asp:LinkButton ID="lnkTenders" runat="server" OnClick="lnkTenders_Click" CssClass="sidebar-link">
                <i class="fas fa-file-contract"></i> View Tenders
            </asp:LinkButton>
            <asp:LinkButton ID="lnkAddTender" runat="server" OnClick="lnkAddTender_Click" CssClass="sidebar-link">
                <i class="fas fa-plus-circle"></i> Add Tender
            </asp:LinkButton>
            <asp:LinkButton ID="lnkDrugs" runat="server" OnClick="lnkDrugs_Click" CssClass="sidebar-link">
                <i class="fas fa-pills"></i> Drug Details
            </asp:LinkButton>
           
            <asp:LinkButton ID="lnkLogout" runat="server" OnClick="lnkLogout_Click" CssClass="logout-link" OnClientClick="return confirmLogout();">
                <i class="fas fa-sign-out-alt"></i> Logout
            </asp:LinkButton>
        </div>

        <div class="main-content">
            <!-- Tenders Panel -->
            <asp:Panel ID="pnlTenders" runat="server" Visible="false">
                <div class="panel-header">
                    <h2><i class="fas fa-file-contract"></i> Tenders</h2>
                </div>
                <div class="grid-container">
                    <asp:GridView ID="gvTenders" runat="server" 
                        AutoGenerateColumns="True" 
                        CssClass="gridview"
                        AllowPaging="True"
                        PageSize="10"
                        OnPageIndexChanging="gvTenders_PageIndexChanging">
                    </asp:GridView>
                </div>
            </asp:Panel>

            <!-- Drug Details Panel -->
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

        </div>
    </form>
</body>
</html>