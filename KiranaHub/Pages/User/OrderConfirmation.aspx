<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OrderConfirmation.aspx.cs" Inherits="KiranaHub.Pages.User.OrderConfirmation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Order Confirmation-KiranaHub
</asp:Content>


<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        .confirmation-container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .confirmation-header {
            text-align: center;
            margin-bottom: 30px;
            color: #4CAF50;
        }

        .order-info {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            margin-bottom: 20px;
            padding: 15px;
            background-color: #fff;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }

        .info-section {
            flex: 1;
            min-width: 250px;
            margin: 10px;
        }

        .info-title {
            font-weight: bold;
            color: #555;
            margin-bottom: 5px;
        }

        .order-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

            .order-table th {
                background-color: #f2f2f2;
                padding: 10px;
                text-align: left;
                border: 1px solid #ddd;
            }

            .order-table td {
                padding: 10px;
                border: 1px solid #ddd;
            }

        .total-row {
            font-weight: bold;
            background-color: #f2f2f2;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 20px;
        }

        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
            transition: background-color 0.3s;
        }

        .btn-primary {
            background-color: #4CAF50;
            color: white;
        }

        .btn-secondary {
            background-color: white;
            color: var(--secondary-color);
            border: 2px solid var(--secondary-color);
            border-radius: 6px;
            padding: 10px;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .btn:hover {
            opacity: 0.9;
        }

        .message {
            text-align: center;
            color: #f44336;
            margin: 20px 0;
        }
    </style>



    <div class="confirmation-container">
        <div class="confirmation-header">
            <h2><i class="fa fa-check-circle"></i>Thank You For Your Order!</h2>
            <p>A confirmation email has been sent to your email address.</p>
        </div>

        <asp:Label ID="lblMessage" runat="server" CssClass="message"></asp:Label>

        <asp:Panel ID="pnlOrderDetails" runat="server">
            <div class="order-info">
                <div class="info-section">
                    <div class="info-title">Order Information</div>
                    <p>
                        Order #:
                        <asp:Label ID="lblOrderID" runat="server"></asp:Label>
                    </p>
                    <p>
                        Date:
                        <asp:Label ID="lblOrderDate" runat="server"></asp:Label>
                    </p>
                    <p>
                        Status:
                        <asp:Label ID="lblOrderStatus" runat="server"></asp:Label>
                    </p>
                </div>
                <div class="info-section">
                    <div class="info-title">Customer Information</div>
                    <p>
                        Name:
                        <asp:Label ID="lblCustomerName" runat="server"></asp:Label>
                    </p>
                    <p>
                        Email:
                        <asp:Label ID="lblEmail" runat="server"></asp:Label>
                    </p>
                </div>
                <div class="info-section">
                    <div class="info-title">Payment & Shipping</div>
                    <p>
                        Payment Method:
                        <asp:Label ID="lblPaymentMethod" runat="server"></asp:Label>
                    </p>
                    <p>
                        Shipping Address:
                        <asp:Label ID="lblShippingAddress" runat="server"></asp:Label>
                    </p>
                </div>
            </div>

            <h3>Order Summary</h3>
            <table class="order-table">
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                </tr>
                <asp:Repeater ID="rptOrderItems" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("ProductName") %></td>
                            <td>₹<%# Eval("Price", "{0:N2}") %></td>
                            <td><%# Eval("Quantity") %></td>
                            <td>₹<%# Convert.ToDecimal(Eval("Price")) * Convert.ToInt32(Eval("Quantity")) %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
                <tr class="total-row">
                    <td colspan="3" style="text-align: right;">Total:</td>
                    <td>₹<asp:Label ID="lblTotalAmount" runat="server"></asp:Label></td>
                </tr>
            </table>

            <div class="action-buttons">
                <asp:Button ID="btnContinueShopping" runat="server" Text="Continue Shopping" CssClass="btn btn-primary" OnClick="btnContinueShopping_Click" />
                <asp:Button ID="btnViewOrders" runat="server" Text="View My Orders" CssClass="btn btn-secondary" OnClick="btnViewOrders_Click" />
            </div>
        </asp:Panel>
    </div>
</asp:Content>

