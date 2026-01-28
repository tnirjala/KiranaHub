<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="KiranaHub.Pages.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        
        .products-page-container {
            padding: 40px 0 60px;
            background-color: #f9fbf8;
            background-image: linear-gradient(to bottom, rgba(220, 237, 200, 0.2), rgba(255, 255, 255, 0.6));
        }

        /* Header Section with Filter Layout */
        .header-section {
            position: relative;
            margin-bottom: 40px;
            padding-bottom: 20px;
        }

            .header-section::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 80%;
                height: 1px;
                background: linear-gradient(90deg, transparent, rgba(76, 175, 80, 0.3), transparent);
            }

       
        .page-header {
            text-align: center;
            margin-bottom: 20px;
            padding: 0 150px;
        }

        .page-title {
            font-size: 3.2rem;
            font-weight: 700;
            color: #1b5e20;
            margin-bottom: 15px;
            position: relative;
            letter-spacing: -0.5px;
            text-shadow: 1px 1px 1px rgba(255, 255, 255, 0.8);
        }

            .page-title:after {
                content: '';
                position: absolute;
                bottom: -10px;
                left: 50%;
                transform: translateX(-50%);
                width: 100px;
                height: 4px;
                background: linear-gradient(90deg, #8cd057, #4caf50);
                border-radius: 4px;
            }

        .page-subtitle {
            font-size: 1.2rem;
            color: #424242;
            max-width: 700px;
            line-height: 1.6;
            font-weight: 300;
            margin: 0 auto;
        }

      
        .filter-section-small {
            position: absolute;
            top: 0px;
            right: 10px;
          
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(76, 175, 80, 0.15);
            padding: 12px;
          
            width: 380px;
            display: flex;
            flex-direction: row;
            z-index: 10;
        }

            .filter-section-small::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 3px;
                background: linear-gradient(90deg, #8cd057, #4caf50);
                border-top-left-radius: 12px;
                border-top-right-radius: 12px;
            }

        .filter-group {
            margin-bottom: 5px;
        }

        .filter-label {
            display: block;
            font-size: 0.8rem;
            margin-bottom: 4px;
            color: #2e7d32;
            font-weight: 500;
        }

        .filter-control {
            width: 100%;
            padding: 6px 8px;
            border: 1px solid #c8e6c9;
            border-radius: 6px;
            background-color: white;
            font-size: 0.85rem;
            color: #333;
            transition: all 0.3s ease;
        }

            .filter-control:focus {
                outline: none;
                border-color: #8cd057;
                box-shadow: 0 0 0 2px rgba(140, 208, 87, 0.2);
            }

        .filter-reset {
            color: #4caf50;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
            display: block;
            margin-top: 4px;
            font-size: 0.8rem;
            padding: 3px;
            border-radius: 4px;
        }

            .filter-reset:hover {
                background-color: rgba(140, 208, 87, 0.1);
                color: #2e7d32;
                text-decoration: none;
            }

        /* Enhanced Category Section */
        .category-section {
            margin-bottom: 50px;
            position: relative;
        }

        .category-header {
            font-size: 2.4rem;
            font-weight: 700;
            color: #2e7d32;
            margin-bottom: 25px;
            position: relative;
            padding-bottom: 15px;
            display: inline-block;
        }

            .category-header::before {
                content: '✦';
                color: #8cd057;
                margin-right: 10px;
                font-size: 1.8rem;
                vertical-align: middle;
            }

            .category-header::after {
                content: '';
                position: absolute;
                left: 0;
                bottom: 0;
                width: 100%;
                height: 3px;
                background: linear-gradient(90deg, #8cd057, transparent);
                border-radius: 2px;
            }

        
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 25px;
        }

      
        .no-products-container {
            text-align: center;
            padding: 40px 20px;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            margin-top: 30px;
        }

        .no-products-title {
            color: #2e7d32;
            font-size: 1.8rem;
            margin-bottom: 15px;
        }

        .no-products-text {
            color: #616161;
            margin-bottom: 20px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .no-products-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #4caf50;
            color: white;
            border-radius: 8px;
            text-decoration: none;
            transition: all 0.3s;
        }

            .no-products-btn:hover {
                background-color: #2e7d32;
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            }

        /* Responsive Adjustments */
        @media (max-width: 992px) {
            .page-header {
                padding: 0 20px;
            }
        }

        @media (max-width: 768px) {
            .page-title {
                font-size: 2.5rem;
            }

            .category-header {
                font-size: 2rem;
            }

            .filter-section-small {
                position: relative;
                top: 0;
                right: 0;
                width: 100%;
                max-width: 300px;
                margin: 0 auto 20px;
            }

            .page-header {
                padding: 0;
            }
        }

        @media (max-width: 576px) {
            .page-title {
                font-size: 2rem;
            }

            .category-header {
                font-size: 1.8rem;
            }
        }
    </style>

    <div class="products-page-container">
        <div class="container">
            <!-- Header Section with Centered Title and Right Filter -->
            <div class="header-section">
                <!-- Centered Page Header -->
                <div class="page-header">
                    <h1 class="page-title">Our Fresh Products</h1>
                    <p class="page-subtitle">Discover high-quality groceries handpicked for your family's health and happiness</p>
                </div>

                <!-- Small Cute Filter Section (Right Side) -->
                <div class="filter-section-small">
                    <!-- Filter Header with cute design -->


                    <!-- Filter Controls -->
                    <div class="filter-group">
                        <label class="filter-label">Sort By</label>
                        <asp:DropDownList ID="ddlSortBy" runat="server" CssClass="filter-control" AutoPostBack="true" OnSelectedIndexChanged="ddlSortBy_SelectedIndexChanged">
                            <asp:ListItem Value="name_asc">Name (A-Z)</asp:ListItem>
                            <asp:ListItem Value="name_desc">Name (Z-A)</asp:ListItem>
                            <asp:ListItem Value="price_asc">Price (Low to High)</asp:ListItem>
                            <asp:ListItem Value="price_desc">Price (High to Low)</asp:ListItem>
                            <asp:ListItem Value="stock_asc">Stock (Low to High)</asp:ListItem>
                            <asp:ListItem Value="stock_desc">Stock (High to Low)</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="filter-group">
                        <label class="filter-label">Category</label>
                        <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="filter-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFilterCategory_SelectedIndexChanged">
                            <asp:ListItem Value="0">All Categories</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                   
                    <span class="filter-reset" onclick="resetFilters()">Reset All</span>
                </div>
            </div>

           
            <asp:Repeater ID="rptCategories" runat="server" OnItemDataBound="rptCategories_ItemDataBound">
                <ItemTemplate>
                    <div class="category-section">
                        <h2 class="category-header"><%# Eval("CategoryName") %></h2>

                        <div class="product-grid">
                            <asp:Repeater ID="rptProducts" runat="server">
                                <ItemTemplate>
                                    <div class="product-card">
                                        <div class="product-image">
                                            <img src='<%# ResolveUrl(Eval("ImagePath").ToString()) %>' alt='<%# Eval("ProductName") %>' />
                                            <span class="stock-status <%# GetStockStatusClass(Convert.ToInt32(Eval("StockQuantity"))) %>">
                                                <%# Convert.ToInt32(Eval("StockQuantity")) <= 0 ? "Out of Stock" : Convert.ToInt32(Eval("StockQuantity")) <= 10 ? "Low Stock" : "In Stock" %>
                                            </span>
                                        </div>
                                        <div class="product-info">
                                            <h3 class="product-name"><%# Eval("ProductName") %></h3>
                                            <p class="product-price">₹<%# Eval("Price", "{0:N2}") %></p>
                                            <div class="product-actions">
                                                <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-add-cart"
                                                    CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' OnClick="btnAddToCart_Click" />
                                                <asp:Button ID="btnShopNow" runat="server" Text="Order Now" CssClass="btn btn-shop-now"
                                                    CommandName="ShopNow" CommandArgument='<%# Eval("ProductID") %>' OnClick="btnShopNow_Click" />

                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

         
            <asp:Panel ID="pnlNoCategories" runat="server" CssClass="no-products-container" Visible="false">
                <h3 class="no-products-title">No Products Available</h3>
                <p class="no-products-text">We're currently updating our inventory. Please check back later or explore our other categories for fresh products.</p>
                <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="~/" CssClass="no-products-btn">Back to Home</asp:HyperLink>
            </asp:Panel>
        </div>
    </div>

    <script>
        function resetFilters() {
            document.getElementById('<%= ddlSortBy.ClientID %>').selectedIndex = 0;
            document.getElementById('<%= ddlFilterCategory.ClientID %>').selectedIndex = 0;
            __doPostBack('<%= ddlSortBy.UniqueID %>', '');
        }
    </script>
</asp:Content>
