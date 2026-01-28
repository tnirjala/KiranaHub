<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="KiranaHub.Pages.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminTitle" runat="server">
    Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <style>
        .pastel-primary {
            background-color: #B7E892 !important;
            color: #004080 !important;
        }

        .card-icon {
            font-size: 2rem;
            margin-right: 10px;
            color: #028A0F;
        }

        .card-value {
            font-size: 1.8rem;
            font-weight: 1000;
        }
    </style>

    <!-- Add Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />

    <div class="row">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm mb-4">
                <div class="card-header pastel-primary">
                    <i class="fas fa-users card-icon"></i>Total Users
                </div>
                <div class="card-body text-center">
                    <h3 class="text-pastel-primary card-value">
                        <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm mb-4">
                <div class="card-header pastel-primary">
                    <i class="fas fa-box-open card-icon"></i>Total Products
                </div>
                <div class="card-body text-center">
                    <h3 class="text-pastel-primary card-value">
                        <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm mb-4">
                <div class="card-header pastel-primary">
                    <i class="fas fa-shopping-cart card-icon"></i>Total Orders
                </div>
                <div class="card-body text-center">
                    <h3 class="text-pastel-success card-value">
                        <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                    </h3>
                </div>
            </div>
        </div>
    </div>
    <div class="card border-0 shadow-sm">
        <div class="card-header pastel-primary">
            <i class="fas fa-list-alt card-icon"></i>Recent Orders
        </div>
        <div class="card-body">
            <asp:GridView ID="gvRecentOrders" runat="server"
                CssClass="table table-striped table-hover"
                AutoGenerateColumns="False"
                EmptyDataText="No recent orders"
                BorderStyle="None">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                    <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="₹{0:N2}" />
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:TemplateField>
                        <ItemTemplate>
                            <asp:HyperLink runat="server"
                                NavigateUrl='<%# "ManageOrder.aspx?OrderID=" + Eval("OrderID") %>'
                                Text="View"
                                CssClass="btn btn-sm pastel-primary text-pastel-primary" Style="border: 1px solid #004080;">
                                <i class="fas fa-eye mr-1"></i>
                            </asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
