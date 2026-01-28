<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="KiranaHub.Pages.User.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Feedback - KiranaHub
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
</asp:Content>

<asp:Content ID="Content6" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --primary: #4CAF50; 
            --primary-light: #81C784;
            --secondary: #388E3C;
            --danger: #D32F2F; 
            --warning: #FFEB3B; 
            --dark: #2d3436; 
            --light: #f5f6fa; 
            --card-bg: #ffffff; 
            --text: #2d3436; 
            --text-light: #636e72; 
        }


        .feedback-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 2rem;
            font-family: 'Segoe UI', 'Poppins', system-ui, sans-serif;
        }

        /* Card Container */
        .feedback-card {
            width: 100%;
            max-width: 580px;
            background: var(--card-bg);
            border-radius: 20px;
            padding: 2.5rem;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.1);
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

            .feedback-card::before {
                content: '';
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(76, 175, 80, 0.1) 0%, rgba(255, 255, 255, 0) 70%);
                z-index: -1;
                animation: pulse 8s infinite linear;
            }

        @keyframes pulse {
            0% {
                transform: rotate(0deg);
            }

            100% {
                transform: rotate(360deg);
            }
        }

        /* Header Section */
        .feedback-header {
            text-align: center;
            margin-bottom: 2.5rem;
            position: relative;
        }

            .feedback-header h2 {
                color: #1b5e20;
                margin-bottom: 40px;
                text-align: center;
                font-size: 2.6rem;
                font-weight: 700;
                position: relative;
                padding-bottom: 15px;
            }

            .feedback-header p {
                color: var(--text-light);
                font-size: 1.05rem;
                line-height: 1.6;
                animation: fadeIn 1s ease 0.2s both;
            }

        /* Rating Section */
        .rating-section {
            margin: 2.5rem 0;
            text-align: center;
            animation: fadeIn 0.8s ease 0.4s both;
        }

        .rating-title {
            color: var(--text);
            font-weight: 600;
            margin-bottom: 1.5rem;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .star-rating {
            display: inline-flex;
            flex-direction: row-reverse;
            gap: 0.8rem;
            position: relative;
        }

            .star-rating input {
                display: none;
            }

            .star-rating label {
                cursor: pointer;
                color: #e0e0e0;
                font-size: 3rem;
                transition: all 0.3s cubic-bezier(0.68, -0.55, 0.265, 1.55);
                position: relative;
                text-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            }

                .star-rating label:hover {
                    transform: scale(1.2) rotate(10deg);
                }

                    .star-rating input:checked ~ label,
                    .star-rating label:hover,
                    .star-rating label:hover ~ label {
                        color: var(--warning);
                        text-shadow: 0 4px 15px rgba(253, 203, 110, 0.4);
                    }

                .star-rating label::after {
                    content: '★';
                    position: absolute;
                    left: 0;
                    color: transparent;
                    background: linear-gradient(to bottom, var(--warning), #ff9a44);
                    -webkit-background-clip: text;
                    background-clip: text;
                    opacity: 0;
                    transition: all 0.3s ease;
                }

                .star-rating input:checked ~ label::after,
                .star-rating label:hover::after,
                .star-rating label:hover ~ label::after {
                    opacity: 1;
                    transform: scale(1.2);
                }

        /* Feedback Form */
        .feedback-form {
            display: flex;
            flex-direction: column;
            gap: 1.8rem;
            animation: fadeIn 0.8s ease 0.6s both;
        }

        .form-group {
            position: relative;
        }

            .form-group label {
                display: block;
                margin-bottom: 0.8rem;
                color: var(--text);
                font-weight: 500;
                font-size: 1rem;
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }

        .feedback-textarea {
            width: 100%;
            padding: 1.2rem;
            border: 2px solid #dfe6e9;
            border-radius: 15px;
            font-size: 1rem;
            resize: none;
            min-height: 160px;
            transition: all 0.3s;
            color: var(--text);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.03);
        }

            .feedback-textarea:focus {
                outline: none;
                border-color: var(--primary-light);
                box-shadow: 0 5px 20px rgba(108, 92, 231, 0.15);
            }

        /* Submit Button */
        .btn-submit {
            background: #8cd057;
            color: white;
            border: none;
            padding: 1.2rem 2.5rem;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            margin-top: 1rem;
            box-shadow: 0 10px 25px rgba(108, 92, 231, 0.3);
            text-transform: uppercase;
            letter-spacing: 1px;
            position: relative;
            overflow: hidden;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.8rem;
        }

            .btn-submit:hover {
                transform: translateY(-3px);
                box-shadow: 0 15px 30px rgba(108, 92, 231, 0.4);
            }

            .btn-submit:active {
                transform: translateY(0);
            }

            .btn-submit::before {
                content: '';
                position: absolute;
                top: 0;
                left: -100%;
                width: 100%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
                transition: 0.5s;
            }

            .btn-submit:hover::before {
                left: 100%;
            }

        /* Validation Messages */
        .validation-message {
            color: var(--danger);
            font-size: 0.9rem;
            margin-top: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.4rem;
            animation: shake 0.5s ease;
        }

        /* Success Message */
        .success-message {
            display: none;
            background: linear-gradient(135deg, var(--secondary) 0%, #55efc4 100%);
            color: white;
            padding: 1.8rem;
            border-radius: 15px;
            text-align: center;
            margin-top: 2rem;
            animation: fadeInUp 0.8s ease;
            box-shadow: 0 10px 30px rgba(0, 184, 148, 0.2);
        }

            .success-message i {
                font-size: 2.5rem;
                margin-bottom: 1rem;
                display: block;
                animation: bounceIn 1s ease;
            }

        /* Floating Elements */
        .floating-elements {
            position: absolute;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            pointer-events: none;
            z-index: -1;
            overflow: hidden;
        }

        .floating-element {
            position: absolute;
            border-radius: 50%;
            background: rgba(76, 175, 80, 0.05);
            animation: float 15s infinite linear;
    </style>

    <div class="feedback-wrapper">
        <div class="feedback-card animate__animated animate__fadeIn">
            <div class="floating-elements">
                <div class="floating-element" style="width: 100px; height: 100px; top: 10%; left: 5%;"></div>
                <div class="floating-element" style="width: 150px; height: 150px; bottom: 15%; right: 10%;"></div>
                <div class="floating-element" style="width: 80px; height: 80px; top: 60%; left: 20%;"></div>
            </div>

            <div class="feedback-header">
                <h2>We'd Love Your Feedback!</h2>
                <p>Your opinion helps us create a better shopping experience for you</p>
            </div>

            <asp:Panel ID="pnlFeedbackForm" runat="server" CssClass="feedback-form">
                <!-- Star Rating -->
                <div class="rating-section">
                    <div class="rating-title">
                        <i class="fas fa-star" style="color: var(--warning);"></i>
                        How would you rate your experience?
                    </div>
                    <div class="star-rating">
                        <asp:RadioButton ID="rbStar5" runat="server" GroupName="Rating" value="5" />
                        <label for="<%= rbStar5.ClientID %>">★</label>
                        <asp:RadioButton ID="rbStar4" runat="server" GroupName="Rating" value="4" />
                        <label for="<%= rbStar4.ClientID %>">★</label>
                        <asp:RadioButton ID="rbStar3" runat="server" GroupName="Rating" value="3" />
                        <label for="<%= rbStar3.ClientID %>">★</label>
                        <asp:RadioButton ID="rbStar2" runat="server" GroupName="Rating" value="2" />
                        <label for="<%= rbStar2.ClientID %>">★</label>
                        <asp:RadioButton ID="rbStar1" runat="server" GroupName="Rating" value="1" />
                        <label for="<%= rbStar1.ClientID %>">★</label>
                    </div>
                    <asp:CustomValidator ID="cvRating" runat="server"
                        ErrorMessage="Please select a rating"
                        CssClass="validation-message"
                        Display="Dynamic"
                        ClientValidationFunction="validateRating"
                        OnServerValidate="cvRating_ServerValidate">
                        <i class="fas fa-exclamation-circle"></i>
                    </asp:CustomValidator>
                </div>

                <!-- Feedback Textarea -->
                <div class="form-group">
                    <label for="<%= txtFeedback.ClientID %>">
                        <i class="fas fa-comment-dots" style="color: var(--primary);"></i>
                        Tell us more about your experience
                    </label>
                    <asp:TextBox ID="txtFeedback" runat="server"
                        TextMode="MultiLine"
                        CssClass="feedback-textarea"
                        placeholder="What did you enjoy? What can we improve?"
                        MaxLength="500"
                        oninput="updateCharCounter(this, 'charCounter')"></asp:TextBox>
                    <div id="charCounter" class="char-counter">0/500 characters</div>
                    <asp:RequiredFieldValidator ID="rfvFeedback" runat="server"
                        ControlToValidate="txtFeedback"
                        ErrorMessage="Please enter your feedback"
                        CssClass="validation-message"
                        Display="Dynamic">
                        <i class="fas fa-exclamation-circle"></i>
                    </asp:RequiredFieldValidator>
                </div>

                <!-- Submit Button -->
                <asp:Button ID="btnSubmit" runat="server"
                    Text="Submit Feedback"
                    CssClass="btn-submit"
                    OnClick="btnSubmit_Click" />
            </asp:Panel>

            <!-- Success Message -->
            <asp:Panel ID="pnlSuccess" runat="server" CssClass="success-message" Visible="false">
                <i class="fas fa-check-circle"></i>
                <h3 style="margin-bottom: 0.5rem;">Thank You!</h3>
                <p>Your feedback has been submitted successfully. We truly appreciate your time!</p>
            </asp:Panel>
        </div>
    </div>

    <!-- JavaScript -->
    <script type="text/javascript">
        function validateRating(source, args) {
            var isValid = false;
            var radioButtons = document.querySelectorAll('input[name*="Rating"]');

            for (var i = 0; i < radioButtons.length; i++) {
                if (radioButtons[i].checked) {
                    isValid = true;
                    break;
                }
            }
            args.IsValid = isValid;
        }

        function updateCharCounter(textarea, counterId) {
            var counter = document.getElementById(counterId);
            counter.textContent = textarea.value.length + "/500 characters";

            // Change color when approaching limit
            if (textarea.value.length > 450) {
                counter.style.color = "#e74c3c";
            } else if (textarea.value.length > 400) {
                counter.style.color = "#f39c12";
            } else {
                counter.style.color = "var(--text-light)";
            }
        }

        // Initialize character counter
        document.addEventListener('DOMContentLoaded', function () {
            var textarea = document.getElementById('<%= txtFeedback.ClientID %>');
            if (textarea) {
                updateCharCounter(textarea, 'charCounter');
            }
        });
    </script>
</asp:Content>
