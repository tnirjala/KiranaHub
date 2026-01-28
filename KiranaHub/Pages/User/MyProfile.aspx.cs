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
    public partial class MyProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Id"] == null)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    LoadUserProfile();

                }
            }
        }


        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["Id"]);
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT FullName, Email, PhoneNo FROM Users WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblFullName.Text = reader["FullName"].ToString();
                    lblEmail.Text = reader["Email"].ToString();
                    lblPhoneNo.Text = reader["PhoneNo"].ToString();
                }
                reader.Close();
            }
        }



        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            // Populate the edit fields with current values
            txtFullName.Text = lblFullName.Text;
            txtPhoneNo.Text = lblPhoneNo.Text;
            txtEmail.Text = lblEmail.Text;


            editProfileModal.Visible = true;
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            changePasswordModal.Visible = true;
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["Id"]);
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Users SET FullName = @FullName, PhoneNo = @PhoneNo, Email = @Email 
                                WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);
                cmd.Parameters.AddWithValue("@PhoneNo", txtPhoneNo.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Reload the profile and hide the modal
            LoadUserProfile();
            editProfileModal.Visible = false;
        }

        protected void btnSavePassword_Click(object sender, EventArgs e)
        {
            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "passwordMismatch", "alert('New passwords do not match!');", true);
                return;
            }

            int userId = Convert.ToInt32(Session["Id"]);
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

          
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Password FROM Users WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                string currentPassword = cmd.ExecuteScalar()?.ToString();

                if (currentPassword != txtCurrentPassword.Text)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "invalidPassword", "alert('Current password is incorrect!');", true);
                    return;
                }
            }

            // Update password
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Users SET Password = @Password WHERE ID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text);
                cmd.Parameters.AddWithValue("@UserID", userId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            ScriptManager.RegisterStartupScript(this, GetType(), "passwordChanged", "alert('Password updated successfully!');", true);
            changePasswordModal.Visible = false;
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
           
            string modalId = Request.Form["__EVENTARGUMENT"];

            if (modalId == "editProfileModal")
            {
                editProfileModal.Visible = false;
            }
            else if (modalId == "changePasswordModal")
            {
                changePasswordModal.Visible = false;
            }
        }

    }
}