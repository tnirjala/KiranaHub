using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers(); // Load all users initially
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            string searchQuery = txtSearch.Text.Trim();
            LoadUsers(searchQuery); // Pass search query to the method
        }

        private void LoadUsers(string searchQuery = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT ID, FullName, Email, PhoneNo FROM Users";

                if (!string.IsNullOrEmpty(searchQuery))
                {
                    query += " WHERE FullName LIKE @search OR Email LIKE @search OR PhoneNo LIKE @search";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(searchQuery))
                    {
                        cmd.Parameters.AddWithValue("@search", "%" + searchQuery + "%");
                    }

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvUsers.DataSource = dt;
                    gvUsers.DataBind();
                }
            }
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            LoadUsers();
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvUsers.Rows[e.RowIndex];
                int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
                string fullName = ((TextBox)row.FindControl("txtFullName")).Text;
                string email = ((TextBox)row.FindControl("txtEmail")).Text;
                string phone = ((TextBox)row.FindControl("txtPhone")).Text;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Users SET FullName = @FullName, Email = @Email, PhoneNo = @PhoneNo WHERE ID = @ID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PhoneNo", phone);
                        cmd.Parameters.AddWithValue("@ID", userId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                gvUsers.EditIndex = -1; // Exit edit mode
                LoadUsers(); // Reload the data
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error updating user: " + ex.Message + "');</script>");
            }
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            LoadUsers();
        }

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Values["ID"]);

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Start a transaction to ensure all operations succeed or fail together
                    SqlTransaction transaction = con.BeginTransaction();

                    try
                    {
                        // 1. Delete OrderDetails for all orders by this user
                        string deleteOrderDetailsQuery = @"
                    DELETE FROM OrderDetails 
                    WHERE OrderID IN (SELECT OrderID FROM Orders WHERE UserID = @ID)";
                        using (SqlCommand cmd = new SqlCommand(deleteOrderDetailsQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@ID", userId);
                            cmd.ExecuteNonQuery();
                        }

                        // 2. Delete Orders
                        string deleteOrdersQuery = "DELETE FROM Orders WHERE UserID = @ID";
                        using (SqlCommand cmd = new SqlCommand(deleteOrdersQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@ID", userId);
                            cmd.ExecuteNonQuery();
                        }

                        // 3. Delete Cart records
                        string deleteCartQuery = "DELETE FROM Cart WHERE UserID = @ID";
                        using (SqlCommand cmd = new SqlCommand(deleteCartQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@ID", userId);
                            cmd.ExecuteNonQuery();
                        }

                      

                        // Finally delete the user
                        string deleteUserQuery = "DELETE FROM Users WHERE ID = @ID";
                        using (SqlCommand cmd = new SqlCommand(deleteUserQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@ID", userId);
                            cmd.ExecuteNonQuery();
                        }

                      
                        transaction.Commit();

                       
                        ScriptManager.RegisterStartupScript(this, GetType(), "SuccessAlert",
                            "alert('User and all related data successfully deleted.');", true);
                    }
                    catch (Exception ex)
                    {
                        // If any operation fails, roll back all changes
                        transaction.Rollback();
                        throw new Exception("Failed to delete user: " + ex.Message);
                    }
                }

                // Refresh the grid
                LoadUsers();
            }
            catch (Exception ex)
            {
               
                ScriptManager.RegisterStartupScript(this, GetType(), "ErrorAlert",
                    $"alert('Error deleting user: {ex.Message.Replace("'", "\'")}');", true);
            }
        }
    }
}
