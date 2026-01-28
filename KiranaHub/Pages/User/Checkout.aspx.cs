using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Net;
using System.Text;
using System.Web.UI;

namespace KiranaHub.Pages.User
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;
        private List<CartItem> orderItems = new List<CartItem>();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Id"] == null)
                {
                    Response.Redirect("~/Pages/User/Login.aspx");
                }

                LoadOrderSummary();
            }
        }

        private void LoadOrderSummary()
        {
            // Check if this is a direct order (from Order Now button)
            if (Request.QueryString["productId"] != null &&
                int.TryParse(Request.QueryString["productId"], out int productId))
            {
                // Get quantity (default to 1 if not specified or invalid)
                int quantity = 1;
                if (Request.QueryString["quantity"] != null)
                {
                    int.TryParse(Request.QueryString["quantity"], out quantity);
                }

                // Load single product for direct order
                LoadDirectOrder(productId, quantity);
            }
            else
            {
                // Load items from cart
                LoadCartItems();
            }

            CalculateTotals();
        }

        private void LoadDirectOrder(int productId, int quantity)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT ProductID, ProductName, Price FROM Products WHERE ProductID = @ProductID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    orderItems.Clear(); // Clear any existing items
                    orderItems.Add(new CartItem
                    {
                        ProductID = Convert.ToInt32(reader["ProductID"]),
                        ProductName = reader["ProductName"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        Quantity = quantity
                    });

                    rptCartItems.DataSource = orderItems;
                    rptCartItems.DataBind();
                    pnlEmptyCart.Visible = false;
                }
                else
                {
                    pnlEmptyCart.Visible = true;
                    lblMessage.Text = "Product not found.";
                }
            }
        }

        private void LoadCartItems()
        {
            int userId = Convert.ToInt32(Session["Id"]);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT c.ProductID, p.ProductName, p.Price, c.Quantity 
                                FROM Cart c 
                                INNER JOIN Products p ON c.ProductID = p.ProductID 
                                WHERE c.UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        orderItems.Add(new CartItem
                        {
                            ProductID = Convert.ToInt32(reader["ProductID"]),
                            ProductName = reader["ProductName"].ToString(),
                            Price = Convert.ToDecimal(reader["Price"]),
                            Quantity = Convert.ToInt32(reader["Quantity"])
                        });
                    }

                    rptCartItems.DataSource = orderItems;
                    rptCartItems.DataBind();
                    pnlEmptyCart.Visible = false;
                }
                else
                {
                    pnlEmptyCart.Visible = true;
                }
            }
        }

        private void CalculateTotals()
        {
            decimal subtotal = 0;
            decimal shipping = 50; // Flat rate shipping
            decimal taxRate = 0.18m; // 18% tax

            foreach (var item in orderItems)
            {
                subtotal += item.Price * item.Quantity;
            }

            decimal tax = subtotal * taxRate;
            decimal total = subtotal + shipping + tax;

            lblSubtotal.Text = subtotal.ToString("N2");
            lblShipping.Text = shipping.ToString("N2");
            lblTax.Text = tax.ToString("N2");
            lblTotal.Text = total.ToString("N2");
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["Id"]);
            string address = txtAddress.Text.Trim();
            string payment = ddlPayment.SelectedValue;
            string userEmail = GetUserEmail(userId);
            string userName = GetUserName(userId);

            if (string.IsNullOrEmpty(address) || string.IsNullOrEmpty(payment))
            {
                lblMessage.Text = "All fields are required.";
                return;
            }

         
            decimal totalAmount = decimal.Parse(lblTotal.Text);
            int orderId = 0;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                SqlTransaction trans = conn.BeginTransaction();

                try
                {
                   
                    SqlCommand insertOrderCmd = new SqlCommand(
                        "INSERT INTO Orders (UserID, TotalAmount, ShippingAddress, PaymentMethod, DeliveryStatus) OUTPUT INSERTED.OrderID VALUES (@UserID, @Total, @Address, @Payment, 'Pending')",
                        conn, trans);
                    insertOrderCmd.Parameters.AddWithValue("@UserID", userId);
                    insertOrderCmd.Parameters.AddWithValue("@Total", totalAmount);
                    insertOrderCmd.Parameters.AddWithValue("@Address", address);
                    insertOrderCmd.Parameters.AddWithValue("@Payment", payment);

                    orderId = Convert.ToInt32(insertOrderCmd.ExecuteScalar());

                    // 2. Insert OrderDetails from our orderItems list
                    foreach (var item in orderItems)
                    {
                        SqlCommand insertDetailCmd = new SqlCommand(
                            "INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Price) VALUES (@OrderID, @ProductID, @Quantity, @Price)",
                            conn, trans);
                        insertDetailCmd.Parameters.AddWithValue("@OrderID", orderId);
                        insertDetailCmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                        insertDetailCmd.Parameters.AddWithValue("@Quantity", item.Quantity);
                        insertDetailCmd.Parameters.AddWithValue("@Price", item.Price);
                        insertDetailCmd.ExecuteNonQuery();
                    }

                  
                    if (Request.QueryString["productId"] == null)
                    {
                        SqlCommand clearCartCmd = new SqlCommand("DELETE FROM Cart WHERE UserID = @UserID", conn, trans);
                        clearCartCmd.Parameters.AddWithValue("@UserID", userId);
                        clearCartCmd.ExecuteNonQuery();
                    }

                    trans.Commit();

                    // Send confirmation email
                    if (!string.IsNullOrEmpty(userEmail))
                    {
                        SendOrderConfirmationEmail(userEmail, userName, orderId, totalAmount, orderItems, payment, address);
                    }

                    // Redirect to the confirmation page with the order ID
                    Response.Redirect($"~/Pages/User/OrderConfirmation.aspx?orderId={orderId}");
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    lblMessage.Text = "Error placing order: " + ex.Message;
                }
            }
        }

        private string GetUserEmail(int userId)
        {
            string email = string.Empty;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Email FROM Users WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    email = result.ToString();
                }
            }

            return email;
        }

        private string GetUserName(int userId)
        {
            string name = string.Empty;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT FullName FROM Users WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                conn.Open();
                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    name = result.ToString();
                }
            }

            return name;
        }

        private void SendOrderConfirmationEmail(string toEmail, string customerName, int orderId, decimal totalAmount, List<CartItem> items, string paymentMethod, string shippingAddress)
        {
            try
            {

                string fromEmail = ConfigurationManager.AppSettings["EmailAddress"];
                string emailPassword = ConfigurationManager.AppSettings["EmailPassword"];
                string smtpHost = ConfigurationManager.AppSettings["SmtpHost"];
                int smtpPort = int.Parse(ConfigurationManager.AppSettings["SmtpPort"]);


                // Create the email message
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(fromEmail, "KiranaHub Store");
                mail.To.Add(toEmail);
                mail.Subject = $"KiranaHub - Order #{orderId} Confirmation";

                // Build email body
                StringBuilder body = new StringBuilder();
                body.AppendLine($"<html><body style='font-family: Arial, sans-serif;'>");
                body.AppendLine($"<h2 style='color: #4CAF50;'>Thank you for your order, {customerName}!</h2>");
                body.AppendLine($"<p>We're pleased to confirm your order #{orderId}.</p>");
                body.AppendLine($"<h3>Order Summary:</h3>");
                body.AppendLine($"<table style='width: 100%; border-collapse: collapse;'>");
                body.AppendLine($"<tr style='background-color: #f2f2f2;'><th style='padding: 8px; text-align: left; border: 1px solid #ddd;'>Product</th><th style='padding: 8px; text-align: left; border: 1px solid #ddd;'>Quantity</th><th style='padding: 8px; text-align: left; border: 1px solid #ddd;'>Price</th><th style='padding: 8px; text-align: left; border: 1px solid #ddd;'>Subtotal</th></tr>");

                foreach (var item in items)
                {
                    body.AppendLine($"<tr><td style='padding: 8px; text-align: left; border: 1px solid #ddd;'>{item.ProductName}</td><td style='padding: 8px; text-align: left; border: 1px solid #ddd;'>{item.Quantity}</td><td style='padding: 8px; text-align: left; border: 1px solid #ddd;'>₹{item.Price}</td><td style='padding: 8px; text-align: left; border: 1px solid #ddd;'>₹{item.Price * item.Quantity}</td></tr>");
                }

                body.AppendLine($"</table>");
                body.AppendLine($"<p><strong>Total Amount: ₹{totalAmount}</strong></p>");
                body.AppendLine($"<p><strong>Payment Method:</strong> {paymentMethod}</p>");
                body.AppendLine($"<p><strong>Shipping Address:</strong> {shippingAddress}</p>");
                body.AppendLine($"<p>Your payment has been successfully processed. We are preparing your order for shipment.</p>");
                body.AppendLine($"<p>If you have any questions about your order, please contact our customer support team.</p>");
                body.AppendLine($"<p>Thank you for shopping with KiranaHub!</p>");
                body.AppendLine($"</body></html>");

                mail.Body = body.ToString();
                mail.IsBodyHtml = true;

                // Set up SMTP client
                SmtpClient smtp = new SmtpClient(smtpHost, smtpPort);
                smtp.EnableSsl = true;
                smtp.UseDefaultCredentials = false;
                smtp.Credentials = new NetworkCredential(fromEmail, emailPassword);

                // Send the email
                smtp.Send(mail);
            }
            catch (Exception ex)
            {
                // Log the error but don't stop the order process
                System.Diagnostics.Debug.WriteLine("Error sending email: " + ex.Message);
                // Optionally update the UI to notify that the email couldn't be sent
                lblMessage.Text += " However, there was an issue sending the confirmation email.";
            }
        }

        protected void ddlPayment_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlPayment.SelectedValue == "Online")
            {
                pnlOnlinePayment.Visible = true;

                // Random mock platform
                string[] platforms = { "Esewa", "Fonepay", "Khalti", "ConnectIPS" };
                Random rnd = new Random();
                string selectedPlatform = platforms[rnd.Next(platforms.Length)];

                lblPlatform.Text = $"Redirecting to: {selectedPlatform}";
            }
            else
            {
                pnlOnlinePayment.Visible = false;
            }
        }

        protected void btnSimulatePayment_Click(object sender, EventArgs e)
        {
            // Simulate successful payment
            lblMessage.Text = "Online payment successful! You can now place your order.";
            btnPlaceOrder.Enabled = true;
        }
    }

    public class CartItem
    {
        public int ProductID { get; set; }
        public string ProductName { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
    }
}