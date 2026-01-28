<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="KiranaHub.Pages.User.Checkout" %>

<asp:Content ID="Content2" ContentPlaceHolderID="TitleContent" runat="server">
    Checkout-KiranaHUb
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --primary-color: #8cd057;
            --secondary-color: #028A0F;
            --background-light: #f8f9fa;
            --text-dark: #2c3e50;
            --accent-color: #3498db;
            --transition-speed: 0.3s;
            --gold-accent: #FFD700;
            --platinum: #E5E4E2;
            --light-gray: #f4f6f8;
            --border-color: #e0e0e0;
            --success-color: #2ecc71;
            --danger-color: #e74c3c;
        }

        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap');



        .checkout-container {
            max-width: 900px;
            margin: 40px auto;
            padding: 40px;
            border-radius: 20px;
            background: white;
            box-shadow: 0 15px 60px rgba(0, 0, 0, 0.08);
            position: relative;
            overflow: hidden;
            transition: transform 0.4s ease, box-shadow 0.4s ease;
            border: 1px solid rgba(255, 255, 255, 0.3);
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
        }

            .checkout-container:before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                height: 8px;
                background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            }

            .checkout-container:hover {
                transform: translateY(-5px);
                box-shadow: 0 20px 80px rgba(0, 0, 0, 0.12);
            }

        .checkout-title {
            color: var(--secondary-color);
            text-align: center;
            margin-bottom: 40px;
            font-weight: 700;
            font-size: 2.2rem;
            position: relative;
            padding-bottom: 15px;
            letter-spacing: -0.5px;
            width: 100%;
        }

            .checkout-title:after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 120px;
                height: 4px;
                background: linear-gradient(90deg, var(--primary-color), var(--gold-accent));
                border-radius: 2px;
            }

        .checkout-form {
            flex: 1;
            min-width: 300px;
        }

        .order-summary {
            flex: 1;
            min-width: 300px;
            background: var(--light-gray);
            border-radius: 16px;
            padding: 25px;
            position: relative;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.04);
            border-left: 5px solid var(--primary-color);
        }

        .summary-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px dashed var(--border-color);
            display: flex;
            align-items: center;
        }

            .summary-title:before {
                content: '\f07a';
                font-family: 'Font Awesome 5 Free';
                font-weight: 900;
                margin-right: 12px;
                font-size: 1.2rem;
                color: var(--primary-color);
                background: rgba(140, 208, 87, 0.1);
                width: 36px;
                height: 36px;
                display: flex;
                align-items: center;
                justify-content: center;
                border-radius: 50%;
            }

        .cart-item {
            display: flex;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid var(--border-color);
        }

        .cart-item-image {
            width: 60px;
            height: 60px;
            border-radius: 8px;
            background: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 16px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            border: 1px solid rgba(0, 0, 0, 0.05);
        }

            .cart-item-image i {
                font-size: 24px;
                color: var(--primary-color);
            }

        .cart-item-details {
            flex: 1;
        }

        .cart-item-name {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 5px;
            font-size: 0.95rem;
        }

        .cart-item-price {
            font-size: 0.85rem;
            color: #666;
        }

        .cart-item-quantity {
            background: rgba(140, 208, 87, 0.1);
            color: var(--secondary-color);
            font-weight: 600;
            font-size: 0.8rem;
            padding: 3px 10px;
            border-radius: 12px;
            margin-left: 8px;
        }

        .cart-item-total {
            font-weight: 700;
            font-size: 0.95rem;
            color: var(--text-dark);
        }

        .order-totals {
            margin-top: 20px;
            padding-top: 15px;
            border-top: 2px dashed var(--border-color);
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 0.9rem;
            color: #666;
        }

        .grand-total {
            margin-top: 12px;
            padding-top: 12px;
            border-top: 2px solid var(--border-color);
            display: flex;
            justify-content: space-between;
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--text-dark);
        }

        .form-section {
            margin-bottom: 35px;
            position: relative;
        }

            .form-section label {
                display: block;
                margin-bottom: 12px;
                color: var(--text-dark);
                font-weight: 600;
                font-size: 1.05rem;
                position: relative;
                padding-left: 30px;
            }

                .form-section label:before {
                    content: '';
                    font-family: 'Font Awesome 5 Free';
                    position: absolute;
                    left: 0;
                    top: 50%;
                    transform: translateY(-50%);
                    width: 24px;
                    height: 24px;
                    background: var(--primary-color);
                    color: white;
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 12px;
                    font-weight: 900;
                }

        #MainContent_txtAddress-label:before {
            content: '\f3c5';
        }

        #MainContent_ddlPayment-label:before {
            content: '\f09d';
        }

        #MainContent_txtAddress {
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            padding: 16px 20px;
            font-size: 15px;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            width: 100%;
            min-height: 120px;
            background: rgba(245, 245, 245, 0.4);
            box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.05);
            line-height: 1.6;
        }

            #MainContent_txtAddress:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 4px rgba(140, 208, 87, 0.2);
                outline: none;
                background: white;
            }

        #MainContent_ddlPayment {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 15px;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%238cd057' stroke-width='3' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 18px center;
            background-size: 18px;
            transition: all 0.3s ease;
            background-color: rgba(245, 245, 245, 0.4);
            cursor: pointer;
        }

            #MainContent_ddlPayment:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 4px rgba(140, 208, 87, 0.2);
                outline: none;
                background-color: white;
            }

        .payment-panel {
            margin-top: 30px;
            padding: 25px;
            border-radius: 12px;
            background: linear-gradient(135deg, rgba(248, 249, 250, 0.8) 0%, rgba(240, 244, 248, 0.9) 100%);
            border-left: 5px solid var(--accent-color);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.03);
            position: relative;
            overflow: hidden;
        }

            .payment-panel:before {
                content: '';
                position: absolute;
                top: 0;
                right: 0;
                width: 60px;
                height: 60px;
                background: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='%23e3f2fd'%3e%3cpath d='M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4zm0 10.99h7c-.53 4.12-3.28 7.79-7 8.94V12H5V6.3l7-3.11V11.99z'/%3e%3c/svg%3e") no-repeat center center;
                opacity: 0.3;
            }

        .btn-success {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            border: none;
            padding: 18px 30px;
            font-size: 17px;
            font-weight: 600;
            border-radius: 12px;
            width: 100%;
            transition: all 0.4s cubic-bezier(0.25, 0.8, 0.25, 1);
            color: white;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            position: relative;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(2, 138, 15, 0.3);
        }

            .btn-success:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 25px rgba(2, 138, 15, 0.4);
            }

            .btn-success:active {
                transform: translateY(1px);
            }

            .btn-success:before {
                content: '\f058';
                font-family: 'Font Awesome 5 Free';
                margin-right: 12px;
                font-weight: 900;
                font-size: 18px;
            }

            .btn-success:after {
                content: '';
                position: absolute;
                top: -50%;
                left: -60%;
                width: 200%;
                height: 200%;
                background: rgba(255, 255, 255, 0.2);
                transform: rotate(30deg);
                transition: all 0.3s ease;
            }

            .btn-success:hover:after {
                left: 100%;
            }

        #MainContent_btnSimulatePayment {
            background: linear-gradient(135deg, var(--accent-color), #2c7be5);
            color: white;
            border: none;
            padding: 14px 24px;
            border-radius: 8px;
            font-weight: 600;
            margin-top: 15px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
            position: relative;
            overflow: hidden;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

            #MainContent_btnSimulatePayment:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 18px rgba(52, 152, 219, 0.4);
            }

            #MainContent_btnSimulatePayment:before {
                content: '\f09d';
                font-family: 'Font Awesome 5 Free';
                margin-right: 10px;
                font-weight: 900;
            }

        #MainContent_lblMessage {
            display: block;
            margin-top: 25px;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            font-weight: 600;
            background: rgba(140, 208, 87, 0.1);
            border: 1px dashed var(--primary-color);
            color: var(--secondary-color);
            animation: fadeIn 0.6s ease;
        }

        #MainContent_ValidationSummary1 {
            margin-bottom: 30px;
            padding: 20px;
            border-radius: 10px;
            background: #fff0f0;
            border-left: 5px solid #e74c3c;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.03);
            animation: shake 0.5s ease;
        }

        .alert-success {
            background-color: rgba(46, 204, 113, 0.1);
            border-left: 5px solid var(--success-color);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-weight: 500;
            color: #27ae60;
            display: flex;
            align-items: center;
        }

            .alert-success:before {
                content: '\f058';
                font-family: 'Font Awesome 5 Free';
                font-weight: 900;
                margin-right: 10px;
                font-size: 1.2rem;
            }

        .alert-error {
            background-color: rgba(231, 76, 60, 0.1);
            border-left: 5px solid var(--danger-color);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-weight: 500;
            color: #c0392b;
            display: flex;
            align-items: center;
        }

            .alert-error:before {
                content: '\f06a';
                font-family: 'Font Awesome 5 Free';
                font-weight: 900;
                margin-right: 10px;
                font-size: 1.2rem;
            }

        .empty-cart {
            text-align: center;
            padding: 20px;
            color: #999;
        }

            .empty-cart i {
                font-size: 3rem;
                margin-bottom: 15px;
                opacity: 0.3;
            }

        .delivery-note {
            margin-top: 25px;
            padding: 15px;
            border-radius: 10px;
            background: rgba(52, 152, 219, 0.1);
            border: 1px dashed var(--accent-color);
            font-size: 0.9rem;
            color: #2980b9;
            display: flex;
            align-items: center;
        }

            .delivery-note:before {
                content: '\f0d1';
                font-family: 'Font Awesome 5 Free';
                font-weight: 900;
                margin-right: 10px;
                font-size: 1.2rem;
                color: var(--accent-color);
            }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(10px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes shake {
            0%, 100% {
                transform: translateX(0);
            }

            20%, 60% {
                transform: translateX(-5px);
            }

            40%, 80% {
                transform: translateX(5px);
            }
        }

        /* Premium details */
        .premium-badge {
            position: absolute;
            top: 30px;
            right: 30px;
            background: linear-gradient(135deg, var(--gold-accent), #FFC000);
            color: #8B6508;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 3px 10px rgba(255, 215, 0, 0.3);
            display: flex;
            align-items: center;
        }

            .premium-badge:before {
                content: '\f521';
                font-family: 'Font Awesome 5 Free';
                margin-right: 6px;
                font-weight: 900;
                font-size: 14px;
            }

        /* Responsive adjustments */
        @media (max-width: 900px) {
            .checkout-container {
                margin: 20px 15px;
                padding: 30px;
                flex-direction: column;
            }

            .checkout-title {
                font-size: 1.8rem;
            }

            .premium-badge {
                top: 15px;
                right: 15px;
            }
        }

        @media (max-width: 480px) {
            .checkout-container {
                padding: 25px 20px;
                border-radius: 15px;
            }

            .checkout-title {
                font-size: 1.5rem;
                margin-bottom: 30px;
            }

            .form-section label {
                font-size: 1rem;
            }

            .btn-success, #MainContent_btnSimulatePayment {
                padding: 15px;
            }
        }
    </style>

    <!-- Add Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <div class="checkout-container">
        <h2 class="checkout-title">Complete Your Purchase</h2>
        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />

        <div class="checkout-form">
            <div class="form-section">
                <label id="MainContent_txtAddress-label">Shipping Address</label>
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="4" placeholder="Enter your complete shipping address with postal code"></asp:TextBox>
            </div>

            <div class="form-section">
                <label id="MainContent_ddlPayment-label">Payment Method</label>
                <asp:DropDownList ID="ddlPayment" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlPayment_SelectedIndexChanged">
                    <asp:ListItem Text="-- Select Payment Method --" Value="" />
                    <asp:ListItem Text="Cash On Delivery" Value="COD" />
                    <asp:ListItem Text="Online Payment" Value="Online" />
                </asp:DropDownList>
            </div>

            <asp:Panel ID="pnlOnlinePayment" runat="server" Visible="false" CssClass="payment-panel">
                <div style="display: flex; align-items: center; margin-bottom: 10px;">
                    <i class="fas fa-shield-alt" style="color: var(--accent-color); font-size: 24px; margin-right: 12px;"></i>
                    <div>
                        <asp:Label ID="lblPlatform" runat="server" Text="Secure Payment Gateway" Font-Bold="true" Style="font-size: 1.1rem;"></asp:Label>
                        <div style="font-size: 0.85rem; color: #666; margin-top: 3px;">256-bit SSL encryption</div>
                    </div>
                </div>
                <asp:Button ID="btnSimulatePayment" runat="server" Text="Proceed to Payment" OnClick="btnSimulatePayment_Click" />
            </asp:Panel>

            <div style="margin-top: 40px;">
                <asp:Button ID="btnPlaceOrder" runat="server" Text="Confirm Order" OnClick="btnPlaceOrder_Click" CssClass="btn btn-success" />
            </div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />

            <div class="delivery-note">
                Estimated delivery: 3-5 business days from order confirmation.
            </div>
        </div>

        <div class="order-summary">
            <h3 class="summary-title">Order Summary</h3>

            <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false" CssClass="empty-cart">
                <i class="fas fa-shopping-cart"></i>
                <p>Your cart is empty</p>
            </asp:Panel>

            <asp:Repeater ID="rptCartItems" runat="server">
                <ItemTemplate>
                    <div class="cart-item">
                        <div class="cart-item-image">
                            <i class="fas fa-box"></i>
                        </div>
                        <div class="cart-item-details">
                            <div class="cart-item-name">
                                <%# Eval("ProductName") %>
                                <span class="cart-item-quantity">x<%# Eval("Quantity") %></span>
                            </div>
                            <div class="cart-item-price">
                                ₹<%# String.Format("{0:N2}", Eval("Price")) %> each
                            </div>
                        </div>
                        <div class="cart-item-total">
                            ₹<%# String.Format("{0:N2}", Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity"))) %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <div class="order-totals">
                <div class="total-row">
                    <span>Subtotal</span>
                    <span>₹<asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
                </div>
                <div class="total-row">
                    <span>Shipping</span>
                    <span>₹<asp:Label ID="lblShipping" runat="server"></asp:Label></span>
                </div>
                <div class="total-row">
                    <span>Tax</span>
                    <span>₹<asp:Label ID="lblTax" runat="server"></asp:Label></span>
                </div>
                <div class="grand-total">
                    <span>Total</span>
                    <span>₹<asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
