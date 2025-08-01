<%@ Page Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="SPC_Phamacy.Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

     Products - Sri Lankan Medicines 
   
    <style>
        .product-container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-container">

        

        <!-- GridView to Display Products -->
        <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" CssClass="table table-striped">
            <Columns>
                <asp:BoundField DataField="MedicineName" HeaderText="Medicine Name" SortExpression="MedicineName" />
                <asp:BoundField DataField="Price" HeaderText="Price (LKR)" SortExpression="Price" DataFormatString="{0:N2}" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
