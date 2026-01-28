using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;
using System.Diagnostics;

namespace KiranaHub.Pages
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategoriesDropdown();

                // Check for category in query string
                if (!string.IsNullOrEmpty(Request.QueryString["category"]))
                {
                    string categoryId = Request.QueryString["category"];
                    if (int.TryParse(categoryId, out int parsedCategoryId))
                    {
                        
                        ddlFilterCategory.SelectedValue = parsedCategoryId.ToString();
                    }
                }

                LoadProducts();
            }
            UpdateAuthUI();
        }
        private void UpdateAuthUI()
        {
            bool isAuthenticated = (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"]) ||
                                 Context.User.Identity.IsAuthenticated;

            foreach (RepeaterItem item in rptCategories.Items)
            {
                if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                {
                    Repeater rptProducts = (Repeater)item.FindControl("rptProducts");

             
                    foreach (RepeaterItem productItem in rptProducts.Items)
                    {
                        if (productItem.ItemType == ListItemType.Item || productItem.ItemType == ListItemType.AlternatingItem)
                        {
                            Button btnAddToCart = (Button)productItem.FindControl("btnAddToCart");

                            if (btnAddToCart != null)
                            {
                                if (isAuthenticated)
                                {
                                    
                                    btnAddToCart.Enabled = true;
                                    btnAddToCart.CssClass = "btn btn-add-cart";

                                }
                                else
                                {
                                    
                                    btnAddToCart.Enabled = true;
                                    btnAddToCart.CssClass = "btn btn-add-cart disabled";
                                    btnAddToCart.PostBackUrl = "/Pages/User/Login.aspx";

                                }
                            }
                        }
                    }

                    
                    Button btnShopNow = (Button)item.FindControl("btnShopNow");
                    if (btnShopNow != null)
                    {
                        if (isAuthenticated)
                        {
                            btnShopNow.Enabled = true;
                            btnShopNow.CssClass = "btn btn-shop-now";

                        }
                        else
                        {
                            btnShopNow.Enabled = true;
                            btnShopNow.CssClass = "btn btn-shop-now";
                            btnShopNow.PostBackUrl = "/Pages/User/Login.aspx";
                        }
                    }
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            try
            {
                // Debug session info
                Debug.WriteLine($"Session ID: {Session["Id"]?.ToString() ?? "null"}");
                Debug.WriteLine($"IsAuthenticated: {Session["IsAuthenticated"]?.ToString() ?? "false"}");

                // Verify authentication
                if (Session["Id"] == null)
                {
                    Debug.WriteLine("User not authenticated - redirecting to login");
                    Response.Redirect("/Pages/User/Login.aspx?returnUrl=" + Server.UrlEncode(Request.Url.PathAndQuery));
                    return;
                }

                int userId = Convert.ToInt32(Session["Id"]);
                int productId = Convert.ToInt32(((Button)sender).CommandArgument);

                Debug.WriteLine($"Attempting to add product {productId} to cart for user {userId}");

                // Verify product exists and get price
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string productQuery = "SELECT Price, StockQuantity FROM Products WHERE ProductID = @ProductID";

                    using (SqlCommand cmd = new SqlCommand(productQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (!reader.Read())
                            {
                                ShowAlert("Product not found", "error");
                                return;
                            }

                            decimal price = reader.GetDecimal(0);
                            int stock = reader.GetInt32(1);

                            if (stock <= 0)
                            {
                                ShowAlert("Product out of stock", "error");
                                return;
                            }

                            // Add to cart
                            if (AddToCartDirect(userId, productId, price))
                            {
                                Debug.WriteLine("Successfully added to cart");
                                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                                    "alert('Added to cart!');", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"Error in AddToCart_Click: {ex}");
                ShowAlert("Error adding to cart: " + ex.Message, "error");
            }
        }

        private bool AddToCartDirect(int userId, int productId, decimal price)
        {
            try
            {
                string query = @"
            IF EXISTS (SELECT 1 FROM Cart WHERE UserId = @UserId AND ProductId = @ProductId)
                UPDATE Cart SET Quantity = Quantity + 1 
                WHERE UserId = @UserId AND ProductId = @ProductId
            ELSE
                INSERT INTO Cart (UserId, ProductId, Quantity, PriceAtAddition, AddedDate)
                VALUES (@UserId, @ProductId, 1, @Price, GETDATE())";

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    Debug.WriteLine($"Connecting to: {connStr}");
                    conn.Open();

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@ProductId", productId);
                        cmd.Parameters.AddWithValue("@Price", price);

                        int rows = cmd.ExecuteNonQuery();
                        Debug.WriteLine($"Rows affected: {rows}");

                        return rows > 0;
                    }
                }
            }
            catch (SqlException sqlEx)
            {
                Debug.WriteLine($"SQL Error #{sqlEx.Number}: {sqlEx.Message}");
                return false;
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"Error: {ex}");
                return false;
            }
        }
        private void ShowAlert(string message, string type = "error")
        {
            string script = $@"<script>showAlert('{message}', '{type}');</script>";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script);
        }

       

        protected void btnShopNow_Click(object sender, EventArgs e)
        {
            bool isAuthenticated = (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"]) ||
                                  Context.User.Identity.IsAuthenticated;

            // Get the product ID and quantity from the button's CommandArgument
            Button btn = (Button)sender;
            string[] args = btn.CommandArgument.Split('|');
            string productId = args[0];
            string quantity = args.Length > 1 ? args[1] : "1"; // Default to 1 if quantity not provided

            if (!isAuthenticated)
            {
                // Redirect to login with return URL
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                    "alert('Please login to shop'); window.location='/Pages/User/Login.aspx?returnUrl=" +
                    Server.UrlEncode($"/Pages/User/Checkout.aspx?productId={productId}&quantity={quantity}") + "';", true);
                return;
            }

            // SQL stock check
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT StockQuantity FROM Products WHERE ProductID = @ProductID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);

                        object result = cmd.ExecuteScalar();

                        if (result == null)
                        {
                            ShowAlert("Product not found", "error");
                            return;
                        }

                        int stock = Convert.ToInt32(result);

                        if (stock <= 0)
                        {
                            ShowAlert("Product out of stock", "error");
                            return;
                        }
                    }
                }

               
                Response.Redirect($"/Pages/User/Checkout.aspx?productId={productId}&quantity={quantity}");
            }
            catch (Exception ex)
            {
                Debug.WriteLine($"Error checking stock in ShopNow: {ex}");
                ShowAlert("Error checking stock: " + ex.Message, "error");
            }
        }

        private void BindCategoriesDropdown()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT CategoryID, CategoryName FROM Categories WHERE IsActive = 1 ORDER BY CategoryName", conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddlFilterCategory.DataSource = reader;
                ddlFilterCategory.DataTextField = "CategoryName";
                ddlFilterCategory.DataValueField = "CategoryID";
                ddlFilterCategory.DataBind();
                reader.Close();
            }
            ddlFilterCategory.Items.Insert(0, new ListItem("All Categories", "0"));
        }

        private void LoadProducts()
        {
            int filterCategoryId;

          
            if (!string.IsNullOrEmpty(Request.QueryString["category"]) &&
                int.TryParse(Request.QueryString["category"], out int urlCategoryId))
            {
                filterCategoryId = urlCategoryId;
              
                if (ddlFilterCategory.Items.FindByValue(urlCategoryId.ToString()) != null)
                {
                    ddlFilterCategory.SelectedValue = urlCategoryId.ToString();
                }
            }
           
            else
            {
                filterCategoryId = Convert.ToInt32(ddlFilterCategory.SelectedValue);
            }

            string sortBy = ddlSortBy.SelectedValue;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT c.CategoryID, c.CategoryName 
                        FROM Categories c
                        WHERE c.IsActive = 1 " +
                                (filterCategoryId > 0 ? " AND c.CategoryID = @CategoryID" : "") +
                                " ORDER BY c.CategoryName";

                SqlCommand cmd = new SqlCommand(query, conn);
                if (filterCategoryId > 0)
                {
                    cmd.Parameters.AddWithValue("@CategoryID", filterCategoryId);
                }

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dtCategories = new DataTable();
                adapter.Fill(dtCategories);

                rptCategories.DataSource = dtCategories;
                rptCategories.DataBind();

                pnlNoCategories.Visible = dtCategories.Rows.Count == 0;
            }
        }

        protected void rptCategories_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;
                int categoryId = Convert.ToInt32(row["CategoryID"]);
                Repeater rptProducts = (Repeater)e.Item.FindControl("rptProducts");

                int filterCategoryId = Convert.ToInt32(ddlFilterCategory.SelectedValue);
                string sortBy = ddlSortBy.SelectedValue;

               
                if (filterCategoryId == 0 || filterCategoryId == categoryId)
                {
                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        string orderByClause = GetSortClauseForProducts(sortBy);

                        string query = @"SELECT ProductID, ProductName, Price, StockQuantity, ImagePath
                                        FROM Products 
                                        WHERE CategoryID = @CategoryID AND IsActive = 1
                                        ORDER BY " + orderByClause;

                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@CategoryID", categoryId);

                        SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                        DataTable dtProducts = new DataTable();
                        adapter.Fill(dtProducts);

                      
                        foreach (DataRow productRow in dtProducts.Rows)
                        {
                            if (productRow["ImagePath"] != DBNull.Value && !string.IsNullOrEmpty(productRow["ImagePath"].ToString()))
                            {
                                string imagePath = productRow["ImagePath"].ToString();
                                if (!imagePath.StartsWith("~/"))
                                {
                                    productRow["ImagePath"] = "~/" + imagePath;
                                }
                            }
                            else
                            {
                                
                                productRow["ImagePath"] = "~/Images/no-image.jpg";
                            }
                        }

                        rptProducts.DataSource = dtProducts;
                        rptProducts.DataBind();
                    }
                }
                else
                {
                    // If this category shouldn't be shown, bind an empty dataset
                    rptProducts.DataSource = new DataTable();
                    rptProducts.DataBind();
                }
            }
        }

        private string GetSortClauseForProducts(string sortBy)
        {
            switch (sortBy)
            {
                case "name_asc": return "ProductName ASC";
                case "name_desc": return "ProductName DESC";
                case "price_asc": return "Price ASC";
                case "price_desc": return "Price DESC";
                case "stock_asc": return "StockQuantity ASC";
                case "stock_desc": return "StockQuantity DESC";
                default: return "ProductName ASC";
            }
        }

        // Stock status methods
        public string GetStockStatusClass(int stockQuantity)
        {
            if (stockQuantity <= 0) return "out-of-stock";
            if (stockQuantity <= 10) return "low-stock";
            return "in-stock";
        }

        public string GetStockStatusText(int stockQuantity)
        {
            if (stockQuantity <= 0) return "Out of Stock";
            if (stockQuantity <= 10) return $"Low Stock ({stockQuantity} left)";
            return "In Stock";
        }

        protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadProducts();
        }

        protected void ddlFilterCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadProducts();
        }




    }
}