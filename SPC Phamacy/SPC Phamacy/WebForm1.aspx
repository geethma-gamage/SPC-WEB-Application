<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="SPC_Phamacy.WebForm1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    Home Page
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="display: flex; justify-content: center; align-items: center; height: 50vh;">
        <asp:Image ID="Image1" runat="server" Height="198px" ImageUrl="~/Images/SPC_Logo.jpg" Width="321px" />
    </div>
</asp:Content>
