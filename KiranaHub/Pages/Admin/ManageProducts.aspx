<%@ Page Async="true" Title="" Language="C#" MasterPageFile="~/Pages/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageProducts.aspx.cs" Inherits="KiranaHub.Pages.Admin.ManageProducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminTitle" runat="server">
    Product Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Custom Product Add Button Styles */
        .product-add-btn {
            background-color: #4CAF50; /* Matching green */
            color: white;
            border: none;
            transition: all 0.3s ease;
        }

            .product-add-btn:hover {
                background-color: #45a049; /* Slightly darker green on hover */
                transform: scale(1.05);
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }

        .product-add-card {
            border: 2px solid #4CAF50;
            border-radius: 8px;
        }

            .product-add-card .card-header {
                background-color: #4CAF50;
                color: white;
            }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .product-management-row {
                flex-direction: column-reverse;
            }
        }

        /* Search and Table Styles */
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

        .product-table {
            width: 100%;
        }

            .product-table th {
                background-color: #f8f9fa;
                color: #343a40;
            }

            .product-table tbody tr:hover {
                background-color: #f1f1f1;
                transition: background-color 0.3s ease;
            }

        /* Image thumbnail styling */
        .product-img-thumbnail {
            width: 50px;
            height: 50px;
            object-fit: cover;
            border-radius: 4px;
        }

        /* Action buttons */
        .action-btn {
            margin: 0 2px;
            transition: all 0.2s;
        }

            .action-btn:hover {
                transform: scale(1.1);
            }

        /* Price styling */
        .price-cell {
            font-weight: bold;
            color: #28a745;
        }

        /* Stock quantity styling */
        .stock-cell {
            font-weight: bold;
        }

        .in-stock {
            color: #28a745;
        }

        .low-stock {
            color: #ffc107;
        }

        .out-of-stock {
            color: #dc3545;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <div class="container-fluid">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0">Product Management</h5>
            </div>

            <div class="card-body">
                <div class="row product-management-row">
                    <div class="col-md-8">
                        <div class="search-container mb-3">
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control search-input"
                                placeholder="Search products..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                            <button type="button" class="btn btn-primary search-btn" onclick="searchProducts()">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>

                        <!-- Categories DataSource - Explicitly defined and visible across pages -->
                        <asp:SqlDataSource ID="dsCategories" runat="server"
                            ConnectionString="<%$ ConnectionStrings:KiranaHubDB %>"
                            SelectCommand="SELECT CategoryID, CategoryName FROM Categories WHERE IsActive = 1"></asp:SqlDataSource>

                        <asp:GridView ID="gvProducts" runat="server" CssClass="table table-bordered product-table"
                            AutoGenerateColumns="False" DataKeyNames="ProductID"
                            OnRowEditing="gvProducts_RowEditing"
                            OnRowUpdating="gvProducts_RowUpdating"
                            OnRowDeleting="gvProducts_RowDeleting"
                            OnRowCancelingEdit="gvProducts_RowCancelingEdit">
                            <Columns>
                                <asp:BoundField DataField="ProductID" HeaderText="ID" ReadOnly="True" />
                                <asp:TemplateField HeaderText="Product Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblProductName" runat="server" Text='<%# Eval("ProductName") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditProductName" runat="server" Text='<%# Bind("ProductName") %>' CssClass="form-control"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Category">
                                    <ItemTemplate>
                                        <asp:Label ID="lblCategory" runat="server" Text='<%# Eval("CategoryName") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:DropDownList ID="ddlEditCategory" runat="server" CssClass="form-control"
                                            DataSourceID="dsCategories" DataTextField="CategoryName"
                                            DataValueField="CategoryID" SelectedValue='<%# Bind("CategoryID") %>'>
                                        </asp:DropDownList>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Price">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("Price", "{0:C}") %>' CssClass="price-cell"></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Bind("Price") %>' CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Stock">
                                    <ItemTemplate>
                                        <asp:Label ID="lblStock" runat="server" Text='<%# Eval("StockQuantity") %>'
                                            CssClass='<%# "stock-cell " + GetStockStatusClass(Convert.ToInt32(Eval("StockQuantity"))) %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtEditStock" runat="server" Text='<%# Bind("StockQuantity") %>' CssClass="form-control" TextMode="Number"></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Image">
                                    <ItemTemplate>
                                        <asp:Image ID="imgProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="product-img-thumbnail" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <div class="mb-2">
                                            <asp:Image ID="imgCurrentProduct" runat="server" ImageUrl='<%# Eval("ImagePath") %>' CssClass="product-img-thumbnail" Width="50" />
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
                                            OnClientClick="return confirm('Are you sure you want to delete this product?');">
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
                            <EmptyDataTemplate>
                                <div class="alert alert-info">No products found.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>

                    <div class="col-md-4">
                        <div class="card product-add-card">
                            <div class="card-header">Add New Product</div>
                            <div class="card-body">
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Product Name" CssClass="form-label"></asp:Label>
                                    <asp:TextBox runat="server" ID="txtProductName" CssClass="form-control" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Category" CssClass="form-label"></asp:Label>
                                    <asp:DropDownList runat="server" ID="ddlCategory" CssClass="form-select" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Price" CssClass="form-label"></asp:Label>
                                    <div class="input-group">
                                        <span class="input-group-text">₹</span>
                                        <asp:TextBox runat="server" ID="txtPrice" CssClass="form-control" TextMode="Number" step="0.01" />
                                    </div>

                                    <asp:RangeValidator runat="server" ControlToValidate="txtPrice" Type="Double"
                                        MinimumValue="0.01" MaximumValue="999999" ErrorMessage="Invalid price"
                                        CssClass="text-danger" Display="Dynamic" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Stock Quantity" CssClass="form-label"></asp:Label>
                                    <asp:TextBox runat="server" ID="txtStockQuantity" CssClass="form-control" TextMode="Number" />

                                    <asp:RangeValidator runat="server" ControlToValidate="txtStockQuantity" Type="Integer"
                                        MinimumValue="0" MaximumValue="999999" ErrorMessage="Invalid quantity"
                                        CssClass="text-danger" Display="Dynamic" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Description" CssClass="form-label"></asp:Label>
                                    <asp:TextBox runat="server" ID="txtDescription" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                                </div>
                                <div class="mb-3">
                                    <asp:Label runat="server" Text="Product Image" CssClass="form-label"></asp:Label>
                                    <asp:FileUpload runat="server" ID="fuProductImage" CssClass="form-control" />
                                </div>
                                <asp:Button runat="server" Text="Add Product"
                                    CssClass="btn product-add-btn w-100"
                                    OnClick="AddProduct_Click"
                                    ID="btnAddProduct" />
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
        function searchProducts() {
            var searchTextBox = document.getElementById('<%= txtSearch.ClientID %>');
            // This is a more reliable way to trigger the postback
            if (searchTextBox) {
                var event = new Event('change');
                searchTextBox.dispatchEvent(event);
                // Additional postback trigger - more reliable in some browsers
                __doPostBack('<%= txtSearch.UniqueID %>', '');
            }
        }
    </script>
</asp:Content>
