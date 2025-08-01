<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PharmacyServices.aspx.cs" Inherits="SPC_Pharmacy.PharmacyServices" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SPC Pharmacy Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style type="text/css">
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .services-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 20px;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            color: #2c3e50;
            position: relative;
            padding-bottom: 15px;
        }

        .header:after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 3px;
            background: #3498db;
        }

        .service-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .service-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            text-align: center;
        }

        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.15);
        }

        .service-icon {
            font-size: 2.5rem;
            color: #3498db;
            margin-bottom: 15px;
        }

        .service-title {
            font-size: 1.25rem;
            color: #2c3e50;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .service-description {
            color: #7f8c8d;
            margin-bottom: 20px;
            line-height: 1.6;
        }

        .service-button {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            width: 100%;
            font-weight: 500;
        }

        .service-button:hover {
            background-color: #2980b9;
        }

        .service-details {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-top: 30px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            display: none;
        }

        .service-details.active {
            display: block;
        }

        .detail-title {
            color: #2c3e50;
            font-size: 1.5rem;
            margin-bottom: 15px;
            font-weight: 600;
        }

        .detail-content {
            color: #7f8c8d;
            line-height: 1.8;
        }

        @media (max-width: 768px) {
            .services-container {
                padding: 15px;
                margin: 20px auto;
            }

            .service-grid {
                grid-template-columns: 1fr;
            }

            .service-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="services-container">
            <h1 class="header">Our Pharmacy Services</h1>
            
            <div class="service-grid">
                <!-- Prescription Service -->
                <div class="service-card">
                    <i class="fas fa-prescription service-icon"></i>
                    <h3 class="service-title">Prescription Services</h3>
                    <p class="service-description">Professional prescription filling and medication management services.</p>
                    <asp:Button ID="btnPrescription" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnPrescription_Click" />
                </div>

                <!-- Medication Review -->
                <div class="service-card">
                    <i class="fas fa-clipboard-check service-icon"></i>
                    <h3 class="service-title">Medication Review</h3>
                    <p class="service-description">Comprehensive medication review and consultation services.</p>
                    <asp:Button ID="btnMedReview" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnMedReview_Click" />
                </div>

                <!-- Health Screening -->
                <div class="service-card">
                    <i class="fas fa-heartbeat service-icon"></i>
                    <h3 class="service-title">Health Screening</h3>
                    <p class="service-description">Various health screening services and medical tests.</p>
                    <asp:Button ID="btnScreening" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnScreening_Click" />
                </div>

                <!-- Vaccination -->
                <div class="service-card">
                    <i class="fas fa-syringe service-icon"></i>
                    <h3 class="service-title">Vaccination Services</h3>
                    <p class="service-description">Routine and seasonal vaccination services.</p>
                    <asp:Button ID="btnVaccination" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnVaccination_Click" />
                </div>

                <!-- Medical Supplies -->
                <div class="service-card">
                    <i class="fas fa-first-aid service-icon"></i>
                    <h3 class="service-title">Medical Supplies</h3>
                    <p class="service-description">Wide range of medical supplies and equipment.</p>
                    <asp:Button ID="btnSupplies" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnSupplies_Click" />
                </div>

                <!-- Health Advice -->
                <div class="service-card">
                    <i class="fas fa-user-md service-icon"></i>
                    <h3 class="service-title">Health Advice</h3>
                    <p class="service-description">Professional health consultation and advice.</p>
                    <asp:Button ID="btnAdvice" runat="server" 
                        Text="View Details" 
                        CssClass="service-button"
                        OnClick="btnAdvice_Click" />
                </div>
            </div>

            <!-- Service Details Panel -->
            <asp:Panel ID="pnlServiceDetails" runat="server" CssClass="service-details">
                <h2 class="detail-title">
                    <asp:Label ID="lblServiceTitle" runat="server"></asp:Label>
                </h2>
                <div class="detail-content">
                    <asp:Label ID="lblServiceDetails" runat="server"></asp:Label>
                </div>
            </asp:Panel>
        </div>
    </form>
</body>
</html>