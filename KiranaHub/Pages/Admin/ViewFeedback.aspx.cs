using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.Admin
{
    public partial class ViewFeedback : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedbackData();
            }
        }

        protected void LoadFeedbackData(int ratingFilter = 0)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT FeedbackID, Rating, FeedbackText, SubmittedOn
                                    FROM UserFeedback
                                    WHERE (@Rating = 0 OR Rating = @Rating)
                                    ORDER BY SubmittedOn DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Rating", ratingFilter);

                        SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        conn.Open();
                        adapter.Fill(dt);

                        gvFeedback.DataSource = dt;
                        gvFeedback.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowError("Error loading feedback data: " + ex.Message);
            }
        }

        protected void ddlFilterRating_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadFeedbackData(Convert.ToInt32(ddlFilterRating.SelectedValue));
        }

        protected void gvFeedback_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteFeedback")
            {
                int feedbackId = Convert.ToInt32(e.CommandArgument);
                DeleteFeedback(feedbackId);
            }
        }

        private void DeleteFeedback(int feedbackId)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(
                        "DELETE FROM UserFeedback WHERE FeedbackID = @FeedbackID", conn))
                    {
                        cmd.Parameters.AddWithValue("@FeedbackID", feedbackId);
                        cmd.ExecuteNonQuery();
                    }
                }

                // Reload data with current filter
                LoadFeedbackData(Convert.ToInt32(ddlFilterRating.SelectedValue));

                // Show success message
                ScriptManager.RegisterStartupScript(this, GetType(), "DeleteSuccess",
                    "alert('Feedback deleted successfully.');", true);
            }
            catch (Exception ex)
            {
                ShowError("Error deleting feedback: " + ex.Message);
            }
        }

        public string GetStarRating(int rating)
        {
            System.Text.StringBuilder stars = new System.Text.StringBuilder();
            for (int i = 0; i < rating; i++)
                stars.Append("<i class='fas fa-star'></i>");
            for (int i = rating; i < 5; i++)
                stars.Append("<i class='far fa-star'></i>");
            return stars.ToString();
        }

        private void ShowError(string message)
        {
            System.Diagnostics.Debug.WriteLine(message);
            ScriptManager.RegisterStartupScript(this, GetType(), "ErrorAlert",
                "alert('An error occurred. Please try again.');", true);
        }
    }
}