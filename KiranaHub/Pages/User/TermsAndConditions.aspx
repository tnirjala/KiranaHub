<%@ Page Language="C#" AutoEventWireup="true" CodeFile="TermsAndConditions.aspx.cs" Inherits="KiranaHub.Pages.User.TermsAndConditions" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Terms and Conditions</title>
    <link rel="stylesheet" href="~/assets/css/Webforms.css?v=<%= DateTime.Now.Ticks %>" type="text/css" />
    <style>
        body {
            background-color: #f7f7f7;
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 0;
            color: #333;
        }

        .terms-container {
            width: 80%;
            max-width: 1000px;
            margin: 30px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            text-align: left;
        }

        h1 {
            font-size: 32px;
            font-weight: bold;
            color: #4a8f29;
            margin-bottom: 20px;
            text-align: center;
        }

        h2 {
            font-size: 24px;
            color: #333;
            margin-top: 20px;
            margin-bottom: 10px;
        }

        p {
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 15px;
            color: #555;
        }

        a {
            background-color: #8cd057;
            color: white;
            text-decoration: none;
            font-weight: bold;
            margin-top: 20px;
            display: block;
            text-align: center;
            padding: 10px 0;
            border: 2px;
            border-radius: 25px;
            width: 150px;
            margin: 20px auto;
            transition: background-color 0.3s ease;
        }

            a:hover {
                background-color: #028A0F !important;
                transform: scale(1.05);
            }

        /* For small screens */
        @media (max-width: 768px) {
            .terms-container {
                width: 90%;
                padding: 20px;
            }

            h1 {
                font-size: 28px;
            }

            h2 {
                font-size: 20px;
            }

            p {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="terms-container">
            <h1>Terms and Conditions</h1>
            <p>Welcome to KiranaHub. By using our services, you agree to the following terms:</p>

            <h2>1. Acceptance of Terms</h2>
            <p>By accessing or using the services provided by KiranaHub, you agree to be bound by these terms and conditions. If you disagree, you may not use our services.</p>

            <h2>2. Privacy Policy</h2>
            <p>Your privacy is important to us. Please review our Privacy Policy to understand how we collect, use, and protect your information.</p>

            <h2>3. Usage Rights</h2>
            <p>You are granted a limited, non-exclusive, non-transferable right to access and use the website for personal, non-commercial purposes, subject to these terms.</p>

            <h2>4. Prohibited Activities</h2>
            <p>By using this website, you agree not to engage in activities such as fraud, infringement of intellectual property rights, or any activities that may harm others.</p>

            <h2>5. Changes to Terms</h2>
            <p>We reserve the right to modify or update these terms at any time. You will be notified of any significant changes to these terms.</p>

            <h2>6. Contact Information</h2>
            <p>If you have any questions about these terms and conditions, please contact us at support@kiranaHub.com.</p>

            <a href="javascript:history.back()">Go Back</a>
        </div>
    </form>
</body>
</html>
