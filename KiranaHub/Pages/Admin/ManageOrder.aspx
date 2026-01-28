<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageOrder.aspx.cs" Inherits="KiranaHub.Pages.Admin.ManageOrder" %>



<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Include Font Awesome for the icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
    <style>
        /* Search box styles */
        .search-container {
            display: inline-flex;
            width: 100%;
            max-width: 400px;
        }

        .search-input {
            padding: 8px 15px;
            border: 2px solid #8cd057;
            border-radius: 4px 0 0 4px;
            flex-grow: 1;
            outline: none;
        }

        .search-btn {
            background-color: #8cd057;
            color: black;
            border: 2px solid #8cd057;
            border-left: none;
            border-radius: 0 4px 4px 0;
            padding: 8px 15px;
            cursor: pointer;
            transition: all 0.3s;
        }

            .search-btn:hover,
            .search-btn:active {
                background-color: #028A0F;
                color: white;
                border-color: #028A0F;
            }

        /* Table styles */
        .table th, .table td {
            vertical-align: middle;
        }

        .btn-icon {
            font-size: 1.2rem;
        }

        .btn-warning, .btn-danger, .btn-success, .btn-secondary {
            border-radius: 5px;
        }

        .btn-sm {
            padding: 5px 10px;
        }

        .table th {
            background-color: #f8f9fa;
            color: #343a40;
        }

        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }

        .table-bordered {
            border: 1px solid #dee2e6;
        }

        .table-responsive {
            overflow-x: auto;
        }

        /* Status badge styles */
        .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.85rem;
            font-weight: 500;
            text-align: center;
            min-width: 100px;
            display: inline-block;
        }

        .status-pending {
            background-color: #ffc107;
            color: #212529;
        }

        .status-cancel {
            background-color: #dc3545;
            color: white;
        }

        .status-delivery {
            background-color: #17a2b8;
            color: white;
        }

        .status-delivered {
            background-color: #28a745;
            color: white;
        }
        /* Dropdown styling */
        .form-control {
            transition: all 0.3s ease;
            border: 2px solid #8cd057;
            border-radius: 4px;
            padding: 8px 12px;
            background-color: #fff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%238cd057' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 10px center;
            background-size: 16px;
            padding-right: 30px;
            cursor: pointer;
        }

            .form-control:focus {
                border-color: #028A0F;
                box-shadow: 0 0 0 3px rgba(140, 208, 87, 0.25);
            }

            .form-control:hover {
                border-color: #028A0F;
            }

            /* Style for dropdown items */
            .form-control option {
                padding: 10px;
                font-weight: 500;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminTitle" runat="server">
    Order Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="AdminContent" runat="server">
   
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <div class="container-fluid">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Manage Orders</h5>
            </div>

            <div class="card-body">
                <!-- Search Box -->
                <div class="row mb-4">
                    <div class="col-md-8 col-12">
                        <div class="search-container">
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input"
                                placeholder="Search orders by ID or customer..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                            <button class="search-btn" type="button" id="btnSearch" onclick="searchOrders()">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                    <div class="col-md-4 col-12 text-md-right mt-3 mt-md-0">
                        <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="form-control d-inline-block w-auto" AutoPostBack="true" OnSelectedIndexChanged="ddlFilterStatus_SelectedIndexChanged">
                            <asp:ListItem Text="All Orders" Value="All" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Cancel" Value="Cancel"></asp:ListItem>
                            <asp:ListItem Text="Delivery" Value="Delivery"></asp:ListItem>
                            <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

              
                <div class="table-responsive">
                    <asp:GridView ID="gvOrders" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False" DataKeyNames="OrderID"
                        OnRowEditing="gvOrders_RowEditing"
                        OnRowUpdating="gvOrders_RowUpdating"
                        OnRowCancelingEdit="gvOrders_RowCancelingEdit"
                        OnRowDataBound="gvOrders_RowDataBound">
                        <Columns>
                            <asp:BoundField DataField="OrderID" HeaderText="Order ID" ReadOnly="True" />
                            <asp:BoundField DataField="UserID" HeaderText="User ID" ReadOnly="True" />
                            <asp:BoundField DataField="FullName" HeaderText="Customer" ReadOnly="True" />
                            <asp:BoundField DataField="OrderDate" HeaderText="Order Date" ReadOnly="True" DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="TotalAmount" HeaderText="Amount" ReadOnly="True" DataFormatString="₹{0:N2}" />

                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class='status-badge <%# GetStatusCssClass(Eval("DeliveryStatus").ToString()) %>'>
                                        <%# Eval("DeliveryStatus") %>
                                    </span>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                                        <asp:ListItem Text="Cancel" Value="Cancel"></asp:ListItem>
                                        <asp:ListItem Text="Delivery" Value="Delivery"></asp:ListItem>
                                        <asp:ListItem Text="Delivered" Value="Delivered"></asp:ListItem>
                                    </asp:DropDownList>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-warning btn-sm">
                                        <i class="fas fa-edit btn-icon"></i>
                                    </asp:LinkButton>

                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn btn-success btn-sm">
                                        <i class="fas fa-check btn-icon"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn btn-secondary btn-sm">
                                        <i class="fas fa-times btn-icon"></i>
                                    </asp:LinkButton>
                                </EditItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

  
    <div class="modal fade" id="orderDetailsModal" tabindex="-1" role="dialog" aria-labelledby="orderDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="orderDetailsModalLabel">Order Details</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <strong>Order ID:</strong>
                                    <asp:Label ID="lblOrderID" runat="server"></asp:Label>
                                </div>
                                <div class="col-md-6">
                                    <strong>Order Date:</strong>
                                    <asp:Label ID="lblOrderDate" runat="server"></asp:Label>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <strong>Customer:</strong>
                                    <asp:Label ID="lblCustomer" runat="server"></asp:Label>
                                </div>
                                <div class="col-md-6">
                                    <strong>Status:</strong>
                                    <asp:Label ID="lblStatus" runat="server"></asp:Label>
                                </div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <strong>Shipping Address:</strong>
                                    <asp:Label ID="lblAddress" runat="server"></asp:Label>
                                </div>
                                <div class="col-md-6">
                                    <strong>Payment Method:</strong>
                                    <asp:Label ID="lblPayment" runat="server"></asp:Label>
                                </div>
                            </div>
                            <hr />
                            <h6>Order Items</h6>
                            <asp:GridView ID="gvOrderDetails" runat="server" CssClass="table table-bordered table-hover"
                                AutoGenerateColumns="False">
                                <Columns>
                                    <asp:BoundField DataField="ProductID" HeaderText="Product ID" />
                                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                                    <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                                    <asp:BoundField DataField="Price" HeaderText="Unit Price" DataFormatString="{0:C2}" />
                                    <asp:BoundField DataField="SubTotal" HeaderText="Subtotal" DataFormatString="{0:C2}" />
                                </Columns>
                            </asp:GridView>
                            <div class="text-right">
                                <h5>Total Amount:
                                    <asp:Label ID="lblTotalAmount" runat="server"></asp:Label></h5>
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="AdminScripts" runat="server">
    <script type="text/javascript">
        function searchOrders() {
            var searchTextBox = document.getElementById('<%= txtSearch.ClientID %>');
            searchTextBox.dispatchEvent(new Event('change'));
        }

        function showOrderDetails() {
            $('#orderDetailsModal').modal('show');
        }
    </script>
</asp:Content>
