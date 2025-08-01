<%@ Page Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ContactDetails.aspx.cs" Inherits="SPC_Phamacy.ContactDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Contact Details</title>

    <!-- Custom CSS for Contact Details -->
    <style>
        /* General styling for the page */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fa;
            color: #333;
            margin: 0;
            padding: 0;
        }

        /* Contact details container */
        .contact-container {
            width: 80%;
            margin: 40px auto;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
        }

        /* Heading styles */
        h2 {
            color: #007bff;
            font-size: 28px;
            text-align: center;
            margin-bottom: 20px;
        }

        /* Paragraph styles */
        p {
            font-size: 16px;
            line-height: 1.6;
            margin: 10px 0;
        }

        /* Styling for the address, email, phone */
        .contact-info {
            margin-bottom: 20px;
        }

        .contact-info strong {
            color: #007bff;
        }

        /* Unordered list for working hours */
        ul {
            list-style-type: none;
            padding-left: 0;
        }

        ul li {
            font-size: 16px;
            margin-bottom: 5px;
        }

       

      
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="contact-container">
        <h2>Contact Details</h2>

        <div class="contact-info">
            <p><strong>State Pharmaceutical Cooperation (SPC)</strong></p>
            <p><strong>Address:</strong> 123 Pharma Street,Sri Lanka</p>
            <p><strong>Email:</strong> contact@spcpharmacy.com</p>
            <p><strong>Phone:</strong> 0714457896</p>
           
        </div>

        <p><strong>Working Hours:</strong></p>
        <ul>
            <li>Monday - Friday: 9:00 AM - 5:00 PM</li>
            <li>Saturday: 10:00 AM - 2:00 PM</li>
            <li>Sunday: Closed</li>
        </ul>
</div>
</asp:Content>
