<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DrugsAdd.aspx.cs" Inherits="SPC.DrugsAdd" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Drugs - SPC Pharmacy</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            background: linear-gradient(135deg, #f6f9fc 0%, #e9ecef 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }

        .form-container {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            max-width: 900px;
            width: 100%;
            position: relative;
            flex: 0 1 auto;
        }

        .form-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #4CAF50, #2196F3);
            border-radius: 20px 20px 0 0;
        }

        h2 {
            color: #2c3e50;
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 30px;
            text-align: center;
            position: relative;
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

        /* Two-column form layout */
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #546e7a;
            font-weight: 500;
            font-size: 14px;
        }

        .form-group i {
            position: absolute;
            left: 15px;
            top: 40px;
            color: #90a4ae;
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .form-group input:focus {
            border-color: #4CAF50;
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
            outline: none;
            background: white;
        }

        .message-container {
            grid-column: span 2;
            margin-bottom: 20px;
        }

        .btn-group {
            grid-column: span 2;
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 15px;
            margin-top: 30px;
        }

        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 500;
            font-size: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s ease;
        }

        .btn i {
            font-size: 16px;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-add {
            background: linear-gradient(135deg, #4CAF50, #388E3C);
            color: white;
        }

        .btn-update {
            background: linear-gradient(135deg, #FFC107, #FFA000);
            color: white;
        }

        .btn-delete {
            background: linear-gradient(135deg, #F44336, #D32F2F);
            color: white;
        }

        .btn-find {
            background: linear-gradient(135deg, #2196F3, #1976D2);
            color: white;
        }

        .btn-clear {
            background: linear-gradient(135deg, #9E9E9E, #616161);
            color: white;
        }
        
        .btn-logout {
            background: linear-gradient(135deg, #607D8B, #455A64);
            color: white;
        }

        .success-message {
            color: #4CAF50;
            text-align: center;
            padding: 10px;
            border-radius: 8px;
            background: rgba(76, 175, 80, 0.1);
        }

        .error-message {
            color: #F44336;
            text-align: center;
            padding: 10px;
            border-radius: 8px;
            background: rgba(244, 67, 54, 0.1);
        }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }

            .message-container,
            .btn-group {
                grid-column: 1;
            }

            .btn-group {
                grid-template-columns: 1fr;
            }

            .form-container {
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
        <div class="form-container">
            <h2>Manage Drugs</h2>
            
            <div class="form-grid">
                <div class="message-container">
                    <asp:Label ID="lblMessage" runat="server" CssClass="success-message" Visible="false"></asp:Label>
                    <asp:Label ID="lblError" runat="server" CssClass="error-message" Visible="false"></asp:Label>
                </div>
                
                <div class="form-group">
                    <label for="txtDrugID">Drug ID (For Update/Delete)</label>
                    <i class="fas fa-fingerprint"></i>
                    <asp:TextBox ID="txtDrugID" runat="server" placeholder="Enter Drug ID"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtDrugName">Drug Name</label>
                    <i class="fas fa-capsules"></i>
                    <asp:TextBox ID="txtDrugName" runat="server" placeholder="Enter Drug Name"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtPrice">Price</label>
                    <i class="fas fa-tag"></i>
                    <asp:TextBox ID="txtPrice" runat="server" placeholder="Enter Price"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtManufacturer">Manufacture Company</label>
                    <i class="fas fa-industry"></i>
                    <asp:TextBox ID="txtManufacturer" runat="server" placeholder="Enter Manufacturer"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtManufactureDate">Manufacture Date</label>
                    <i class="fas fa-calendar-plus"></i>
                    <asp:TextBox ID="txtManufactureDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                
                <div class="form-group">
                    <label for="txtExpiryDate">Expiry Date</label>
                    <i class="fas fa-calendar-times"></i>
                    <asp:TextBox ID="txtExpiryDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>

                <div class="btn-group">
                    <asp:Button ID="btnAddDrug" runat="server" Text="Add Drug" CssClass="btn btn-add" OnClick="btnAddDrug_Click" />
                    <asp:Button ID="btnUpdateDrug" runat="server" Text="Update Drug" CssClass="btn btn-update" OnClick="btnUpdateDrug_Click" />
                    <asp:Button ID="btnDeleteDrug" runat="server" Text="Delete Drug" CssClass="btn btn-delete" OnClick="btnDeleteDrug_Click" />
                    <asp:Button ID="btnFindDrug" runat="server" Text="Find Drug" CssClass="btn btn-find" OnClick="btnFindDrug_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-clear" OnClick="btnClear_Click" />
                    <asp:Button ID="btnLogout" runat="server" Text="Back " CssClass="btn btn-logout" OnClick="btnLogout_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>