using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.User
{
    public partial class MyOrder : Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Id"] == null)
                {
                    Response.Redirect("~/Account/Login.aspx");
                    return;
                }
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            string userId = Session["Id"].ToString();
            string query = "SELECT OrderID, OrderDate, TotalAmount, DeliveryStatus, PaymentMethod FROM Orders WHERE UserID = @UserID";

            if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
            {
                query += " AND DeliveryStatus = @Status";
            }

            query += " ORDER BY OrderDate DESC";

            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);

                if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                {
                    cmd.Parameters.AddWithValue("@Status", ddlStatusFilter.SelectedValue);
                }

                try
                {
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvOrders.DataSource = dt;
                    gvOrders.DataBind();
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        $"alert('Error loading orders: {ex.Message}');", true);
                }
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadOrders();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelOrder")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                CancelOrder(orderId);
            }
            else if (e.CommandName == "ViewDetails")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                LoadOrderDetails(orderId);
                orderDetailsSection.Visible = true;
                
            }
        }

        private void CancelOrder(int orderId)
        {
            string checkQuery = "SELECT DeliveryStatus FROM Orders WHERE OrderID = @OrderID";

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();

                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@OrderID", orderId);
                        string status = (string)checkCmd.ExecuteScalar();

                        if (status == "Delivered")
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                                "alert('Cannot cancel an already delivered order.');", true);
                            return;
                        }
                    }

                    using (SqlCommand cmd = new SqlCommand(
                        "UPDATE Orders SET DeliveryStatus = 'Cancelled' WHERE OrderID = @OrderID", conn))
                    {
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                                "alert('Order has been cancelled successfully.');", true);
                            LoadOrders();
                        }
                    }
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        $"alert('Error cancelling order: {ex.Message}');", true);
                }
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            litOrderID.Text = orderId.ToString();

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                try
                {
                    conn.Open();


                    string orderQuery = "SELECT DeliveryStatus FROM Orders WHERE OrderID = @OrderID";
                    SqlCommand orderCmd = new SqlCommand(orderQuery, conn);
                    orderCmd.Parameters.AddWithValue("@OrderID", orderId);

                    object status = orderCmd.ExecuteScalar();
                    if (status == null)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                            "alert('Order not found.');", true);
                        return;
                    }

                   
                    string query = @"SELECT p.ProductName, od.Quantity, od.Price, (od.Quantity * od.Price) as TotalPrice
                            FROM OrderDetails od
                            JOIN Products p ON od.ProductID = p.ProductID
                            WHERE od.OrderID = @OrderID";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                   
                    if (dt.Rows.Count == 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                            $"alert('No details found for Order #{orderId}. Order status is {status}.');", true);
                    }

                    gvOrderDetails.DataSource = dt;
                    gvOrderDetails.DataBind();
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        $"alert('Error loading order details: {ex.Message}');", true);
                }
            }
        }

        protected void btnBackToOrders_Click(object sender, EventArgs e)
        {
            orderDetailsSection.Visible = false;
            gvOrders.Visible = true;
        }
    }
}