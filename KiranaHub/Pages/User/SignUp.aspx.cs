using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace KiranaHub.Pages.User
{
    public partial class SignUp : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSignUp_Click(object sender, EventArgs e)
        {
            if (ValidateInput())
            {
                try
                {

                    string userFullName = fullName.Text.Trim();
                    string userPhoneNo = phoneNo.Text.Trim();
                    string userEmail = email.Text.Trim();
                    string userPassword = password.Text.Trim(); // No hashing here, storing plain text


                    string debugInfo = $"Attempting to save: Name={userFullName}, Phone={userPhoneNo}, Email={userEmail}";
                    System.Diagnostics.Debug.WriteLine(debugInfo);


                    if (ConfigurationManager.ConnectionStrings["KiranaHubDB"] == null)
                    {
                        ShowError("Database connection string 'KiranaHubDB' not found in web.config!");
                        return;
                    }
                    string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;


                    using (SqlConnection conn = new SqlConnection(connStr))
                    {
                        conn.Open();


                        string checkEmailQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                        using (SqlCommand checkCmd = new SqlCommand(checkEmailQuery, conn))
                        {
                            checkCmd.Parameters.AddWithValue("@Email", userEmail);
                            int existingCount = (int)checkCmd.ExecuteScalar();

                            if (existingCount > 0)
                            {
                                ShowError("This email address is already registered!");
                                return;
                            }
                        }


                        string checkPhoneQuery = "SELECT COUNT(*) FROM Users WHERE PhoneNo = @PhoneNo";
                        using (SqlCommand checkPhoneCmd = new SqlCommand(checkPhoneQuery, conn))
                        {
                            checkPhoneCmd.Parameters.AddWithValue("@PhoneNo", userPhoneNo);
                            int existingPhoneCount = (int)checkPhoneCmd.ExecuteScalar();

                            if (existingPhoneCount > 0)
                            {
                                ShowError("This phone number is already registered!");
                                return;
                            }
                        }


                        string insertQuery = "INSERT INTO Users (FullName, PhoneNo, Email, Password) VALUES (@FullName, @PhoneNo, @Email, @Password)";
                        using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@FullName", userFullName);
                            cmd.Parameters.AddWithValue("@PhoneNo", userPhoneNo);
                            cmd.Parameters.AddWithValue("@Email", userEmail);
                            cmd.Parameters.AddWithValue("@Password", userPassword);

                            try
                            {
                                int rowsAffected = cmd.ExecuteNonQuery();
                                System.Diagnostics.Debug.WriteLine($"Insert query executed. Rows affected: {rowsAffected}");

                                if (rowsAffected > 0)
                                {

                                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                        "alert('Sign-up successful!'); window.location='Login.aspx';", true);
                                }
                                else
                                {
                                    ShowError("Sign-up failed. No rows were affected.");
                                }
                            }
                            catch (SqlException insertEx)
                            {

                                if (insertEx.Number == 2627 || insertEx.Number == 2601)  // Unique constraint error
                                {
                                    if (insertEx.Message.Contains("PhoneNo"))
                                    {
                                        ShowError("This phone number is already registered!");
                                    }
                                    else if (insertEx.Message.Contains("Email"))
                                    {
                                        ShowError("This email address is already registered!");
                                    }
                                    else
                                    {
                                        ShowError("A user with identical information already exists.");
                                    }
                                }
                                else
                                {
                                    ShowError($"Database Error: {insertEx.Message}");
                                    System.Diagnostics.Debug.WriteLine($"SQL Insert Error: {insertEx}");
                                }
                            }
                        }
                    }
                }
                catch (SqlException sqlEx)
                {

                    System.Diagnostics.Debug.WriteLine($"SQL Error: {sqlEx}");

                    string errorMessage = sqlEx.Message;
                    if (sqlEx.Number == 2627 || sqlEx.Number == 2601)
                    {
                        if (sqlEx.Message.Contains("PhoneNo"))
                        {
                            errorMessage = "This phone number is already registered.";
                        }
                        else if (sqlEx.Message.Contains("Email"))
                        {
                            errorMessage = "This email address is already registered.";
                        }
                        else
                        {
                            errorMessage = "A user with identical information already exists.";
                        }
                    }
                    else if (sqlEx.Number == 4060)
                    {
                        errorMessage = "Cannot access the database. Please contact the administrator.";
                    }
                    else if (sqlEx.Number == 208)
                    {
                        errorMessage = "Database table 'Users' not found. Database may need to be set up.";
                    }

                    ShowError($"Database Error: {errorMessage}");
                }
                catch (Exception ex)
                {

                    System.Diagnostics.Debug.WriteLine($"General Error: {ex}");
                    ShowError($"Error: {ex.Message}");
                }
            }
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
        }

        // Validate Inputs
        private bool ValidateInput()
        {
            bool isValid = true;
            string errorMessage = string.Empty;

            // Check for empty fields
            if (string.IsNullOrWhiteSpace(fullName.Text) ||
                string.IsNullOrWhiteSpace(phoneNo.Text) ||
                string.IsNullOrWhiteSpace(email.Text) ||
                string.IsNullOrWhiteSpace(password.Text) ||
                string.IsNullOrWhiteSpace(confirmPassword.Text) ||
                !terms.Checked)
            {
                errorMessage = "Please fill all the fields!";
                isValid = false;
            }
            else
            {
                // Full Name validation
                if (string.IsNullOrWhiteSpace(fullName.Text))
                {
                    errorMessage += "Full Name is required. ";
                    isValid = false;
                }

                // Phone Number validation
                if (string.IsNullOrWhiteSpace(phoneNo.Text))
                {
                    errorMessage += "Phone Number is required. ";
                    isValid = false;
                }
                else if (!Regex.IsMatch(phoneNo.Text, @"^\d{10}$"))
                {
                    errorMessage += "Phone number must be exactly 10 digits. ";
                    isValid = false;
                }

                // Email validation
                if (string.IsNullOrWhiteSpace(email.Text))
                {
                    errorMessage += "Email is required. ";
                    isValid = false;
                }
                else if (!Regex.IsMatch(email.Text, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                {
                    errorMessage += "Please enter a valid email address. ";
                    isValid = false;
                }

                // Password validation
                if (string.IsNullOrWhiteSpace(password.Text))
                {
                    errorMessage += "Password is required. ";
                    isValid = false;
                }
                else if (!Regex.IsMatch(password.Text, @"^(?=.*\d)(?=.*[!@#$%^&*]).{6,}$"))
                {
                    errorMessage += "Password must have at least one number, one special character, and be at least 6 characters long. ";
                    isValid = false;
                }

                // Confirm Password validation
                if (string.IsNullOrWhiteSpace(confirmPassword.Text))
                {
                    errorMessage += "Confirm Password is required. ";
                    isValid = false;
                }
                else if (password.Text != confirmPassword.Text)
                {
                    errorMessage += "Passwords do not match. ";
                    isValid = false;
                }

                // Terms checkbox validation
                if (!terms.Checked)
                {
                    errorMessage += "You must agree to the Terms & Conditions. ";
                    isValid = false;
                }
            }

            // If not valid, show a generic error message
            if (!isValid)
            {
                ShowError(errorMessage.Trim());
            }

            return isValid;
        }
    }
}
