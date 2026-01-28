using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KiranaHub.Pages.Admin
{
    public partial class ManageCategories : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCategories();
            }
        }

        private void BindCategories()
        {
            
            using (SqlConnection conn = new SqlConnection(connStr))
            using (SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Categories", conn))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

              
                foreach (DataRow row in dt.Rows)
                {
                    if (row["ImagePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ImagePath"].ToString()))
                    {
                        string imagePath = row["ImagePath"].ToString();

                        // Ensure the path starts with "~/" for proper resolution in ASP.NET
                        if (!imagePath.StartsWith("~/"))
                        {
                            row["ImagePath"] = "~/" + imagePath;
                        }
                    }
                }

                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        protected void AddCategory_Click(object sender, EventArgs e)
        {
            
            if (string.IsNullOrWhiteSpace(txtCategoryName.Text))
            {
               
                return;
            }

            string imagePath = string.Empty;
            if (fuCategoryImage.HasFile)
            {
               
                string uploadsFolder = Server.MapPath("~/images/");
                if (!Directory.Exists(uploadsFolder))
                {
                    Directory.CreateDirectory(uploadsFolder);
                }

               
                string uniqueFileName = Guid.NewGuid().ToString() + "_" + fuCategoryImage.FileName;
                string filePath = Path.Combine(uploadsFolder, uniqueFileName);
                fuCategoryImage.SaveAs(filePath);

               
                imagePath = "images/" + uniqueFileName;
            }

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Categories (CategoryName, CategoryDescription, ImagePath) VALUES (@Name, @Desc, @Image)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", txtCategoryName.Text);
                cmd.Parameters.AddWithValue("@Desc", txtCategoryDescription.Text);
                cmd.Parameters.AddWithValue("@Image", imagePath);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            
            txtCategoryName.Text = string.Empty;
            txtCategoryDescription.Text = string.Empty;

            BindCategories();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            string searchTerm = txtSearch.Text.Trim();
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = "SELECT * FROM Categories WHERE CategoryName LIKE @Search";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Search", "%" + searchTerm + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

               
                foreach (DataRow row in dt.Rows)
                {
                    if (row["ImagePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ImagePath"].ToString()))
                    {
                        string imagePath = row["ImagePath"].ToString();
                        if (!imagePath.StartsWith("~/"))
                        {
                            row["ImagePath"] = "~/" + imagePath;
                        }
                    }
                }

                gvCategories.DataSource = dt;
                gvCategories.DataBind();
            }
        }

        protected void gvCategories_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCategories.EditIndex = e.NewEditIndex;
            BindCategories();
        }

        protected void gvCategories_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvCategories.Rows[e.RowIndex];
                int categoryId = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);

            
                TextBox txtName = (TextBox)row.FindControl("txtEditCategoryName");
                TextBox txtDesc = (TextBox)row.FindControl("txtEditDescription");
                FileUpload fuImage = (FileUpload)row.FindControl("fuEditImage");
                HiddenField hfCurrentImagePath = (HiddenField)row.FindControl("hfCurrentImagePath");

                string categoryName = txtName.Text.Trim();
                string description = txtDesc.Text.Trim();

              
                string currentImagePath = hfCurrentImagePath.Value;
                if (currentImagePath.StartsWith("~/"))
                {
                    currentImagePath = currentImagePath.Substring(2);
                }

                string imagePath = currentImagePath;

               
                if (fuImage.HasFile)
                {
                    string uploadsFolder = Server.MapPath("~/images/");
                    if (!Directory.Exists(uploadsFolder))
                    {
                        Directory.CreateDirectory(uploadsFolder);
                    }

                    string uniqueFileName = Guid.NewGuid().ToString() + "_" + fuImage.FileName;
                    string filePath = Path.Combine(uploadsFolder, uniqueFileName);
                    fuImage.SaveAs(filePath);

                  
                    imagePath = "images/" + uniqueFileName;

                  
                    if (!string.IsNullOrEmpty(currentImagePath))
                    {
                        string oldFilePath = Server.MapPath("~/" + currentImagePath);
                        if (File.Exists(oldFilePath))
                        {
                            try { File.Delete(oldFilePath); } catch {  }
                        }
                    }
                }

              
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "UPDATE Categories SET CategoryName = @Name, CategoryDescription = @Desc, ImagePath = @Image WHERE CategoryID = @ID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Name", categoryName);
                    cmd.Parameters.AddWithValue("@Desc", description);
                    cmd.Parameters.AddWithValue("@Image", imagePath);
                    cmd.Parameters.AddWithValue("@ID", categoryId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                gvCategories.EditIndex = -1;
                BindCategories();
            }
            catch (Exception ex)
            {
                Response.Write($"Error updating category: {ex.Message}");
            }
        }

        protected void gvCategories_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCategories.EditIndex = -1;
            BindCategories();
        }

        protected void gvCategories_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int categoryId = Convert.ToInt32(gvCategories.DataKeys[e.RowIndex].Value);

                
                string imagePath = string.Empty;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT ImagePath FROM Categories WHERE CategoryID = @ID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ID", categoryId);

                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        imagePath = result.ToString();

                       
                        if (imagePath.StartsWith("~/"))
                        {
                            imagePath = imagePath.Substring(2);
                        }
                    }
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    SqlTransaction transaction = conn.BeginTransaction();

                    try
                    {
                       
                        string deleteOrderDetailsQuery = @"
                    DELETE FROM OrderDetails 
                    WHERE ProductID IN (SELECT ProductID FROM Products WHERE CategoryID = @CategoryID)";
                        using (SqlCommand cmd = new SqlCommand(deleteOrderDetailsQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                            cmd.ExecuteNonQuery();
                        }

                       
                        string deleteCartQuery = @"
                    DELETE FROM Cart 
                    WHERE ProductID IN (SELECT ProductID FROM Products WHERE CategoryID = @CategoryID)";
                        using (SqlCommand cmd = new SqlCommand(deleteCartQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                            cmd.ExecuteNonQuery();
                        }

                 
                        string deleteProductsQuery = "DELETE FROM Products WHERE CategoryID = @CategoryID";
                        using (SqlCommand cmd = new SqlCommand(deleteProductsQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                            cmd.ExecuteNonQuery();
                        }

                       
                        string deleteCategoryQuery = "DELETE FROM Categories WHERE CategoryID = @CategoryID";
                        using (SqlCommand cmd = new SqlCommand(deleteCategoryQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                            cmd.ExecuteNonQuery();
                        }

                       
                        transaction.Commit();

                      
                        if (!string.IsNullOrEmpty(imagePath))
                        {
                            string filePath = Server.MapPath("~/" + imagePath);
                            if (File.Exists(filePath))
                            {
                                try { File.Delete(filePath); } catch {  }
                            }
                        }

                       
                        ScriptManager.RegisterStartupScript(this, GetType(), "SuccessAlert",
                            "alert('Category and all related products successfully deleted.');", true);
                    }
                    catch (Exception ex)
                    {
                      
                        transaction.Rollback();
                        throw new Exception("Failed to delete category: " + ex.Message);
                    }
                }

              
                BindCategories();
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "ErrorAlert",
                    $"alert('Error deleting category: {ex.Message.Replace("'", "\\'")}');", true);
            }
        }
    }
}