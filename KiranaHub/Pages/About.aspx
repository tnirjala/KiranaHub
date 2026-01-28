<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="KiranaHub.Pages.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        :root {
            --primary-color: #28a745;
            --primary-light: #8cd057;
            --primary-dark: #1b5e20;
            --secondary-color: #028A0F;
            --background-light: #f8f9fa;
            --text-dark: #2c3e50;
            --text-light: #666;
            --accent-color: #3498db;
            --transition-speed: 0.3s;
            --section-spacing: 80px;
            --section-spacing-mobile: 50px;
            --content-padding: 40px;
            --content-padding-mobile: 20px;
            --container-max-width: 1200px;
        }

        
        .about-container {
            font-family: 'Poppins', sans-serif;
            color: var(--text-dark);
            line-height: 1.8;
            max-width: var(--container-max-width);
            margin: 0 auto;
            padding: 40px 20px; 
            width: 100%;
            box-sizing: border-box;
        }

        /* Hero Section */
        .hero-section {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between; 
            gap: 30px; 
            margin-bottom: var(--section-spacing);
            padding: 0 5px; 
        }

        .hero-text {
            flex: 1;
            min-width: 300px;
            max-width: 600px; 
            padding-bottom: 20px;
        }

        .hero-section h1 {
            font-size: 2.8rem;
            color: var(--primary-color);
            margin-bottom: 30px;
            font-weight: 600;
            position: relative;
            line-height: 1.3;
        }

            .hero-section h1::after {
                content: '';
                position: absolute;
                left: 0;
                bottom: -15px;
                width: 80px;
                height: 4px;
                background: var(--primary-color);
                border-radius: 2px;
            }

        .hero-section p {
            font-size: 1.1rem;
            margin-bottom: 25px;
            max-width: 100%;
            color: var(--text-light);
        }

        /* Image Grid for Crafting Section */
        .image-grid {
            flex: 1;
            min-width: 300px;
            max-width: 500px; 
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            grid-template-rows: repeat(2, 1fr);
            gap: 15px;
            height: 400px;
            margin: 0 auto; 
        }

        .grid-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all var(--transition-speed) ease;
        }

            .grid-img:nth-child(1) {
                transform: rotate(-2deg); 
            }

            .grid-img:nth-child(2) {
                transform: translateY(5px) rotate(2deg);
            }

            .grid-img:nth-child(3) {
                transform: translateY(-5px) rotate(1deg); 
            }

            .grid-img:nth-child(4) {
                transform: rotate(-1deg); 
            }

            .grid-img:hover {
                transform: scale(1.05) rotate(0);
                z-index: 10;
                box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            }

        /* Stats Section */
        .stats-section {
            margin: var(--section-spacing) auto;
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: space-between;
            background: linear-gradient(135deg, var(--background-light), #e9ecef);
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            max-width: calc(var(--container-max-width) - 40px);
        }

        .stat-item {
            flex: 1;
            min-width: 130px;
            text-align: center;
            padding: 20px 15px;
            position: relative;
            overflow: hidden;
        }

            .stat-item::before {
                content: '';
                position: absolute;
                bottom: 0;
                left: 50%;
                transform: translateX(-50%);
                width: 0;
                height: 3px;
                background: var(--primary-color);
                transition: width var(--transition-speed) ease;
            }

            .stat-item:hover::before {
                width: 80%;
            }

        .stat-number {
            font-size: 2.8rem;
            font-weight: bold;
            color: var(--primary-color);
            margin-bottom: 10px; 
            line-height: 1;
            position: relative;
            display: inline-block;
        }

            .stat-number::after {
                content: '+';
                font-size: 1.6rem; 
                position: absolute;
                top: 5px;
                right: -15px;
            }

        .stat-label {
            font-size: 1rem;
            color: var(--text-light);
            line-height: 1.4;
            font-weight: 500;
        }

        /* Values Section */
        .values-section {
            margin-bottom: var(--section-spacing);
            text-align: center;
            padding: 50px 20px;
            background: #f9f9f9;
            border-radius: 15px;
            max-width: var(--container-max-width);
            margin-left: auto;
            margin-right: auto;
        }

            .values-section h2 {
                font-size: 2.4rem;
                color: var(--primary-color);
                margin-bottom: 40px;
                position: relative;
                display: inline-block;
            }

                .values-section h2::after {
                    content: '';
                    position: absolute;
                    left: 50%;
                    bottom: -15px;
                    width: 60px;
                    height: 3px;
                    background: var(--primary-color);
                    transform: translateX(-50%);
                    border-radius: 2px;
                }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            padding: 0 10px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .value-card {
            background: #fff;
            padding: 35px 25px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            transition: transform 0.4s ease, box-shadow 0.4s ease;
            position: relative;
            z-index: 1;
            overflow: hidden;
            margin-bottom: 15px;
        }

            .value-card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 0;
                background: linear-gradient(to bottom, rgba(40, 167, 69, 0.1), transparent);
                transition: height 0.4s ease;
                z-index: -1;
            }

            .value-card:hover {
                transform: translateY(-10px);
                box-shadow: 0 12px 30px rgba(0,0,0,0.12);
            }

                .value-card:hover::before {
                    height: 100%;
                }

        .value-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            color: var(--primary-color);
            display: inline-block;
            padding: 15px;
            background: rgba(40, 167, 69, 0.1);
            border-radius: 50%;
            transition: transform var(--transition-speed) ease;
        }

        .value-card:hover .value-icon {
            transform: scale(1.1);
        }

        .value-card h3 {
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 15px;
            transition: color var(--transition-speed) ease;
        }

        .value-card:hover h3 {
            color: var(--primary-color);
        }

        .value-card p {
            color: var(--text-light);
            font-size: 1rem;
            line-height: 1.7;
        }

        /* Team Section */
        .team-section {
            margin-bottom: var(--section-spacing);
            padding: 0 20px;
            max-width: var(--container-max-width);
            margin-left: auto;
            margin-right: auto;
        }

            .team-section h2 {
                font-size: 2.4rem;
                color: var(--primary-color);
                text-align: center;
                margin-bottom: 40px;
                position: relative;
                display: inline-block;
                left: 50%;
                transform: translateX(-50%);
            }

                .team-section h2::after {
                    content: '';
                    position: absolute;
                    left: 50%;
                    bottom: -15px;
                    width: 60px;
                    height: 3px;
                    background: var(--primary-color);
                    transform: translateX(-50%);
                    border-radius: 2px;
                }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            max-width: 1100px;
            margin: 0 auto;
        }

        .team-member {
            background: #fff;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
            transition: transform 0.4s ease;
            position: relative;
            margin-bottom: 15px;
        }

            .team-member::before {
                content: '';
                position: absolute;
                bottom: 0;
                left: 0;
                width: 100%;
                height: 5px;
                background: var(--primary-color);
                transform: scaleX(0);
                transition: transform 0.4s ease;
                transform-origin: right;
            }

            .team-member:hover {
                transform: translateY(-10px);
            }

                .team-member:hover::before {
                    transform: scaleX(1);
                    transform-origin: left;
                }

        .team-img {
            width: 100%;
            height: 280px;
            object-fit: cover;
            border-bottom: 4px solid var(--primary-color);
            transition: transform 0.5s ease;
        }

        .team-member:hover .team-img {
            transform: scale(1.05);
        }

        .team-info {
            padding: 25px 20px;
            text-align: center;
        }

            .team-info h3 {
                font-size: 1.4rem;
                margin-bottom: 8px;
                color: #333;
                transition: color var(--transition-speed) ease;
            }

        .team-member:hover .team-info h3 {
            color: var(--primary-color);
        }

        .team-info p {
            color: var(--text-light);
            font-style: italic;
            font-size: 1rem;
        }

        /* Contact Section */
        .contact-section {
            margin: var(--section-spacing) auto;
            background: linear-gradient(135deg, var(--background-light), #e9ecef);
            padding: 60px 40px;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
            max-width: calc(var(--container-max-width) - 40px);
        }

            .contact-section::before {
                content: '';
                position: absolute;
                top: -50px;
                right: -50px;
                width: 200px;
                height: 200px;
                border-radius: 50%;
                background: rgba(40, 167, 69, 0.1);
                z-index: 0;
            }

            .contact-section h2 {
                font-size: 2.4rem;
                color: var(--primary-color);
                text-align: center;
                margin-bottom: 40px;
                position: relative;
                z-index: 1;
            }

                .contact-section h2::after {
                    content: '';
                    position: absolute;
                    left: 50%;
                    bottom: -15px;
                    width: 80px;
                    height: 4px;
                    background: var(--primary-color);
                    transform: translateX(-50%);
                    border-radius: 2px;
                }

        .contact-container {
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
            position: relative;
            z-index: 1;
        }

        .contact-info {
            flex: 1;
            min-width: 280px;
        }

        .contact-form {
            flex: 2;
            min-width: 280px;
        }

        .contact-info-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 30px;
            transition: transform var(--transition-speed) ease;
        }

            .contact-info-item:hover {
                transform: translateX(10px);
            }

        .contact-icon {
            font-size: 1.6rem;
            color: var(--primary-color);
            margin-right: 15px;
            padding: 10px;
            background: white;
            border-radius: 50%;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }

        .contact-details h3 {
            font-size: 1.2rem;
            margin-bottom: 6px;
        }

        .contact-details p {
            color: var(--text-light);
            line-height: 1.6;
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-control {
            width: 100%;
            padding: 14px;
            border: 1px solid #ddd;
            border-radius: 10px;
            font-size: 1rem;
            transition: all var(--transition-speed) ease;
            font-family: 'Poppins', sans-serif;
        }

            .form-control:focus {
                border-color: var(--primary-color);
                box-shadow: 0 0 0 3px rgba(40, 167, 69, 0.2);
                outline: none;
            }

        textarea.form-control {
            min-height: 150px;
            resize: vertical;
        }

        .btn-submit {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 14px 30px;
            font-size: 1rem;
            border-radius: 10px;
            cursor: pointer;
            transition: all var(--transition-speed) ease;
            font-weight: 600;
            letter-spacing: 1px;
            display: inline-block;
        }

            .btn-submit:hover {
                background: var(--primary-dark);
                transform: translateY(-3px);
                box-shadow: 0 5px 15px rgba(33, 136, 56, 0.3);
            }

        /* FAQ Section */
        .faq-section {
            margin-bottom: var(--section-spacing);
            padding: 0 20px;
            max-width: var(--container-max-width);
            margin-left: auto;
            margin-right: auto;
        }

            .faq-section h2 {
                font-size: 2.4rem;
                color: var(--primary-color);
                text-align: center;
                margin-bottom: 40px;
                position: relative;
                display: inline-block;
                left: 50%;
                transform: translateX(-50%);
            }

                .faq-section h2::after {
                    content: '';
                    position: absolute;
                    left: 50%;
                    bottom: -15px;
                    width: 60px;
                    height: 3px;
                    background: var(--primary-color);
                    transform: translateX(-50%);
                    border-radius: 2px;
                }

        .faq-item {
            margin-bottom: 20px;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            transition: transform 0.3s ease;
            max-width: 1000px;
            margin-left: auto;
            margin-right: auto;
        }

            .faq-item:hover {
                transform: translateY(-5px);
            }

        .faq-question {
            padding: 20px 25px;
            background: var(--primary-color);
            color: white;
            font-size: 1.2rem;
            font-weight: 500;
            cursor: pointer;
            position: relative;
            transition: all var(--transition-speed) ease;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .faq-question:hover {
                background: var(--primary-dark);
            }

            .faq-question::after {
                content: '+';
                font-size: 1.6rem;
                transition: transform var(--transition-speed) ease;
            }

            .faq-question.active::after {
                content: '-';
                transform: rotate(180deg);
            }

        .faq-answer {
            padding: 0;
            max-height: 0;
            overflow: hidden;
            transition: all 0.5s ease;
            background: #fff;
        }

            .faq-answer p {
                padding: 25px;
                margin: 0;
                font-size: 1rem;
                line-height: 1.7;
                color: #555;
            }

        .faq-item.active .faq-answer {
            max-height: 500px;
        }

        /* Animation for stats */
        @keyframes countUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .stat-item {
            animation: countUp 0.8s ease forwards;
            opacity: 0;
        }

            .stat-item:nth-child(1) {
                animation-delay: 0.1s;
            }

            .stat-item:nth-child(2) {
                animation-delay: 0.3s;
            }

            .stat-item:nth-child(3) {
                animation-delay: 0.5s;
            }

            .stat-item:nth-child(4) {
                animation-delay: 0.7s;
            }

        /* Added animation for value cards */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .value-card {
            animation: fadeInUp 0.8s ease forwards;
            opacity: 0;
        }

            .value-card:nth-child(1) {
                animation-delay: 0.2s;
            }

            .value-card:nth-child(2) {
                animation-delay: 0.4s;
            }

            .value-card:nth-child(3) {
                animation-delay: 0.6s;
            }

        /* Improved Responsive Design */
        @media (max-width: 1200px) {
            :root {
                --section-spacing: 70px;
                --container-max-width: 95%;
            }

            .hero-section h1 {
                font-size: 2.6rem;
            }
        }

        @media (max-width: 992px) {
            :root {
                --section-spacing: 60px;
            }

            .hero-section h1 {
                font-size: 2.4rem;
            }

            .hero-section p {
                font-size: 1rem;
            }

            .contact-section {
                padding: 50px 30px;
            }

            .image-grid {
                height: 350px;
            }
        }

        @media (max-width: 768px) {
            :root {
                --section-spacing: 50px;
                --content-padding: 15px;
            }

            .about-container {
                padding: 30px 15px;
            }

            .hero-section {
                flex-direction: column;
                align-items: center;
                margin-bottom: var(--section-spacing-mobile);
                text-align: center;
            }

                .hero-section h1 {
                    font-size: 2.2rem;
                }

                    .hero-section h1::after {
                        left: 50%;
                        transform: translateX(-50%);
                    }

            .hero-text {
                max-width: 100%;
            }

            .image-grid {
                height: 300px;
                max-width: 100%;
            }

            .stat-item {
                min-width: 45%;
                padding: 15px 10px;
            }

            .stat-number {
                font-size: 2.3rem;
            }

            .stat-label {
                font-size: 0.9rem;
            }

            .values-grid {
                grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                gap: 20px;
            }

            .team-grid {
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 25px;
            }

            .contact-container {
                flex-direction: column;
                gap: 30px;
            }

            .contact-section {
                padding: 40px 25px;
            }

            .contact-info-item {
                margin-bottom: 20px;
            }
        }

        @media (max-width: 576px) {
            :root {
                --section-spacing: 40px;
                --content-padding: 10px;
            }

            .about-container {
                padding: 20px 10px;
            }

            .hero-section h1 {
                font-size: 1.8rem;
            }

            .hero-section p {
                font-size: 0.95rem;
            }

            .image-grid {
                grid-template-columns: 1fr 1fr;
                grid-template-rows: 1fr 1fr;
                height: 250px;
                gap: 10px;
            }

            .stats-section {
                padding: 30px 20px;
            }

            .stat-item {
                min-width: 100%;
                margin-bottom: 15px;
            }

            .stat-number {
                font-size: 2rem;
            }

            .values-section {
                padding: 40px 15px;
            }

            .value-card {
                padding: 25px 15px;
            }

            .team-section {
                padding: 0 10px;
            }

            .team-img {
                height: 220px;
            }

            .contact-section {
                padding: 35px 15px;
            }

            .faq-question {
                padding: 15px 20px;
                font-size: 1.1rem;
            }

            .faq-answer p {
                padding: 20px 15px;
            }

            .form-control {
                padding: 12px;
            }

            .btn-submit {
                padding: 12px 25px;
                width: 100%; /* Make button full width on mobile */
            }
        }

        /* Added for better mobile experience */
        @media (max-width: 400px) {
            .hero-section h1 {
                font-size: 1.6rem;
            }

            .image-grid {
                height: 220px;
            }

            .stat-number {
                font-size: 1.8rem;
            }

            .contact-icon {
                font-size: 1.4rem;
                padding: 8px;
            }

            .contact-details h3 {
                font-size: 1.1rem;
            }

            .contact-details p {
                font-size: 0.9rem;
            }
        }
    </style>

    <div class="about-container">


        <!-- Hero Section -->
        <section class="hero-section">
            <div class="hero-text">
                <h1>Crafting Excellence Together</h1>
                <p>At KiranaHub we believe in the power of collaboration to achieve outstanding results. With a team of skilled professionals and a commitment to quality, we work hand-in-hand with our customers to bring convenience to their daily lives.</p>
                <p>At KiranaHub we are committed to revolutionizing the grocery shopping experience with innovative, sustainable, and cost-effective solutions. With a proven track record of delivering exceptional service, we combine technology, expertise, and customer-centric approaches to make grocery shopping effortless.</p>
            </div>

            <!-- Image Grid - Added for visual appeal -->
            <div class="image-grid">
                <img src="/Assets/Images/Vegetables.jpg" alt="Fresh produce" class="grid-img" />
                <img src="/Assets/Images/grocery-banner.jpg" alt="Delivery service" class="grid-img" />
                <img src="/Assets/Images/AboutUs.jpg" alt="Happy customer" class="grid-img" />
                <img src="/Assets/Images/Fruits.jpg" alt="Sustainable packaging" class="grid-img" />
            </div>
        </section>

        <!-- Stats Section -->
        <section class="stats-section">
            <div class="stat-item">
                <div class="stat-number">150</div>
                <div class="stat-label">
                    Complete<br>
                    Projects
                </div>
            </div>
            <div class="stat-item">
                <div class="stat-number">100</div>
                <div class="stat-label">
                    Team<br>
                    Members
                </div>
            </div>
            <div class="stat-item">
                <div class="stat-number">200</div>
                <div class="stat-label">
                    Client<br>
                    Reviews
                </div>
            </div>
            <div class="stat-item">
                <div class="stat-number">30</div>
                <div class="stat-label">
                    Winning<br>
                    Awards
                </div>
            </div>
        </section>
    </div>

    <!-- Values Section -->
    <section class="values-section">
        <h2>Our Values</h2>
        <div class="values-grid">
            <div class="value-card">
                <div class="value-icon">🌱</div>
                <h3>Freshness Guaranteed</h3>
                <p>We deliver only the freshest produce, with strict quality checks at every step from farm to your door.</p>
            </div>
            <div class="value-card">
                <div class="value-icon">🚚</div>
                <h3>Fast Delivery</h3>
                <p>Get your groceries in as little as 2 hours with our efficient delivery network and smart logistics.</p>
            </div>
            <div class="value-card">
                <div class="value-icon">💚</div>
                <h3>Sustainability</h3>
                <p>We're committed to eco-friendly practices, from biodegradable packaging to supporting local growers.</p>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <h2>Meet Our Team</h2>
        <div class="team-grid">
            <asp:Repeater ID="rptTeam" runat="server">
                <ItemTemplate>
                    <div class="team-member">
                        <asp:Image ID="imgMember" runat="server"
                            ImageUrl='<%# Eval("ImageUrl") %>'
                            AlternateText='<%# Eval("Name") %>'
                            CssClass="team-img" />
                        <div class="team-info">
                            <h3><%# Eval("Name") %></h3>
                            <p><%# Eval("Position") %></p>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <!-- Contact Section - NEW -->
    <section id="contact" class="contact-section">
        <h2>Contact Us</h2>
        <div class="contact-container">
            <div class="contact-info">
                <div class="contact-info-item">
                    <div class="contact-icon">📍</div>
                    <div class="contact-details">
                        <h3>Our Location</h3>
                        <p>
                            123 Grocery Lane, Market District<br>
                            Kathmandu, Nepal
                        </p>
                    </div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-icon">📞</div>
                    <div class="contact-details">
                        <h3>Call Us</h3>
                        <p>
                            +977 98111111110<br>
                            +977 9833333333
                        </p>
                    </div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-icon">✉️</div>
                    <div class="contact-details">
                        <h3>Email Us</h3>
                        <p>
                            info@kiranahub.com<br>
                            support@kiranahub.com
                        </p>
                    </div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-icon">🕒</div>
                    <div class="contact-details">
                        <h3>Working Hours</h3>
                        <p>
                            Monday-Saturday: 9:00 AM - 8:00 PM<br>
                            Sunday: 10:00 AM - 6:00 PM
                        </p>
                    </div>
                </div>
            </div>
            <div class="contact-form">
                <div class="form-group">
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your Name" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Your Email" TextMode="Email" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Your Phone Number"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Subject"></asp:TextBox>
                </div>
                <div class="form-group">
                    <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" placeholder="Your Message" TextMode="MultiLine" Rows="5" required></asp:TextBox>

                </div>
    </section>

    <!-- FAQ Section -->
    <section id="faqs" class="faq-section">
        <h2>Frequently Asked Questions</h2>
        <asp:Repeater ID="rptFaqs" runat="server">
            <ItemTemplate>
                <div class="faq-item">
                    <div class="faq-question"><%# Eval("Question") %></div>
                    <div class="faq-answer">
                        <p><%# Eval("Answer") %></p>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </section>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            // FAQ Toggle
            const faqQuestions = document.querySelectorAll('.faq-question');

            faqQuestions.forEach(question => {
                question.addEventListener('click', () => {
                    const faqItem = question.parentElement;
                    faqItem.classList.toggle('active');

                    // Close other open FAQs
                    faqQuestions.forEach(q => {
                        if (q !== question && q.parentElement.classList.contains('active')) {
                            q.parentElement.classList.remove('active');
                        }
                    });
                });
            });

            // Animation for image grid
            const gridImages = document.querySelectorAll('.grid-img');
            gridImages.forEach((img, index) => {
                img.style.animationDelay = `${index * 0.2}s`;
                img.style.animation = 'fadeIn 0.8s ease forwards';
            });

            // Add this style at runtime
            const style = document.createElement('style');
            style.innerHTML = `
                @keyframes fadeIn {
                    from { opacity: 0; transform: translateY(20px); }
                    to { opacity: 1; transform: translateY(0); }
                }
                .grid-img {
                    opacity: 0;
                }
            `;
            document.head.appendChild(style);
        });
    </script>
</asp:Content>
