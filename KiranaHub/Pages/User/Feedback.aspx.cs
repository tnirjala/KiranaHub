using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.User
{
    public partial class Feedback : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlFeedbackForm.Visible = true;
                pnlSuccess.Visible = false;
            }
        }

        protected void cvRating_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = rbStar1.Checked || rbStar2.Checked || rbStar3.Checked ||
                           rbStar4.Checked || rbStar5.Checked;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                // Get the selected rating
                int rating = 0;
                if (rbStar5.Checked) rating = 5;
                else if (rbStar4.Checked) rating = 4;
                else if (rbStar3.Checked) rating = 3;
                else if (rbStar2.Checked) rating = 2;
                else if (rbStar1.Checked) rating = 1;

                // Get feedback text
                string feedbackText = txtFeedback.Text.Trim();

                // Save to database
                if (SaveFeedbackToDatabase(rating, feedbackText))
                {
                    pnlFeedbackForm.Visible = false;
                    pnlSuccess.Visible = true;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        "alert('An error occurred while saving your feedback. Please try again.');", true);
                }
            }
        }

        private bool SaveFeedbackToDatabase(int rating, string feedbackText)
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                try
                {
                    connection.Open();
                    string query = @"INSERT INTO UserFeedback (Rating, FeedbackText) 
                                     VALUES (@Rating, @FeedbackText)";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Rating", rating);
                        command.Parameters.AddWithValue("@FeedbackText", feedbackText);

                        int rowsAffected = command.ExecuteNonQuery();
                        return rowsAffected > 0;
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error saving feedback: " + ex.Message);
                    return false;
                }
            }
        }
    }
}