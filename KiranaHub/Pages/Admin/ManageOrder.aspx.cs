using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Configuration;

namespace KiranaHub.Pages.Admin
{
    public partial class ManageOrder : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindOrdersGrid();
            }
        }

        private void BindOrdersGrid(string searchQuery = "", string statusFilter = "All")
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    cmd.Connection = con;

                    string query = @"SELECT o.OrderID, o.UserID, u.FullName, o.OrderDate, o.TotalAmount, 
                                    o.ShippingAddress, o.PaymentMethod, o.DeliveryStatus 
                                    FROM Orders o 
                                    INNER JOIN Users u ON o.UserID = u.ID 
                                    WHERE 1=1";

                    if (!string.IsNullOrEmpty(searchQuery))
                    {
                        query += " AND (o.OrderID LIKE @Search OR u.FullName LIKE @Search)";
                        cmd.Parameters.AddWithValue("@Search", "%" + searchQuery + "%");
                    }

                    if (statusFilter != "All")
                    {
                        query += " AND o.DeliveryStatus = @Status";
                        cmd.Parameters.AddWithValue("@Status", statusFilter);
                    }

                    query += " ORDER BY o.OrderDate DESC";
                    cmd.CommandText = query;

                    DataTable dt = new DataTable();
                    con.Open();
                    dt.Load(cmd.ExecuteReader());
                    con.Close();

                    gvOrders.DataSource = dt;
                    gvOrders.DataBind();
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            BindOrdersGrid(txtSearch.Text, ddlFilterStatus.SelectedValue);
        }

        protected void ddlFilterStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindOrdersGrid(txtSearch.Text, ddlFilterStatus.SelectedValue);
        }

        protected void gvOrders_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvOrders.EditIndex = e.NewEditIndex;
            BindOrdersGrid(txtSearch.Text, ddlFilterStatus.SelectedValue);
        }

        protected void gvOrders_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvOrders.EditIndex = -1;
            BindOrdersGrid(txtSearch.Text, ddlFilterStatus.SelectedValue);
        }

        protected void gvOrders_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int orderID = Convert.ToInt32(gvOrders.DataKeys[e.RowIndex].Value);
            DropDownList ddlStatus = (DropDownList)gvOrders.Rows[e.RowIndex].FindControl("ddlStatus");
            string newStatus = ddlStatus.SelectedValue;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("UPDATE Orders SET DeliveryStatus = @Status WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@OrderID", orderID);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            gvOrders.EditIndex = -1;
            BindOrdersGrid(txtSearch.Text, ddlFilterStatus.SelectedValue);
        }

        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && e.Row.RowState == DataControlRowState.Edit)
            {
                
                DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");
                string currentStatus = DataBinder.Eval(e.Row.DataItem, "DeliveryStatus").ToString();

                if (ddlStatus != null)
                {
                    ListItem item = ddlStatus.Items.FindByValue(currentStatus);
                    if (item != null)
                    {
                        item.Selected = true;
                    }
                }
            }
        }

        protected string GetStatusCssClass(string status)
        {
            switch (status)
            {
                case "Pending":
                    return "status-pending";
                case "Cancel":
                    return "status-cancel";
                case "Delivery":
                    return "status-delivery";
                case "Delivered":
                    return "status-delivered";
                default:
                    return "";
            }
        }




    }
}