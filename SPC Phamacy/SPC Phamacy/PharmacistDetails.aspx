<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PharmacistDetails.aspx.cs" Inherits="SPC_Phamacy.PharmacistDetails" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Pharmacy Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
    <script type="text/javascript">
        function confirmDelete() {
            return confirm("Are you sure you want to delete this record?");
        }
    </script>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f6f9fc 0%, #e9ecef 100%);
            padding: 30px 15px;
            min-height: 100vh;
        }
        
        .container {
            width: 95%;
            max-width: 1200px;
            margin: 20px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            position: relative;
        }
        
        .container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #4CAF50, #2196F3);
            border-radius: 12px 12px 0 0;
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
        
        .table-responsive {
            overflow-x: auto;
            border-radius: 8px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-top: 20px;
        }
        
        #gvphamacist {
            width: 100%;
            border-collapse: collapse;
            border-spacing: 0;
            background-color: #fff;
            font-size: 15px;
            border-radius: 8px;
            overflow: hidden;
        }
        
        #gvphamacist th {
           background-color: #2c3e50;
            color: white;
            padding: 15px 18px;
            text-align: left;
            font-weight: 500;
            position: relative;            
            height: 50px;
        }
        
        #gvphamacist th:after {
            content: '';
            position: absolute;
            right: 0;
            top: 25%;
            height: 50%;
            width: 1px;
            background-color: rgba(255, 255, 255, 0.2);
        }
        
        #gvphamacist th:last-child:after {
            display: none;
        }
        
        #gvphamacist td {
            padding: 15px 18px;
            border-bottom: 1px solid #e0e0e0;
            color: #546e7a;
            transition: all 0.3s;
        }
        
        #gvphamacist tr:last-child td {
            border-bottom: none;
        }
        
        #gvphamacist tr:hover td {
            background-color: #f5f9ff;
        }
        
        .btn {
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            font-size: 14px;
            transition: all 0.3s ease;
            border: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .btn-danger {
            background: linear-gradient(135deg, #F44336, #D32F2F);
            color: white;
        }
        
        .btn-danger:hover {
            background: linear-gradient(135deg, #D32F2F, #B71C1C);
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(211, 47, 47, 0.3);
        }
        
        .btn-edit {
            background: linear-gradient(135deg, #2196F3, #1976D2);
            color: white;
            margin-right: 8px;
        }
        
        .btn-edit:hover {
            background: linear-gradient(135deg, #1976D2, #0D47A1);
            transform: translateY(-2px);
            box-shadow: 0 4px 10px rgba(25, 118, 210, 0.3);
        }
        
        .action-cell {
            display: flex;
            gap: 8px;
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
        
        @media screen and (max-width: 768px) {
            .container {
                width: 100%;
                padding: 20px 15px;
            }
            
            #gvphamacist th, 
            #gvphamacist td {
                padding: 12px 10px;
                font-size: 14px;
            }
            
            .btn {
                padding: 6px 12px;
                font-size: 13px;
            }
            
            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h2><i class="fas fa-clinic-medical"></i> Pharmacy Management</h2>
            
            <div class="table-responsive">
                <asp:GridView ID="gvphamacist" runat="server" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="Email"
                    OnRowDeleting="gvphamacist_RowDeleting"
                    EmptyDataText="<div class='empty-message'>No pharmacy records found. Please add new records.</div>"
                    GridLines="None">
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
                                        CssClass="btn btn-danger" />
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>