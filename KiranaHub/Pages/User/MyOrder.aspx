<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyOrder.aspx.cs" Inherits="KiranaHub.Pages.User.MyOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --primary-color: #8cd057;
            --secondary-color: #028A0F;
            --background-light: #f8f9fa;
            --text-dark: #2c3e50;
            --accent-color: #3498db;
        }

        .order-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .order-header {
            color: #1b5e20;
            margin-bottom: 40px;
            text-align: center;
            font-size: 2.6rem;
            font-weight: 700;
            position: relative;
            padding-bottom: 15px;
        }

            .order-header h2 {
                color: #1b5e20;
                margin-bottom: 40px;
                text-align: center;
                font-size: 2.6rem;
                font-weight: 700;
                position: relative;
                padding-bottom: 15px;
            }

                .order-header h2::after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 50%;
                    transform: translateX(-50%);
                    width: 100px;
                    height: 4px;
                    background: linear-gradient(90deg, transparent, var(--primary-color), transparent);
                    border-radius: 2px;
                }

        .filter-section {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            margin-bottom: 2rem;
        }

        .status-filter {
            padding: 0.8rem 1.2rem;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1rem;
            width: 200px;
        }

        .order-grid {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }

            .order-grid table {
                width: 100%;
                border-collapse: separate;
                border-spacing: 0;
            }

            .order-grid th {
                background: #8cd057;
                color: white;
                padding: 1rem;
                text-align: left;
                font-weight: 600;
            }

            .order-grid td {
                padding: 1rem;
                border-bottom: 1px solid #f0f0f0;
                color: var(--text-dark);
                vertical-align: middle;
            }

            .order-grid tr:last-child td {
                border-bottom: none;
            }

            .order-grid tr:hover {
                background-color: rgba(140, 208, 87, 0.05);
            }

        .status-badge {
            display: inline-block;
            padding: 0.4rem 0.8rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .status-pending {
            background-color: #FFF3CD;
            color: #856404;
        }

        .status-shipped {
            background-color: #CCE5FF;
            color: #004085;
        }

        .status-delivered {
            background-color: #D4EDDA;
            color: #155724;
        }

        .status-cancelled {
            background-color: #F8D7DA;
            color: #721C24;
        }

        .action-btn {
            padding: 0.5rem 1rem;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-cancel {
            background-color: #e74c3c;
            color: white;
        }

            .btn-cancel:hover:not(:disabled) {
                background-color: #c0392b;
                transform: translateY(-2px);
            }

        .btn-details {
            background-color: #8cd057;
            color: white;
        }

            .btn-details:hover {
                background-color: #028A0F;
                transform: translateY(-2px);
            }

        .empty-orders {
            text-align: center;
            padding: 3rem;
            background: white;
            border-radius: 10px;
        }

            .empty-orders i {
                font-size: 4rem;
                color: #e0e0e0;
                margin-bottom: 1rem;
            }

            .empty-orders p {
                color: #757575;
                font-size: 1.2rem;
                margin-bottom: 1.5rem;
            }

        /* Order Details Section */
        .order-details {
            margin-top: 40px;
            background-color: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06);
        }

            .order-details h3 {
                color: var(--secondary-color);
                font-size: 1.8rem;
                margin-bottom: 25px;
            }

        .details-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 25px;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.07);
        }

            .details-table th {
                background: #8cd057;
                color: white;
                padding: 16px 20px;
                text-align: left;
                font-weight: 600;
            }

            .details-table td {
                padding: 16px 20px;
                border-bottom: 1px solid rgba(0, 0, 0, 0.04);
            }

            .details-table tr:last-child td {
                border-bottom: none;
            }

        .btn-back {
            margin-top: 20px;
            background-color: #8cd057;
            color: white;
        }

            .btn-back:hover {
                background-color: #028A0F;
            }

        @media (max-width: 768px) {
            .status-filter {
                width: 100%;
            }

            .order-grid {
                overflow-x: auto;
            }
        }
    </style>

    <div class="order-container">
        <div class="order-header">
            <h2>My Orders</h2>
        </div>

        <div class="filter-section">
            <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true"
                OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged" CssClass="status-filter">
                <asp:ListItem Text="All Orders" Value="" Selected="True" />
                <asp:ListItem Text="Pending" Value="Pending" />
                <asp:ListItem Text="Shipped" Value="Shipped" />
                <asp:ListItem Text="Delivered" Value="Delivered" />
                <asp:ListItem Text="Cancelled" Value="Cancelled" />
            </asp:DropDownList>
        </div>

        <div class="order-grid">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="table" OnRowCommand="gvOrders_RowCommand"
                EmptyDataText="<div class='empty-orders'><i class='fas fa-box-open'></i><p>You haven't placed any orders yet.</p></div>">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:MM/dd/yyyy}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="₹{0:N2}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='status-badge status-<%# Eval("DeliveryStatus").ToString().ToLower() %>'>
                                <%# Eval("DeliveryStatus") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="PaymentMethod" HeaderText="Payment" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnCancel" runat="server" CommandName="CancelOrder" CommandArgument='<%# Eval("OrderID") %>'
                                Text="Cancel" CssClass="action-btn btn-cancel"
                                OnClientClick="return confirm('Are you sure you want to cancel this order?');"
                                Enabled='<%# Eval("DeliveryStatus").ToString() != "Delivered" %>' />
                            <asp:Button ID="btnDetails" runat="server" CommandName="ViewDetails" CommandArgument='<%# Eval("OrderID") %>'
                                Text="Details" CssClass="action-btn btn-details" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>


        <div id="orderDetailsSection" runat="server" visible="false" class="order-details">
            <h3>Order Details for Order #<asp:Literal ID="litOrderID" runat="server"></asp:Literal></h3>
            <asp:GridView ID="gvOrderDetails" runat="server" AutoGenerateColumns="False" CssClass="details-table">
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="₹{0:N2}" />
                    <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="₹{0:N2}" />
                </Columns>
            </asp:GridView>
            <asp:Button ID="btnBackToOrders" runat="server" Text="Back to Orders" CssClass="action-btn btn-back" OnClick="btnBackToOrders_Click" />
        </div>
    </div>


    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />
</asp:Content>
