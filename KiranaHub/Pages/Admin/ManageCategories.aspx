<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageCategories.aspx.cs" Inherits="KiranaHub.Pages.Admin.ManageCategories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminTitle" runat="server">
    Category Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        
        .category-add-btn {
            background-color: #4CAF50;
            color: white;
            border: none;
            transition: all 0.3s ease;
        }

            .category-add-btn:hover {
                background-color: #45a049; 
                transform: scale(1.05);
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }

        .category-add-card {
            border: 2px solid #4CAF50;
            border-radius: 8px;
        }

            .category-add-card .card-header {
                background-color: #4CAF50;
                color: white;
            }

        
        @media (max-width: 768px) {
            .category-management-row {
                flex-direction: column-reverse;
            }
        }

       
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

        .category-table {
            width: 100%;
        }

            .category-table th {
                background-color: #f8f9fa;
                color: #343a40;
            }

            .category-table tbody tr:hover {
                background-color: #f1f1f1;
                transition: background-color 0.3s ease;
            }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="container-fluid">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Manage Categories</h5>
            </div>

            <div class="card-body">
                <div class="row category-management-row">
                    <div class="col-md-8">
                        <div class="search-container mb-3">
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control search-input"
                                placeholder="Search categories..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                            <button class="btn btn-primary search-btn" type="button" onclick="searchCategories()">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>

                        <asp:GridView ID="gvCategories" runat="server" CssClass="table table-bordered category-table"
                            AutoGenerateColumns="False" DataKeyNames="CategoryID"
                            OnRowEditing="gvCategories_RowEditing"
                            OnRowUpdating="gvCategories_RowUpdating"
                            OnRowDeleting="gvCategories_RowDeleting"
                            OnRowCancelingEdit="gvCategories_RowCancelingEdit">
                            <Columns>
                                <asp:BoundField DataField="CategoryID" HeaderText="ID" ReadOnly="True" />
                                <asp:TemplateField HeaderText="Category Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCategoryName" runat="server" Text='<%# Eval("CategoryName") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditCategoryName" runat="server" Text='<%# Bind("CategoryName") %>' CssClass="form-control"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Description">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDescription" runat="server" Text='<%# Eval("CategoryDescription") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditDescription" runat="server" Text='<%# Bind("CategoryDescription") %>' CssClass="form-control"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <asp:Image ID="imgCategory" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="img-thumbnail" Width="50" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <div class="mb-2">
                                            <asp:Image ID="imgCurrentCategory" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="img-thumbnail" Width="50" />
                                        </div>
                                        <asp:FileUpload ID="fuEditImage" runat="server" CssClass="form-control" />
                                        <asp:HiddenField ID="hfCurrentImagePath" runat="server" Value='<%# Eval("ImagePath") %>' />
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-warning btn-sm">
                    <i class="fas fa-pencil-alt btn-icon"></i>
                                        </asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-danger btn-sm"
                                            OnClientClick="return confirm('Are you sure you want to delete this category?');">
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

                    <div class="col-md-4">
                        <div class="card category-add-card">
                            <div class="card-header">Add New Category</div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Category Name"></asp:Label>
                                    <asp:TextBox runat="server" ID="txtCategoryName" CssClass="form-control" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Image"></asp:Label>
                                    <asp:FileUpload runat="server" ID="fuCategoryImage" CssClass="form-control" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Description"></asp:Label>
                                    <asp:TextBox runat="server" ID="txtCategoryDescription" CssClass="form-control" TextMode="MultiLine" />
                                </div>
                                <asp:Button runat="server" Text="Add Category"
                                    CssClass="btn category-add-btn w-100"
                                    OnClick="AddCategory_Click"
                                    ID="btnAddCategory" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="AdminScripts" runat="server">
    <script type="text/javascript">
        function searchCategories() {
            var searchTextBox = document.getElementById('<%= txtSearch.ClientID %>');
            searchTextBox.dispatchEvent(new Event('change'));
        }
    </script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>

</asp:Content>

