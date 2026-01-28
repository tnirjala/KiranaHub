using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;
using System.Diagnostics;

namespace KiranaHub.Pages
{
    public partial class Index : System.Web.UI.Page
    {
        private string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
                LoadFeaturedProducts();
            }
            UpdateAuthUI();
        }

        private void UpdateAuthUI()
        {
            bool isAuthenticated = (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"]) ||
                                 Context.User.Identity.IsAuthenticated;

            foreach (RepeaterItem item in rptFeaturedProducts.Items)
            {
                if (item.ItemType == ListItemType.Item || item.ItemType == ListItemType.AlternatingItem)
                {
                    Button btnAddToCart = (Button)item.FindControl("btnAddToCart");
                    Button btnShopNow = (Button)item.FindControl("btnShopNow");

                    if (isAuthenticated)
                    {
                        // Authenticated state
                        btnAddToCart.Enabled = true;
                        btnAddToCart.CssClass = "btn btn-add-cart";
                        btnShopNow.Enabled = true;
                        btnShopNow.CssClass = "btn btn-shop-now";
                    }
                    else
                    {
                        // Unauthenticated state
                        btnAddToCart.Enabled = true;
                        btnAddToCart.CssClass = "btn btn-add-cart disabled";
                        btnAddToCart.PostBackUrl = "/Pages/User/Login.aspx";
                        btnShopNow.Enabled = true;
                        btnShopNow.CssClass = "btn btn-shop-now";
                        btnShopNow.PostBackUrl = "/Pages/User/Login.aspx";
                    }
                }
            }

        }

        private void BindCategories()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT c.CategoryID, c.CategoryName, c.ImagePath,
                           COUNT(p.ProductID) AS ProductCount
                    FROM Categories c
                    LEFT JOIN Products p ON c.CategoryID = p.CategoryID
                    GROUP BY c.CategoryID, c.CategoryName, c.ImagePath
                    ORDER BY c.CategoryName";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    foreach (DataRow row in dt.Rows)
                    {
                        if (row["ImagePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ImagePath"].ToString()))
                        {
                            string imagePath = row["ImagePath"].ToString();
                            if (!imagePath.StartsWith("~/"))
                            {
                                row["ImagePath"] = "~/" + imagePath;
                            }
                        }
                    }

                    rptrCategories.DataSource = dt;
                    rptrCategories.DataBind();
                }
            }
        }

        private void LoadFeaturedProducts()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"SELECT TOP 8 p.ProductID, p.ProductName, p.Price, p.StockQuantity, 
                           p.ImagePath, c.CategoryName
                           FROM Products p 
                           INNER JOIN Categories c ON p.CategoryID = c.CategoryID
                           WHERE p.IsActive = 1
                           ORDER BY p.StockQuantity DESC";

                    using (SqlDataAdapter da = new SqlDataAdapter(query, conn))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        foreach (DataRow row in dt.Rows)
                        {
                            if (row["ImagePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ImagePath"].ToString()))
                            {
                                string imagePath = row["ImagePath"].ToString();
                                if (!imagePath.StartsWith("~/"))
                                {
                                    row["ImagePath"] = "~/" + imagePath;
                                }
                            }
                        }

                        rptFeaturedProducts.DataSource = dt;
                        rptFeaturedProducts.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading products: " + ex.Message);
            }
        }

        protected void AddToCart_Click(object sender, EventArgs e)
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



        protected void ShopNow_Click(object sender, EventArgs e)
        {
            bool isAuthenticated = (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"]) ||
                                 Context.User.Identity.IsAuthenticated;

            if (!isAuthenticated)
            {
                // Get the product ID and quantity from the button's CommandArgument
                Button btn = (Button)sender;
                string[] args = btn.CommandArgument.Split('|');
                string productId = args[0];
                string quantity = args.Length > 1 ? args[1] : "1"; // Default to 1 if quantity not provided

                // Show message and redirect to login with return URL including product details
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                    "alert('Please login to shop'); window.location='/Pages/User/Login.aspx?returnUrl=" +
                    Server.UrlEncode($"/Pages/User/Checkout.aspx?productId={productId}&quantity={quantity}") + "';", true);
                return;
            }

            // Get product details from the button's CommandArgument
            Button orderButton = (Button)sender;
            string[] arguments = orderButton.CommandArgument.Split('|');
            string productID = arguments[0];
            string qty = arguments.Length > 1 ? arguments[1] : "1"; // Default to 1 if quantity not provided

            // Redirect to checkout page with product details
            Response.Redirect($"/Pages/User/Checkout.aspx?productId={productID}&quantity={qty}");
        }



        protected void ShowMore_Click(object sender, EventArgs e)
        {
            // Implement your show more functionality here
            // For example, redirect to products page or load more products
            Response.Redirect("/Pages/User/Products.aspx");
        }

        private void ShowAlert(string message, string type = "error")
        {
            string script = $@"<script>showAlert('{message}', '{type}');</script>";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", script);
        }

        // Helper method for stock status class in the repeater
        public string GetStockStatusClass(int stockQuantity)
        {
            if (stockQuantity <= 0)
                return "out-of-stock";
            else if (stockQuantity <= 10)
                return "low-stock";
            else
                return "in-stock";
        }
    }
}