using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.UI;

namespace KiranaHub.Pages.User
{
    public partial class Login : Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;
        private const string AdminEmail = "adminkiranahub@gmail.com";
        private const string AdminPassword = "@dmin#";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is already logged in
            if (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"])
            {
                Response.Redirect("~/Pages/Index.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = emailTextBox.Text.Trim();
            string password = passwordTextBox.Text;

            // Basic validation
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowError("Email and password are required.");
                return;
            }

            // Admin login check
            if (email.Equals(AdminEmail, StringComparison.OrdinalIgnoreCase) &&
                password == AdminPassword)
            {
                SetAdminSession();
                Response.Redirect("~/Pages/Admin/dashboard.aspx");
                return;
            }

            // Regular user login
            if (ValidateUser(email, password))
            {
                SetUserSession(email);
                Response.Redirect("/Pages/Index.aspx");
            }
            else
            {
                ShowError("Invalid email or password.");
            }
        }

        private void SetAdminSession()
        {
            Session["IsAuthenticated"] = true;
            Session["UserFullName"] = "Admin";
            Session["IsAdmin"] = true;
            Session["Email"] = AdminEmail;
        }

        private void SetUserSession(string email)
        {
            string query = "SELECT Id, FullName FROM Users WHERE Email = @Email";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            Session["Id"] = reader["Id"];
                            Session["UserFullName"] = reader["FullName"];
                            Session["Email"] = email;
                            Session["IsAuthenticated"] = true;
                            Session["IsAdmin"] = false;
                            Session["Id"] = GetUserIdByEmail(email);

                        }
                    }
                }
            }
        }

        private string GetUserIdByEmail(string email)
        {
            string query = "SELECT Id FROM Users WHERE Email = @Email";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    conn.Open();
                    var result = cmd.ExecuteScalar();
                    return result?.ToString();
                }
            }
        }


        private string GetFullName(string email)
        {
            string query = "SELECT FullName FROM Users WHERE Email = @Email";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    conn.Open();
                    var result = cmd.ExecuteScalar();
                    return result?.ToString() ?? email.Split('@')[0]; 
                }
            }
        }

        private bool ValidateUser(string email, string password)
        {
            string query = "SELECT Password FROM Users WHERE Email = @Email";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);

                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string storedPassword = reader["Password"].ToString();
                                return string.Equals(storedPassword, password, StringComparison.Ordinal);
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine($"Database error during validation: {ex.Message}");
                        ShowError("A system error occurred. Please try again later.");
                    }
                }
            }
            return false;
        }

        private void ShowError(string message)
        {
            errorMessage.Text = message;
            errorMessage.Visible = true;
        }
    }
}