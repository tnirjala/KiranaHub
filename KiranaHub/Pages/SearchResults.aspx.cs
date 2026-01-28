using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages
{
    public partial class SearchResults : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string searchTerm = Request.QueryString["q"];
                if (!string.IsNullOrEmpty(searchTerm))
                {
                    lblSearchTerm.Text = searchTerm;
                    SearchProducts(searchTerm);
                }
            }
        }

        private void SearchProducts(string searchTerm)
        {
            string connString = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;
            string query = "SELECT ProductID, ProductName, Price FROM Products WHERE ProductName LIKE @search AND IsActive = 1";

            using (SqlConnection conn = new SqlConnection(connString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@search", "%" + searchTerm + "%");

                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.HasRows)
                {
                    rptResults.DataSource = reader;
                    rptResults.DataBind();
                }
                else
                {
                    lblNoResults.Visible = true;
                }
            }
        }
    }
}