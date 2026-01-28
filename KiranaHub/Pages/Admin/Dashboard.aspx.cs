using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace KiranaHub.Pages.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
                LoadRecentOrders();
            }
        }

        private void LoadDashboardStats()
        {
            string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Total Users
                    SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users", conn);
                    lblTotalUsers.Text = cmdUsers.ExecuteScalar().ToString();

                    // Total Products (with active check if needed)
                    SqlCommand cmdProducts = new SqlCommand("SELECT COUNT(*) FROM Products", conn);
                    lblTotalProducts.Text = cmdProducts.ExecuteScalar().ToString();

                    // Total Orders
                    SqlCommand cmdOrders = new SqlCommand("SELECT COUNT(*) FROM Orders", conn);
                    lblTotalOrders.Text = cmdOrders.ExecuteScalar().ToString();
                }
            }
            catch (Exception ex)
            {
                // Handle errors consistently
                System.Diagnostics.Trace.TraceError("Dashboard error: " + ex.ToString());

                // Set default values
                lblTotalUsers.Text = "Error";
                lblTotalProducts.Text = "Error";
                lblTotalOrders.Text = "Error";
            }
        }

        private void LoadRecentOrders()
        {
            string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = @"
                        SELECT TOP 10 
                            o.OrderID, 
                            u.FullName AS CustomerName,
                            o.OrderDate, 
                            o.TotalAmount, 
                            o.DeliveryStatus AS Status
                        FROM Orders o
                        INNER JOIN Users u ON o.UserID = u.ID
                        ORDER BY o.OrderDate DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvRecentOrders.DataSource = dt;
                    gvRecentOrders.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Recent orders error: " + ex.ToString());
                gvRecentOrders.DataSource = null;
                gvRecentOrders.DataBind();
            }
        }
    }
}