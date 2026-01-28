<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUp.aspx.cs" Inherits="KiranaHub.Pages.User.SignUp" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Sign Up- KiranaHub</title>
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
                    <h1>Sign Up</h1>
                    <p>Join Us! Fresh groceries, delivered to your doorstep!</p>
                </div>
                <!-- Messages-->
                <asp:Label ID="lblError" runat="server" ForeColor="Red" Visible="false" CssClass="message"></asp:Label>
                <asp:Label ID="lblFullNameError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />
                <asp:Label ID="lblPhoneError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />
                <asp:Label ID="lblEmailError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />
                <asp:Label ID="lblPasswordError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />
                <asp:Label ID="lblConfirmPasswordError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />
                <asp:Label ID="lblTermsError" runat="server" ForeColor="Red" Visible="False" CssClass="message" />


                <!-- Name and Phone in same row -->
                <div class="input-row">
                    <div class="input-wrapper" data-placeholder="Full Name">
                        <asp:TextBox ID="fullName" runat="server" CssClass="input-field" placeholder="Full Name"></asp:TextBox>
                        <i class="fas fa-user input-icon"></i>
                    </div>
                    <div class="input-wrapper" data-placeholder="Phone no">
                        <asp:TextBox ID="phoneNo" runat="server" CssClass="input-field" placeholder="Phone no"></asp:TextBox>
                        <i class="fas fa-phone input-icon"></i>
                    </div>
                </div>

                <!-- Email-->
                <div class="input-wrapper" data-placeholder="Email">
                    <asp:TextBox ID="email" runat="server" CssClass="input-field" placeholder="Email"></asp:TextBox>
                    <i class="fas fa-envelope input-icon"></i>
                </div>

                <!-- Password-->
                <div class="input-wrapper" data-placeholder="Password">
                    <asp:TextBox ID="password" runat="server" CssClass="input-field" TextMode="Password" placeholder="Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="togglePassword" onclick="togglePassword('password', 'togglePassword')"></i>
                </div>

                <!--Confirm Password-->
                <div class="input-wrapper" data-placeholder="Confirm Password">
                    <asp:TextBox ID="confirmPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="toggleConfirmPassword" onclick="togglePassword('confirmPassword', 'toggleConfirmPassword')"></i>
                </div>

                <!-- Terms checkbox -->
                <div class="checkbox-wrapper">
                    <asp:CheckBox ID="terms" runat="server" />
                    <label for="terms">I agree to all the <a href="TermsAndConditions.aspx">Terms & Conditions</a></label>
                </div>

                <!-- Sign Up button -->
                <div class="btn-container">
                    <asp:Button ID="btnSignUp" runat="server" Text="Sign Up" CssClass="btn" OnClick="btnSignUp_Click" />
                </div>

                <p>
                    <center>
                        Already have an account? <a href="Login.aspx">Click here</a></center>
                </p>
            </div>
            <div class="image-section">
                <asp:Image ID="imgSignup" runat="server" ImageUrl="~/Assets/Images/SignUp.png" CssClass="small-signup-image" Width="480px" Height="450px" AlternateText="Signup Image" />
            </div>
        </div>
    </form>
</body>
</html>


