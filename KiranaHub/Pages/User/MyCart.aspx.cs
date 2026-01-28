using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.User
{
    public partial class MyCart : System.Web.UI.Page
    {
        private string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCartItems();
            }
        }

        private void LoadCartItems()
        {
            string userId = Session["Id"]?.ToString();

            if (string.IsNullOrEmpty(userId))
            {
                lblEmpty.Text = "You must be logged in to view your cart.";
                lblEmpty.Visible = true;
                summaryDiv.Visible = false;
                return;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"SELECT c.CartID, c.ProductID, p.ProductName, p.Price, c.Quantity,
                        (p.Price * c.Quantity) AS ItemTotal
                 FROM Cart c
                 INNER JOIN Products p ON c.ProductID = p.ProductID
                 WHERE c.UserID = @UserID";




                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    conn.Open();

                    SqlDataReader reader = cmd.ExecuteReader();
                    DataTable dt = new DataTable();
                    dt.Load(reader);

                    if (dt.Rows.Count > 0)
                    {
                        cartRepeater.DataSource = dt;
                        cartRepeater.DataBind();

                        decimal total = 0;
                        foreach (DataRow row in dt.Rows)
                        {
                            total += Convert.ToDecimal(row["ItemTotal"]);
                        }

                        lblTotal.Text = $"Total: Rs. {total:N2}";
                        summaryDiv.Visible = true;
                        lblEmpty.Visible = false;
                    }
                    else
                    {
                        lblEmpty.Visible = true;
                        summaryDiv.Visible = false;
                    }
                }
            }
        }

        protected void cartRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                string cartId = e.CommandArgument.ToString();

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string deleteQuery = "DELETE FROM Cart WHERE CartID = @CartID";
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@CartID", cartId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadCartItems(); 
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            Response.Redirect("/Pages/User/Checkout.aspx");
        }
    }
}