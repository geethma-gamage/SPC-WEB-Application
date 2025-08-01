<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StockAdd.aspx.cs" Inherits="SPC_Phamacy.StockAdd" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Stock Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style type="text/css">
        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
            background-color: #f5f6fa;
            overflow: auto;
        }

        body {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .form-container {
            width: 100%;
            max-width: 1200px;
            padding: 25px;
            background-color: #ffffff;
            border: none;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            max-height: 90vh;
            overflow-y: auto;
        }

        /* Show scrollbar for Chrome, Safari and Opera */
        .form-container::-webkit-scrollbar {
            width: 8px;
            display: block;
        }

        .form-container::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 4px;
        }

        .form-container::-webkit-scrollbar-thumb {
            background: #888;
            border-radius: 4px;
        }

        .form-container::-webkit-scrollbar-thumb:hover {
            background: #555;
        }

        /* Show scrollbar for Firefox */
        .form-container {
            scrollbar-width: thin;
            scrollbar-color: #888 #f1f1f1;
        }

        .form-container h2 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 25px;
            font-weight: 600;
            position: relative;
        }

        .form-container h2:after {
            content: '';
            display: block;
            width: 60px;
            height: 3px;
            background: #3498db;
            margin: 12px auto 0;
        }

        /* Form Grid Layout */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        .form-group label {
            display: block;
            width: 100%;
            margin-bottom: 8px;
            color: #34495e;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid #dce4e8;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
            outline: none;
        }

        /* Special grid placement for message */
        .message-container {
            grid-column: span 2;
            margin-top: 15px;
        }

        .button-group {
            grid-column: span 2;
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 12px;
            margin-top: 30px;
        }

        .button {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Button Colors */
        #btnAdd {
            background-color: #2ecc71;
            color: white;
        }

        #btnUpdate {
            background-color: #3498db;
            color: white;
        }

        #btnDelete {
            background-color: #e74c3c;
            color: white;
        }

        #btnFind {
            background-color: #f1c40f;
            color: white;
        }

        #btnClear {
            background-color: #95a5a6;
            color: white;
        }

        .btn-logout {
         background: linear-gradient(135deg, #607D8B, #455A64);
         color: white;
         }

        .button:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .button:active {
            transform: translateY(0);
        }

        .message {
            display: block;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            font-weight: 500;
        }

        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .form-container {
                width: 95%;
                padding: 15px;
            }
            
            .button-group {
                grid-template-columns: 1fr;
                grid-column: 1;
            }
            
            .message-container {
                grid-column: 1;
            }
            .logout-link:hover {
             background-color: rgba(231, 76, 60, 1);
             border-left: 4px solid #fff;
              }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="form-container">
            <h2>Stock Management</h2>
            
            <div class="form-grid">
                <div class="form-group">
                    <label>Stock ID:</label>
                    <asp:TextBox ID="txtStockID" runat="server" CssClass="form-control" placeholder="Enter Stock ID"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Item Name:</label>
                    <asp:TextBox ID="txtItemName" runat="server" CssClass="form-control" placeholder="Enter Item Name"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Quantity:</label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" placeholder="Enter Quantity"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Price:</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="Enter Price"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Supplier:</label>
                    <asp:TextBox ID="txtSupplier" runat="server" CssClass="form-control" placeholder="Enter Supplier Name"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Manufacture Date:</label>
                    <asp:TextBox ID="txtManufactureDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Expiry Date:</label>
                    <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
          
                <div class="button-group">
                    <asp:Button ID="btnAdd" runat="server" Text="Add Stock" CssClass="button" OnClick="btnAdd_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="button" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="button" OnClick="btnDelete_Click" />
                    <asp:Button ID="btnFind" runat="server" Text="Find" CssClass="button" OnClick="btnFind_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="button" OnClick="btnClear_Click" />
                    <asp:Button ID="btnLogout" runat="server" Text="Back " CssClass="btn btn-logout" OnClick="btnLogout_Click" Height="48px" Width="125px" />
                </div>

                <div class="message-container">
                    <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>
                </div>
            </div>
        </div>
    </form>
</body>
</html>