using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.User
{
    public partial class OrderConfirmation : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Id"] == null)
                {
                    Response.Redirect("~/Pages/User/Login.aspx");
                    return;
                }

              
                if (Request.QueryString["orderId"] != null && int.TryParse(Request.QueryString["orderId"], out int orderId))
                {
                    LoadOrderDetails(orderId);
                }
                else
                {
                    lblMessage.Text = "Order information not found. Please check your orders in your account.";
                    pnlOrderDetails.Visible = false;
                }
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            int userId = Convert.ToInt32(Session["Id"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

               
                string verifyQuery = "SELECT COUNT(*) FROM Orders WHERE OrderID = @OrderID AND UserID = @UserID";
                SqlCommand verifyCmd = new SqlCommand(verifyQuery, conn);
                verifyCmd.Parameters.AddWithValue("@OrderID", orderId);
                verifyCmd.Parameters.AddWithValue("@UserID", userId);

                int count = (int)verifyCmd.ExecuteScalar();

                if (count == 0)
                {
                    lblMessage.Text = "Order not found or you don't have access to view this order.";
                    pnlOrderDetails.Visible = false;
                    return;
                }

        
                string orderQuery = @"SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.ShippingAddress, 
                                     o.PaymentMethod, o.DeliveryStatus, u.FullName, u.Email 
                                     FROM Orders o 
                                     INNER JOIN Users u ON o.UserID = u.ID 
                                     WHERE o.OrderID = @OrderID";

                SqlCommand orderCmd = new SqlCommand(orderQuery, conn);
                orderCmd.Parameters.AddWithValue("@OrderID", orderId);

                SqlDataReader orderReader = orderCmd.ExecuteReader();

                if (orderReader.Read())
                {
                    lblOrderID.Text = orderId.ToString();
                    lblOrderDate.Text = Convert.ToDateTime(orderReader["OrderDate"]).ToString("MMMM dd, yyyy HH:mm");
                    lblCustomerName.Text = orderReader["FullName"].ToString();
                    lblEmail.Text = orderReader["Email"].ToString();
                    lblShippingAddress.Text = orderReader["ShippingAddress"].ToString();
                    lblPaymentMethod.Text = orderReader["PaymentMethod"].ToString();
                    lblOrderStatus.Text = orderReader["DeliveryStatus"].ToString();
                    lblTotalAmount.Text = Convert.ToDecimal(orderReader["TotalAmount"]).ToString("N2");
                }
                orderReader.Close();

              
                string detailsQuery = @"SELECT od.ProductID, p.ProductName, od.Quantity, od.Price 
                                       FROM OrderDetails od 
                                       INNER JOIN Products p ON od.ProductID = p.ProductID 
                                       WHERE od.OrderID = @OrderID";

                SqlCommand detailsCmd = new SqlCommand(detailsQuery, conn);
                detailsCmd.Parameters.AddWithValue("@OrderID", orderId);

                SqlDataAdapter adapter = new SqlDataAdapter(detailsCmd);
                DataTable dtOrderItems = new DataTable();
                adapter.Fill(dtOrderItems);

                rptOrderItems.DataSource = dtOrderItems;
                rptOrderItems.DataBind();

                pnlOrderDetails.Visible = true;
            }
        }

        protected void btnContinueShopping_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Products.aspx");
        }

        protected void btnViewOrders_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/User/MyOrder.aspx");
        }
    }
}