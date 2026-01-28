<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="KiranaHub.Pages.User.MyProfile" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .profile-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, rgba(255,255,255,0.5) 0%, rgba(255,255,255,0.9) 100%);
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            position: relative;
            overflow: hidden;
        }

            .profile-container::before {
                content: '';
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(var(--primary-rgb), 0.03) 0%, rgba(var(--secondary-rgb), 0.01) 70%, transparent 100%);
                z-index: -1;
                animation: subtle-pulse 15s infinite alternate ease-in-out;
            }

        @keyframes subtle-pulse {
            0% {
                transform: scale(1);
                opacity: 0.5;
            }

            100% {
                transform: scale(1.05);
                opacity: 0.8;
            }
        }

        .profile-header {
            color: #1b5e20;
            margin-bottom: 40px;
            text-align: center;
            font-size: 2.6rem;
            font-weight: 700;
            position: relative;
            padding-bottom: 15px;
        }

            .profile-header::after {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 100px;
                height: 4px;
                background: linear-gradient(90deg, transparent, var(--primary-color), transparent);
                border-radius: 2px;
            }

        .profile-section {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06), 0 0 0 1px rgba(0, 0, 0, 0.03);
            padding: 35px;
            margin-bottom: 40px;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

            .profile-section::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
                opacity: 0;
                transition: opacity 0.3s ease;
            }

            .profile-section:hover {
                box-shadow: 0 15px 35px rgba(0, 0, 0, 0.09), 0 0 0 1px rgba(0, 0, 0, 0.025);
                transform: translateY(-5px);
            }

                .profile-section:hover::before {
                    opacity: 1;
                }

        .profile-info {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .profile-field {
            margin-bottom: 25px;
            position: relative;
        }

            .profile-field label {
                display: block;
                font-weight: 600;
                color: var(--text-dark);
                margin-bottom: 10px;
                font-size: 1.05rem;
                transition: all 0.3s ease;
                position: relative;
                padding-left: 20px;
            }

                .profile-field label::before {
                    content: '';
                    position: absolute;
                    left: 0;
                    top: 50%;
                    transform: translateY(-50%);
                    width: 8px;
                    height: 8px;
                    background-color: var(--primary-color);
                    border-radius: 50%;
                }

            .profile-field .profile-value {
                padding: 14px 18px;
                background-color: var(--background-light);
                border-radius: 10px;
                display: inline-block;
                min-width: 220px;
                box-shadow: 0 3px 8px rgba(0, 0, 0, 0.04), inset 0 0 0 1px rgba(0, 0, 0, 0.02);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
                font-weight: 500;
            }

                .profile-field .profile-value::after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 0;
                    width: 100%;
                    height: 2px;
                    background: linear-gradient(90deg, transparent, rgba(var(--primary-rgb), 0.3), transparent);
                    transform: translateX(-100%);
                    transition: transform 0.6s ease;
                }

            .profile-field:hover .profile-value::after {
                transform: translateX(100%);
            }

        .profile-actions {
            margin-top: 30px;
            display: flex;
            gap: 18px;
            justify-content: flex-start;
        }

        .btn {
            padding: 14px 28px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
            font-size: 1rem;
            font-weight: 600;
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

            .btn::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: radial-gradient(circle at center, rgba(255, 255, 255, 0.2) 0%, transparent 80%);
                opacity: 0;
                transition: opacity 0.4s ease;
                z-index: -1;
            }

            .btn:hover::before {
                opacity: 1;
            }

        .btn-primary {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-color-dark));
            color: white;
            box-shadow: 0 4px 12px rgba(var(--primary-rgb), 0.3);
        }

            .btn-primary:hover {
                background: #028A0F;
                box-shadow: 0 6px 16px rgba(var(--primary-rgb), 0.4);
                transform: translateY(-3px);
            }

        .btn-secondary {
            color: var(--secondary-color);
            border: 2px solid var(--secondary-color);
            border-radius: 6px;
            padding: 10px;
            font-size: 0.9rem;
            font-weight: 600;
        }

            .btn-secondary:hover {
                background-color: var(--secondary-color);
                color: white;
                transform: translateY(-2px);
            }

        /* Modal styles */
        .modal {
            display: block;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(5px);
            animation: fadeIn 0.4s ease;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }

            to {
                opacity: 1;
            }
        }

        .modal-content {
            background-color: white;
            margin: 10% auto;
            padding: 35px;
            border-radius: 20px;
            width: 50%;
            max-width: 500px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.15);
            animation: slideDown 0.5s cubic-bezier(0.165, 0.84, 0.44, 1);
            position: relative;
            overflow: hidden;
        }

            .modal-content::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            }

        @keyframes slideDown {
            from {
                transform: translateY(-70px);
                opacity: 0;
            }

            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }

            .close:hover {
                color: var(--text-dark);
                background-color: rgba(0, 0, 0, 0.05);
                transform: rotate(90deg);
            }

        .modal-content h3 {
            margin-bottom: 25px;
            color: var(--secondary-color);
            font-size: 1.8rem;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

            .form-group label {
                display: block;
                margin-bottom: 12px;
                font-weight: 600;
                color: var(--text-dark);
                font-size: 1.05rem;
                transition: all 0.3s ease;
            }

        .form-control {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid rgba(0, 0, 0, 0.08);
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: rgba(0, 0, 0, 0.01);
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.02);
        }

            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 4px rgba(var(--primary-rgb), 0.15);
                outline: none;
                background-color: white;
            }

        /* Order history styles */
        .order-history {
            margin-top: 50px;
            position: relative;
        }

            .order-history h3 {
                font-size: 1.8rem;
                color: var(--secondary-color);
                margin-bottom: 25px;
                padding-bottom: 12px;
                position: relative;
                display: inline-block;
            }

                .order-history h3::after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 0;
                    width: 70%;
                    height: 3px;
                    background: linear-gradient(90deg, var(--primary-color), transparent);
                    border-radius: 3px;
                }

        .order-table, .details-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-top: 25px;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.07), 0 0 0 1px rgba(0, 0, 0, 0.02);
            transition: all 0.3s ease;
        }

            .order-table:hover, .details-table:hover {
                box-shadow: 0 12px 30px rgba(0, 0, 0, 0.09), 0 0 0 1px rgba(0, 0, 0, 0.02);
            }

            .order-table th, .details-table th {
                background: #8cd057;
                color: white;
                padding: 16px 20px;
                text-align: left;
                font-weight: 600;
                position: relative;
            }

            .order-table td, .details-table td {
                padding: 16px 20px;
                border-bottom: 1px solid rgba(0, 0, 0, 0.04);
                transition: all 0.2s ease;
            }

            .order-table tr:nth-child(even), .details-table tr:nth-child(even) {
                background-color: rgba(0, 0, 0, 0.02);
            }

            .order-table tr:hover td, .details-table tr:hover td {
                background-color: rgba(var(--primary-rgb), 0.05);
            }

            .order-table tr:last-child td, .details-table tr:last-child td {
                border-bottom: none;
            }

        .btn-sm {
            padding: 9px 16px;
            font-size: 14px;
            border-radius: 8px;
            min-width: 80px;
            text-align: center;
        }

        .btn-info {
            background: #8cd057;
            color: white;
            box-shadow: 0 3px 10px rgba(var(--accent-rgb), 0.3);
        }

            .btn-info:hover {
                background: #028A0F;
                box-shadow: 0 5px 15px rgba(var(--accent-rgb), 0.4);
            }

        .order-details {
            margin-top: 40px;
            background-color: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.06), 0 0 0 1px rgba(0, 0, 0, 0.03);
            position: relative;
            overflow: hidden;
        }

            .order-details::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            }

            .order-details h4 {
                margin-bottom: 25px;
                color: var(--secondary-color);
                font-size: 1.5rem;
                font-weight: 600;
            }


        :root {
            --primary-rgb: 140, 208, 87; /* RGB values for primary color */
            --accent-rgb: 41, 128, 185; /* RGB values for accent color */
            --primary-color-dark: #70a344; /* Darker shade of primary */
            --accent-color-dark: #2171a1; /* Darker shade of accent */
        }

        /* Animation for form fields focus */
        .form-group:focus-within label {
            color: var(--primary-color);
            transform: translateX(5px);
        }

        /* Status badge for delivery status */
        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .status-delivered {
            background-color: rgba(var(--primary-rgb), 0.2);
            color: var(--primary-color-dark);
        }

        .status-pending {
            background-color: rgba(255, 193, 7, 0.2);
            color: #d39e00;
        }

        .status-processing {
            background-color: rgba(var(--accent-rgb), 0.2);
            color: var(--accent-color-dark);
        }

        /* Make order details feel more premium */
        .details-table th:first-child,
        .order-table th:first-child {
            border-top-left-radius: 8px;
        }

        .details-table th:last-child,
        .order-table th:last-child {
            border-top-right-radius: 8px;
        }

        /* Responsive design for smaller screens */
        @media (max-width: 768px) {
            .profile-info {
                grid-template-columns: 1fr;
            }

            .profile-header {
                font-size: 2.2rem;
            }

            .modal-content {
                width: 90%;
                margin: 15% auto;
                padding: 25px;
            }

            .btn {
                padding: 12px 20px;
            }

            .profile-actions {
                flex-direction: column;
            }

                .profile-actions .btn {
                    width: 100%;
                }

            .order-table, .details-table {
                display: block;
                overflow-x: auto;
            }
        }

        /* Styles to make scrollbars more attractive */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }

        ::-webkit-scrollbar-track {
            background: rgba(0, 0, 0, 0.03);
            border-radius: 4px;
        }

        ::-webkit-scrollbar-thumb {
            background: rgba(var(--primary-rgb), 0.3);
            border-radius: 4px;
        }

            ::-webkit-scrollbar-thumb:hover {
                background: rgba(var(--primary-rgb), 0.5);
            }

        /* Animation for initial page load */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .profile-section, .order-history {
            animation: fadeInUp 0.6s ease forwards;
        }

        .order-history {
            animation-delay: 0.2s;
        }
    </style>
    <script type="text/javascript">
        function closeModal(modalId) {
            // Trigger the postback with the modal ID as the event argument
            __doPostBack('<%= btnCloseModal.ClientID %>', modalId);
        }

    </script>
    <div class="profile-container">
        <h2 class="profile-header">My Profile</h2>

        <div class="profile-section">
            <div class="profile-info">
                <div class="profile-field">
                    <label>Full Name:</label>
                    <asp:Label ID="lblFullName" runat="server" CssClass="profile-value"></asp:Label>
                </div>
                <div class="profile-field">
                    <label>Email:</label>
                    <asp:Label ID="lblEmail" runat="server" CssClass="profile-value"></asp:Label>
                </div>
                <div class="profile-field">
                    <label>Phone Number:</label>
                    <asp:Label ID="lblPhoneNo" runat="server" CssClass="profile-value"></asp:Label>
                </div>
                <div class="profile-actions">
                    <asp:Button ID="btnEditProfile" runat="server" Text="Edit Profile" CssClass="btn btn-primary" OnClick="btnEditProfile_Click" />
                    <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" CssClass="btn btn-secondary" OnClick="btnChangePassword_Click" />
                </div>
            </div>
        </div>

        <!-- Add a hidden button to handle the postback from JavaScript -->
        <asp:Button ID="btnCloseModal" runat="server" Style="display: none;" OnClick="btnCloseModal_Click" />

        <!-- Edit Profile Modal -->
        <div id="editProfileModal" class="modal" runat="server" visible="false">
            <div class="modal-content">
                <span class="close" onclick="closeModal('<%= editProfileModal.ClientID %>')">&times;</span>
                <h3>Edit Profile</h3>
                <div class="form-group">
                    <label>Full Name:</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Phone Number:</label>
                    <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Email:</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                </div>
                <asp:Button ID="btnSaveProfile" runat="server" Text="Save Changes" CssClass="btn btn-primary" OnClick="btnSaveProfile_Click" />
            </div>
        </div>

        <!-- Change Password Modal -->
        <div id="changePasswordModal" class="modal" runat="server" visible="false">
            <div class="modal-content">
                <span class="close" onclick="closeModal('<%= changePasswordModal.ClientID %>')">&times;</span>
                <h3>Change Password</h3>
                <div class="form-group">
                    <label>Current Password:</label>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="toggleCurrentPassword" onclick="togglePassword('txtCurrentPassword', 'togglePassword')"></i>
                </div>
                <div class="form-group">
                    <label>New Password:</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="toggleNewPassword" onclick="togglePassword('txtNewPassword', 'togglePassword')"></i>
                </div>
                <div class="form-group">
                    <label>Confirm New Password:</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                    <i class="fas fa-eye-slash toggle-password" id="toggleConfirmPassword" onclick="togglePassword('txtConfirmPassword', 'togglePassword')"></i>
                </div>
                <asp:Button ID="btnSavePassword" runat="server" Text="Update Password" CssClass="btn btn-primary" OnClick="btnSavePassword_Click" />
            </div>
        </div>
    </div>
</asp:Content>
