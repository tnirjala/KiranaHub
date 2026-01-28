<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyCart.aspx.cs" Inherits="KiranaHub.Pages.User.MyCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --primary-color: #8cd057;
            --secondary-color: #028A0F;
            --background-light: #f8f9fa;
            --text-dark: #2c3e50;
            --accent-color: #3498db;
            --transition-speed: 0.3s;
        }

        .cart-container {
            max-width: 900px; 
            margin: 0 auto;
            padding: 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: white;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.05);
            border-radius: 10px;
        }

        .cart-header {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 15px;
            text-align: center;
            justify-content: center;
        }

            .cart-header h2 {
                color: #1b5e20;
                font-size: 28px;
                margin: 0;
                text-align: center;
            }

                .cart-header h2 i {
                    margin-right: 10px;
                    color: var(--primary-color);
                }

        .cart-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 20px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

            .cart-table th {
                background-color: var(--primary-color);
                color: white;
                padding: 15px;
                text-align: center;
                font-weight: 600;
                text-transform: uppercase;
                font-size: 14px;
                letter-spacing: 0.5px;
            }

            .cart-table td {
                padding: 15px;
                text-align: center;
                vertical-align: middle;
                border-bottom: 1px solid #eee;
                background-color: white;
            }

        .cart-item:hover {
            background-color: rgba(140, 208, 87, 0.05);
        }

            .cart-item:hover td {
                background-color: rgba(140, 208, 87, 0.05);
            }

        .img-container {
            width: 80px;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: white;
            border-radius: 6px;
            padding: 5px;
            margin: 0 auto;
            border: 1px solid #eee;
        }

            .img-container img {
                max-width: 100%;
                max-height: 100%;
                object-fit: contain;
            }

        .product-name {
            font-weight: 600;
            color: var(--text-dark);
        }

        .product-price {
            color: var(--text-dark);
            font-weight: 500;
        }

        .quantity-wrapper {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .quantity-value {
            min-width: 50px;
            height: 35px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: var(--background-light);
            border-radius: 4px;
            font-weight: bold;
            color: var(--text-dark);
        }

        .item-total {
            font-weight: 700;
            color: var(--secondary-color);
        }

        .btn-remove {
            background-color: #e74c3c;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color var(--transition-speed);
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

            .btn-remove:hover {
                background-color: #c0392b;
            }

            .btn-remove:before {
                content: "×";
                margin-right: 5px;
                font-size: 16px;
                font-weight: bold;
            }

        .empty-cart-message {
            font-size: 18px;
            margin: 40px auto;
            color: #888;
            text-align: center;
            display: block;
            padding: 30px;
            background-color: var(--background-light);
            border-radius: 8px;
        }

        .cart-summary {
            margin-top: 30px;
        }

        .summary-box {
            background-color: var(--background-light);
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            margin-left: auto;
            width: 100%;
            max-width: 450px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }

        .summary-label {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-dark);
        }

        .summary-value {
            font-size: 22px;
            font-weight: 700;
            color: var(--secondary-color);
        }

        .checkout-actions {
            margin-top: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-checkout {
            background-color: var(--secondary-color);
            color: white;
            padding: 5px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color var(--transition-speed), transform var(--transition-speed);
            flex: 1;
            min-width: 200px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 8px rgba(2, 138, 15, 0.2);
        }

            .btn-checkout:hover {
                background-color: #017a0e;
                transform: translateY(-2px);
            }

        .btn-continue-shopping {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background-color: white;
            color: var(--secondary-color);
            padding: 12px 25px;
            border: 1px solid var(--secondary-color);
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: background-color var(--transition-speed);
            flex: 1;
        }

            .btn-continue-shopping:hover {
                background-color: rgba(2, 138, 15, 0.05);
            }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .cart-table th:nth-child(1),
            .cart-table td:nth-child(1) {
                display: none;
            }

            .summary-box {
                max-width: 100%;
            }

            .checkout-actions {
                flex-direction: column;
            }
        }

        @media (max-width: 576px) {
            .cart-table th,
            .cart-table td {
                padding: 10px 5px;
                font-size: 14px;
            }

            .img-container {
                width: 60px;
                height: 60px;
            }
        }
    </style>
    <div class="cart-container">
        <div class="cart-header">
            <h2><i class="fas fa-shopping-cart"></i>My Cart</h2>
        </div>

        <div class="cart-content">

            <table class="cart-table" id="cartTable">
                <thead>
                    <tr>

                        <th>Name</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Total</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="cartRepeater" runat="server" OnItemCommand="cartRepeater_ItemCommand">
                        <HeaderTemplate>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="cart-item">

                                <td class="product-name"><%# Eval("ProductName") %></td>
                                <td class="product-price">₹<%# Eval("Price", "{0:N2}") %></td>
                                <td class="product-quantity">
                                    <div class="quantity-wrapper">
                                        <div class="quantity-value"><%# Eval("Quantity") %></div>
                                    </div>
                                </td>
                                <td class="item-total">₹<%# Eval("ItemTotal", "{0:N2}") %></td>
                                <td class="action-column">
                                    <asp:Button ID="btnRemove" runat="server" CommandName="RemoveItem"
                                        CommandArgument='<%# Eval("CartID") %>' Text="Remove" CssClass="btn-remove" />
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>

            <asp:Label ID="lblEmpty" runat="server" Text="Your cart is empty. Start shopping now!" Visible="false" CssClass="empty-cart-message" />

            <div class="cart-summary" runat="server" id="summaryDiv">
                <div class="summary-box">
                    <div class="summary-row">
                        <span class="summary-label">Total:</span>
                        <asp:Label ID="lblTotal" runat="server" CssClass="summary-value" />
                    </div>
                    <div class="checkout-actions">
                        <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" CssClass="btn-checkout" OnClick="btnCheckout_Click" />
                        <a href="/Pages/Products.aspx" class="btn-continue-shopping">Continue Shopping</a>
                    </div>
                </div>
            </div>
        </div>
    </div>



    <!-- Add Font Awesome for icons (can be placed in the master page) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css" />
</asp:Content>
