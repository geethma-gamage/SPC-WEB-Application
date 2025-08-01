<%@ Page Title="Products Details" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="SPC_Phamacy.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title> Gallery - SPC Pharmacy </title> 
    <style>
        .products-container {
            padding: 4rem 0;
            background-color: #f9f9f9;
            max-width: 1200px;
            margin: 0 auto;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            margin-bottom: 3rem;
            overflow: hidden;
            border: 1px solid #eee;
        }

        .product-card:hover {
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .product-content {
            display: flex;
            padding: 0;
            gap: 0;
        }

        .product-image-section {
            flex: 0 0 350px;
            background: linear-gradient(to bottom right, #f8f9fa, #e9ecef);
            padding: 3rem;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .product-image-section::after {
            content: '';
            position: absolute;
            width: 150%;
            height: 150%;
            background: radial-gradient(circle, rgba(255,255,255,0.2) 0%, rgba(255,255,255,0) 70%);
            top: -25%;
            left: -25%;
            pointer-events: none;
        }

        .product-image {
            width: 80%;
            height: auto;
            object-fit: contain;
            filter: drop-shadow(0 5px 15px rgba(0,0,0,0.1));
        }

        .}

        .product-details {
            flex: 1;
            padding: 2.5rem;
            position: relative;
        }

        .product-title {
            font-size: 2rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 0.8rem;
            letter-spacing: -0.5px;
        }

        .product-category {
            display: inline-block;
            background: #e1f0ff;
            color: #0077b6;
            padding: 0.5rem 1.2rem;
            border-radius: 25px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .product-description {
            color: #555;
            margin-bottom: 2rem;
            line-height: 1.8;
            font-size: 1.05rem;
        }

        .product-features {
            margin-bottom: 2rem;
            background-color: #fafafa;
            padding: 1.5rem;
            border-radius: 10px;
        }

        .feature-list {
            list-style: none;
            padding: 0;
            margin: 0;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
        }

        .feature-item {
            padding: 0.7rem 0;
            color: #333;
            display: flex;
            align-items: center;
            gap: 0.8rem;
            font-weight: 500;
        }

        .feature-item:before {
            content: '✓';
            display: flex;
            align-items: center;
            justify-content: center;
            width: 22px;
            height: 22px;
            background-color: #2ecc71;
            color: white;
            border-radius: 50%;
            font-size: 0.8rem;
            flex-shrink: 0;
        }

        .product-price {
            font-size: 1.8rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 2rem;
            position: relative;
            display: inline-block;
        }

        .product-price::after {
            content: '';
            position: absolute;
            height: 3px;
            width: 100%;
            background: linear-gradient(to right, #3498db, transparent);
            bottom: -5px;
            left: 0;
        }

        .product-actions {
            display: flex;
            gap: 1.2rem;
            margin-bottom: 2rem;
        }

        .action-button {
            padding: 1rem 2.5rem;
            border: none;
            border-radius: 30px;
            font-weight: 600;
            cursor: pointer;
            letter-spacing: 0.5px;
            position: relative;
            overflow: hidden;
        }

        .buy-now {
            background: linear-gradient(45deg, #3498db, #2980b9);
            color: white;
        }

        .buy-now:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(52, 152, 219, 0.4);
        }

        .buy-now::after {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            top: 0;
            left: -100%;
            background: linear-gradient(90deg, rgba(255,255,255,0) 0%, rgba(255,255,255,0.2) 50%, rgba(255,255,255,0) 100%);
          
        }

        .buy-now:hover::after {
            left: 100%;
        }

        .add-to-cart {
            background: white;
            color: #3498db;
            border: 2px solid #3498db;
        }

        .add-to-cart:hover {
            background: #f8f9fa;
        }

        .product-meta {
            margin-top: 2rem;
            padding-top: 1.5rem;
            border-top: 1px solid #eee;
            display: flex;
            gap: 2.5rem;
            color: #777;
            font-size: 0.9rem;
        }

        /* Responsive adjustments */
        @media (max-width: 992px) {
            .product-content {
                flex-direction: column;
            }

            .product-image-section {
                flex: none;
                width: 100%;
                max-height: 350px;
            }
            
            .feature-list {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 576px) {
            .products-container {
                padding: 2rem 1rem;
            }
            
            .product-details {
                padding: 1.5rem;
            }
            
            .product-title {
                font-size: 1.6rem;
            }
            
            .feature-list {
                grid-template-columns: 1fr;
            }
            
            .product-actions {
                flex-direction: column;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="products-container">
        <!-- Fish Oil Product -->
        <div class="product-card">
            <div class="product-content">
                <div class="product-image-section">
                    <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/Fish.png" CssClass="product-image" />
                </div>
                <div class="product-details">
                    <h2 class="product-title">Omega-3 Fish Oil</h2>
                    <span class="product-category">Supplements</span>
                    <p class="product-description">
                        High-quality Omega-3 fish oil supplement supporting heart, brain, and joint health. 
                        Our premium formula contains concentrated EPA and DHA fatty acids sourced from wild-caught fish.
                    </p>
                    <div class="product-features">
                        <ul class="feature-list">
                            <li class="feature-item">1000mg per soft gel capsule</li>
                            <li class="feature-item">Supports cardiovascular health</li>
                            <li class="feature-item">Promotes brain function</li>
                            <li class="feature-item">Anti-inflammatory properties</li>
                        </ul>
                    </div>
                    <div class="product-price">Rs.6000.00</div>
                    <div class="product-actions">
                        <asp:Label ID="Label2" runat="server" Text="You Can Buy Now"></asp:Label>    
                    </div>
                </div>
            </div>
        </div>

        <!-- Panadol Product -->
        <div class="product-card">
            <div class="product-content">
                <div class="product-image-section">
                    <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/pandols.png" CssClass="product-image" />
                     <asp:Image ID="Image4" runat="server" ImageUrl="~/Images/pandols intro.png" CssClass="product-image" />
                </div>
                <div class="product-details">
                    <h2 class="product-title">Panadol Extra</h2>
                    <span class="product-category">Pain Relief</span>
                    <p class="product-description">
                        Fast-acting pain relief medication combining paracetamol and caffeine. 
                        Effectively treats headaches, migraines, muscle aches, and other common pains.
                    </p>
                    <div class="product-features">
                        <ul class="feature-list">
                            <li class="feature-item">Fast pain relief</li>
                            <li class="feature-item">Gentle on stomach</li>
                            <li class="feature-item">Contains caffeine for enhanced effect</li>
                            <li class="feature-item">Safe for regular use as directed</li>
                        </ul>
                    </div>
                    <div class="product-price">Rs.3900.00</div>
                    <div class="product-actions">
                        <asp:Label ID="Label1" runat="server" Text="You can Buy Now"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <!-- Metformin Product -->
        <div class="product-card">
            <div class="product-content">
                <div class="product-image-section">
                    <asp:Image ID="Image3" runat="server" ImageUrl="~/Images/met.png" CssClass="product-image" />
                </div>
                <div class="product-details">
                    <h2 class="product-title">Metformin</h2>
                    <span class="product-category">Prescription</span>
                    <p class="product-description">
                        Prescription medication for type 2 diabetes management. 
                        Helps control blood sugar levels and improves insulin sensitivity.
                    </p>
                    <div class="product-features">
                        <ul class="feature-list">
                            <li class="feature-item">Requires valid prescription</li>
                            <li class="feature-item">Available in multiple strengths</li>
                            <li class="feature-item">Extended-release formula available</li>
                            <li class="feature-item">Regular monitoring required</li>
                        </ul>
                    </div>
                    <div class="product-price">Prescription Required</div>
                     <div class="product-price">Rs.3900.00</div>
                    <div class="product-actions">
                        <asp:Label ID="Label3" runat="server" Text="You Can Buy Now"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>