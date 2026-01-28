<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="KiranaHub.Pages.User.ForgotPassword" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reset Password</title>
    <link rel="stylesheet" href="~/assets/css/Webforms.css?v=<%= DateTime.Now.Ticks %>" type="text/css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />
    <script src="<%= ResolveUrl("~/Assets/JavaScript/KiranaHub.js") %>"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="signup-container">
            <div class="form-section">
                <div class="center-content">
                    <asp:Image ID="imgLogo" runat="server" ImageUrl="~/Assets/Images/logo.png" CssClass="small-logo" Width="190" Height="170" AlternateText="Logo" />
                    <h1>Reset Password</h1>
                    <p>Forgot your password?Reset it now & keep shopping fresh!</p>
                </div>

                <!-- Message -->
                <asp:Label ID="errorMessage" runat="server" ForeColor="Red" Visible="False" Text="Invalid email or password." CssClass="message" />
                <asp:Label ID="successMessage" runat="server" ForeColor="Green" Visible="false" CssClass="message"></asp:Label>


                <!-- Email-->
                <div class="input-wrapper" data-placeholder="Email">
                    <asp:TextBox ID="emailTextBox" runat="server" CssClass="input-field" placeholder="Email"></asp:TextBox>
                    <i class="fas fa-envelope input-icon"></i>
                </div>

                <!-- Password-->
                <div class="input-wrapper" data-placeholder="Password">
                    <asp:TextBox ID="passwordTextBox" runat="server" CssClass="input-field" TextMode="Password" placeholder="Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="togglePassword" onclick="togglePassword('passwordTextBox', 'togglePassword')"></i>
                </div>

                <!--Confirm Password-->
                <div class="input-wrapper" data-placeholder="Confirm Password">
                    <asp:TextBox ID="confirmPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="toggleConfirmPassword" onclick="togglePassword('confirmPassword', 'toggleConfirmPassword')"></i>
                </div>

                <!-- Reset button -->
                <div class="btn-container">
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn" OnClick="btnreset_Click" />
                </div>

                <p>
                    <center>
                        <a href="Login.aspx">Back to Login</a></center>
                </p>
            </div>
            <div class="image-section">
                <asp:Image ID="imgSignup" runat="server" ImageUrl="~/Assets/Images/Reset.png" CssClass="small-signup-image" Width="480px" Height="450px" AlternateText="Signup Image" />
            </div>
        </div>
    </form>
</body>
</html>
