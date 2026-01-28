<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="KiranaHub.Pages.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Include Font Awesome for the icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
    <style>
        /* Updated search box styles */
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

        /* Keep all other existing styles exactly the same */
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminTitle" runat="server">
    User Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="container-fluid">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Manage Users</h5>
            </div>

            <div class="card-body">
                <!-- Updated Search Box -->
                <div class="row mb-4">
                    <div class="col-md-8 col-12">
                        <div class="search-container">
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input"
                                placeholder="Search users..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                            <button class="search-btn" type="button" id="btnSearch" onclick="searchUsers()">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- Rest of the code remains exactly the same -->
                <div class="table-responsive">
                    <asp:GridView ID="gvUsers" runat="server" CssClass="table table-bordered table-hover"
                        AutoGenerateColumns="False" DataKeyNames="ID"
                        OnRowEditing="gvUsers_RowEditing"
                        OnRowDeleting="gvUsers_RowDeleting"
                        OnRowUpdating="gvUsers_RowUpdating"
                        OnRowCancelingEdit="gvUsers_RowCancelingEdit">
                        <Columns>
                            <asp:BoundField DataField="ID" HeaderText="ID" ReadOnly="True" />

                            <asp:TemplateField HeaderText="Full Name">
                                <ItemTemplate>
                                    <asp:Label ID="lblFullName" runat="server" Text='<%# Eval("FullName") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtFullName" runat="server" Text='<%# Bind("FullName") %>' CssClass="form-control"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Email">
                                <ItemTemplate>
                                    <asp:Label ID="lblEmail" runat="server" Text='<%# Eval("Email") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtEmail" runat="server" Text='<%# Bind("Email") %>' CssClass="form-control"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Phone">
                                <ItemTemplate>
                                    <asp:Label ID="lblPhone" runat="server" Text='<%# Eval("PhoneNo") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:TextBox ID="txtPhone" runat="server" Text='<%# Bind("PhoneNo") %>' CssClass="form-control"></asp:TextBox>
                                </EditItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-warning btn-sm">
                    <i class="fas fa-pencil-alt btn-icon"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-danger btn-sm"
                                        OnClientClick="return confirm('Are you sure you want to delete this user?');">
                    <i class="fas fa-trash-alt btn-icon"></i>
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
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="AdminScripts" runat="server">
    <script type="text/javascript">
        function searchUsers() {
            var searchTextBox = document.getElementById('<%= txtSearch.ClientID %>');
            searchTextBox.dispatchEvent(new Event('change'));
        }
    </script>
</asp:Content>
