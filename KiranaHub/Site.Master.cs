using System;
using System.Web;
using System.Web.UI;
using System.Web.Security;
using System.Data.SqlClient;

namespace KiranaHub
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        private string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["KiranaHubDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UpdateAuthUI();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchTerm = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(searchTerm))
            {
                Response.Redirect("/Pages/SearchResults.aspx?q=" + Server.UrlEncode(searchTerm));
                Response.Redirect("/Pages/SearchResults.aspx?q=" + Server.UrlEncode(searchTerm));
            }
        }



        private void UpdateAuthUI()
        {
            bool isAuthenticated = (Session["IsAuthenticated"] != null && (bool)Session["IsAuthenticated"]) || Context.User.Identity.IsAuthenticated;

            if (isAuthenticated)
            {
                string username = Session["UserFullName"] as string ?? Context.User.Identity.Name ?? "User";
                int cartCount = GetCartCount(); // Add this method (see below)

                authSection.InnerHtml = $@"
            <div class='user-profile-container' onclick='toggleUserMenu()'>
            <div class='user-icon'>
                   <img src='/assets/images/user-icon.png' alt='Profile' />
                    <span class='username'>{username}</span>
            </div>
            <div id='userDropdownMenu' class='user-dropdown-menu'>
                <a href='/Pages/User/MyProfile.aspx'><i class='ri-user-line'></i> My Profile</a>
                <a href='/Pages/User/MyOrder.aspx'><i class='ri-file-list-line'></i> My Orders</a>
                <a href='/Pages/User/Feedback.aspx'><i class='ri-feedback-line'></i> Feedback& Rating</a>
                <a href='#' onclick='logoutUser(); return false;'><i class='ri-logout-box-line'></i> Logout</a>
        </div>
        </div>";

                // Update Cart Section with count
                cartSection.InnerHtml = $@"
        <a href='/Pages/User/MyCart.aspx' class='cart-link'>
            <img src='/assets/images/cart-icon.png' alt='Cart'>
            <span class='cart-count'>{cartCount}</span>
        </a>";
            }
            else
            {
                authSection.InnerHtml = @"
        <div class='auth-buttons'>
            <a href='/Pages/User/Login.aspx' class='btn btn-login'>Login</a>
            <a href='/Pages/User/Signup.aspx' class='btn btn-signup'>Sign Up</a>
        </div>";

                // Update Cart Section with login link
                cartSection.InnerHtml = @"
        <a href='/Pages/User/Login.aspx' class='cart-link'>
            <img src='/assets/images/cart-icon.png' alt='Cart'>
        </a>";
            }
        }

        private int GetCartCount()
        {
            string userId = GetUserId();
            System.Diagnostics.Debug.WriteLine("User ID used for cart count: " + userId);

            if (string.IsNullOrEmpty(userId)) return 0;

            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT SUM(Quantity) FROM Cart WHERE UserID = @UserID";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        conn.Open();
                        var result = cmd.ExecuteScalar();
                        System.Diagnostics.Debug.WriteLine("Cart count result: " + result);
                        return result != DBNull.Value ? Convert.ToInt32(result) : 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error getting cart count: " + ex.Message);
                return 0;
            }
        }


        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            try
            {
                // Clear session and authentication
                Session.Clear();
                Session.Abandon();
                FormsAuthentication.SignOut();

                // Expire cookies
                if (Request.Cookies["ASP.NET_SessionId"] != null)
                {
                    Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.UtcNow.AddDays(-1);
                }

                if (Request.Cookies[FormsAuthentication.FormsCookieName] != null)
                {
                    Response.Cookies[FormsAuthentication.FormsCookieName].Expires = DateTime.UtcNow.AddDays(-1);
                }

                // Prevent caching
                Response.Cache.SetCacheability(HttpCacheability.NoCache);
                Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));
                Response.Cache.SetNoStore();

                // Redirect to home page (with login/signup buttons)
                Response.Redirect("/Pages/Index.aspx");
            }
            catch (Exception ex)
            {
                Response.Redirect("/Pages/Error.aspx");
            }
        }

        private string GetUserId()
        {
            if (Session["Id"] != null)
                return Session["Id"].ToString();

            if (Context.User.Identity.IsAuthenticated)
            {

                return Context.User.Identity.Name;
            }

            return null;
        }


    }
}