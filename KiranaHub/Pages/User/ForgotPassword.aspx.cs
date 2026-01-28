using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace KiranaHub.Pages.User
{
    public partial class ForgotPassword : Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear any existing values
                emailTextBox.Text = string.Empty;
                passwordTextBox.Text = string.Empty;
                confirmPassword.Text = string.Empty;
                errorMessage.Visible = false;
            }
        }

        protected void btnreset_Click(object sender, EventArgs e)
        {
            // Get user inputs
            string email = emailTextBox.Text.Trim();
            string password = passwordTextBox.Text;
            string confirmPwd = confirmPassword.Text;

            // Basic validation
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password) || string.IsNullOrEmpty(confirmPwd))
            {
                ShowError("All fields are required.");
                return;
            }

            // Validate email format
            if (!IsValidEmail(email))
            {
                ShowError("Please enter a valid email address.");
                return;
            }

            // Check if passwords match
            if (password != confirmPwd)
            {
                ShowError("Passwords do not match.");
                return;
            }

            // Check password strength (optional)
            if (password.Length < 6)
            {
                ShowError("Password must be at least 6 characters long.");
                return;
            }

            // Check if user exists and update password
            if (IsEmailRegistered(email))
            {
                if (UpdatePassword(email, password))
                {
                    // Password updated successfully
                    ShowSuccess("Password reset successfully.");

                  
                    ClientScript.RegisterStartupScript(this.GetType(), "PasswordResetSuccess",
                        "setTimeout(function() { window.location.href = 'Login.aspx?resetSuccess=true'; }, 1000);", true);
                }
                else
                {
                    ShowError("Failed to update password. Please try again later.");
                }
            }
            else
            {
                
                ShowError("Email address not found in our records.");
            }
        }

        private bool IsEmailRegistered(string email)
        {
            bool exists = false;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@Email", email);

                try
                {
                    connection.Open();
                    int count = (int)command.ExecuteScalar();
                    exists = (count > 0);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error checking email: " + ex.Message);
                }
            }

            return exists;
        }

        private bool UpdatePassword(string email, string newPassword)
        {
            bool success = false;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "UPDATE Users SET Password = @Password WHERE Email = @Email";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@Password", newPassword);  
                command.Parameters.AddWithValue("@Email", email);

                try
                {
                    connection.Open();
                    int rowsAffected = command.ExecuteNonQuery();
                    success = (rowsAffected > 0);
                }
                catch (Exception ex)
                {
                    // Log the error
                    System.Diagnostics.Debug.WriteLine("Error updating password: " + ex.Message);
                }
            }

            return success;
        }

        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new System.Net.Mail.MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false; 
            }
        }

        private void ShowError(string message)
        {
            errorMessage.Text = message;
            errorMessage.Visible = true;
        }
        private void ShowSuccess(string message)
        {
            successMessage.Text = message;
            successMessage.Visible = true;
        }

    }
}
