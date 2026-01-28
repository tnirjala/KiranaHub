<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="KiranaHub.Pages.Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="Maincontent" runat="server">
    <link rel="stylesheet" href="/assets/css/Site.css?v=<%= DateTime.Now.Ticks %>" type="text/css" />
    <!-- Toastr CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/css/toastr.min.css" rel="stylesheet" />

    <!-- Toastr JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/toastr.js/latest/js/toastr.min.js"></script>
    <section class="hero-section">
        <div class="hero-image-container">
            <img src="/Assets/Images/hero-image.jpg" alt="Fresh local groceries" class="hero-image" />
            <div class="hero-overlay"></div>
            <div class="hero-content">
                <div class="hero-text">
                    <h1>Fresh & Local</h1>
                    <h2>Delivered to Your Doorstep</h2>
                    <h2>in Just One Click!</h2>
                </div>
                <div id="shopSection" runat="server">
                    <div class="shop-btn-container">
                        <asp:Button ID="btnShop" runat="server" Text="SHOP NOW" CssClass="btn-shop" PostBackUrl="Products.aspx" />
                    </div>
                </div>
            </div>
        </div>
        <div class="features-section">
            <div class="feature-container">
                <!-- Feature 1 -->
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-truck-fast"></i>
                    </div>
                    <div class="feature-content">
                        <h3>Fast Delivery To Home</h3>
                        <p>Get your Product in less than 1 hour</p>
                    </div>
                </div>

                <!-- Feature 2 -->
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-mouse-pointer"></i>
                    </div>
                    <div class="feature-content">
                        <h3>Choose, Click, Order</h3>
                        <p>Get your Product in less than 1 hour</p>
                    </div>
                </div>

                <!-- Feature 3 -->
                <div class="feature-box">
                    <div class="feature-icon">
                        <i class="fas fa-map-location-dot"></i>
                    </div>
                    <div class="feature-content">
                        <h3>Track Your Order</h3>
                        <p>Get your Product in less than 1 hour</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Categories Section -->
        <div class="categories-container">
            <h3 class="section-title">Our Product Categories</h3>
            <div class="categories-grid">
                <asp:Repeater ID="rptrCategories" runat="server">
                    <ItemTemplate>
                        <div class="category-card">
                            <a href='<%# "Products.aspx?category=" + Eval("CategoryID") %>'>
                                <div class="category-image">
                                    <asp:Image ID="imgCategory" runat="server" ImageUrl='<%# Eval("ImagePath") %>'
                                        AlternateText='<%# Eval("CategoryName") %>' CssClass="img-responsive" />
                                </div>
                                <div class="category-info">
                                    <h4 class="category-name"><%# Eval("CategoryName") %></h4>
                                    <span class="product-count"><%# Eval("ProductCount") %> products</span>
                                </div>
                            </a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <!-- About Us Section -->
        <div class="grocery-banner">
            <img src="/Assets/Images/grocery-banner.jpg" alt="Fresh Grocery Selection">
            <div class="grocery-content">
                <h2>Best quality grocery delivered with care.</h2>
                <p>We bring you the freshest, handpicked groceries straight from trusted suppliers—because you deserve only the best. Experience premium quality with every order!.</p>
                <ul>
                    <li>Only top-quality, handpicked groceries.</li>
                    <li>Enjoy premium quality at best price.</li>
                    <li>Easy, hassle-free shopping from anywhere!</li>
                </ul>
                <a href="About.aspx" class="btn-shop">Read More</a>
            </div>
        </div>

        <!-- Featured Products Section -->
        <section class="featured-products mt-4">
            <div class="container">
                <h2 class="section-title">Featured Products</h2>

                <!-- Products Grid - 2x4 Format -->
                <div class="row product-grid">
                    <asp:Repeater ID="rptFeaturedProducts" runat="server">
                        <ItemTemplate>
                            <div class="col-md-3 col-sm-6 mb-4">
                                <div class="product-card">
                                    <div class="product-image">
                                        <img src='<%# ResolveUrl(Eval("ImagePath").ToString()) %>' alt='<%# Eval("ProductName") %>' />
                                        <span class="stock-status <%# GetStockStatusClass(Convert.ToInt32(Eval("StockQuantity"))) %>">
                                            <%# Convert.ToInt32(Eval("StockQuantity")) <= 0 ? "Out of Stock" : Convert.ToInt32(Eval("StockQuantity")) <= 10 ? "Low Stock" : "In Stock" %>
                                        </span>
                                    </div>


                                    <div class="product-info">
                                        <h3 class="product-name"><%# Eval("ProductName") %></h3>
                                        <p class="product-category"><%# Eval("CategoryName") %></p>
                                        <p class="product-price">₹<%# Eval("Price", "{0:N2}") %></p>

                                        <div class="product-actions">
                                            <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn btn-add-cart"
                                                CommandName="AddToCart" CommandArgument='<%# Eval("ProductID") %>' OnClick="AddToCart_Click" />
                                            <asp:Button ID="btnShopNow" runat="server" Text="Order Now" CssClass="btn btn-shop-now"
                                                CommandName="ShopNow" CommandArgument='<%# Eval("ProductID") %>' OnClick="ShopNow_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- Show More Button -->
                <div class="show-more-container">
                    <asp:Button ID="btnShowMore" runat="server" Text="Show More" CssClass="btn btn-show-more" OnClick="ShowMore_Click" />
                </div>
            </div>
        </section>


        <!-- Testimonials Section -->
        <section class="testimonials-section">
            <div class="container">
                <h2 class="section-title">What Our Customers Say</h2>

                <div class="testimonials-wrapper">
                    <div class="testimonial-carousel">
                        <!-- Testimonial 1 -->
                        <div class="testimonial-item">
                            <div class="testimonial-content">
                                <div class="quote-icon">
                                    <svg width="40" height="40" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M10 11H6C5.46957 11 4.96086 10.7893 4.58579 10.4142C4.21071 10.0391 4 9.53043 4 9V7C4 6.46957 4.21071 5.96086 4.58579 5.58579C4.96086 5.21071 5.46957 5 6 5H8C8.53043 5 9.03914 5.21071 9.41421 5.58579C9.78929 5.96086 10 6.46957 10 7V15C10 16.0609 9.57857 17.0783 8.82843 17.8284C8.07828 18.5786 7.06087 19 6 19H5" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M20 11H16C15.4696 11 14.9609 10.7893 14.5858 10.4142C14.2107 10.0391 14 9.53043 14 9V7C14 6.46957 14.2107 5.96086 14.5858 5.58579C14.9609 5.21071 15.4696 5 16 5H18C18.5304 5 19.0391 5.21071 19.4142 5.58579C19.7893 5.96086 20 6.46957 20 7V15C20 16.0609 19.5786 17.0783 18.8284 17.8284C18.0783 18.5786 17.0609 19 16 19H15" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </div>
                                <p>The quality of products I've received has been consistently excellent. Their customer service team went above and beyond to help me with my special order. Highly recommend!</p>
                                <div class="testimonial-rating">
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                </div>
                            </div>
                            <div class="testimonial-author">
                                <div class="author-image">
                                    <img src="/Assets/Images/Nirjala.jpg" alt="customer1">
                                </div>
                                <div class="author-info">
                                    <h4>Sarah Thapa</h4>
                                    <p>Loyal Customer</p>
                                </div>
                            </div>
                        </div>

                        <!-- Testimonial 2 -->
                        <div class="testimonial-item">
                            <div class="testimonial-content">
                                <div class="quote-icon">
                                    <svg width="40" height="40" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M10 11H6C5.46957 11 4.96086 10.7893 4.58579 10.4142C4.21071 10.0391 4 9.53043 4 9V7C4 6.46957 4.21071 5.96086 4.58579 5.58579C4.96086 5.21071 5.46957 5 6 5H8C8.53043 5 9.03914 5.21071 9.41421 5.58579C9.78929 5.96086 10 6.46957 10 7V15C10 16.0609 9.57857 17.0783 8.82843 17.8284C8.07828 18.5786 7.06087 19 6 19H5" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M20 11H16C15.4696 11 14.9609 10.7893 14.5858 10.4142C14.2107 10.0391 14 9.53043 14 9V7C14 6.46957 14.2107 5.96086 14.5858 5.58579C14.9609 5.21071 15.4696 5 16 5H18C18.5304 5 19.0391 5.21071 19.4142 5.58579C19.7893 5.96086 20 6.46957 20 7V15C20 16.0609 19.5786 17.0783 18.8284 17.8284C18.0783 18.5786 17.0609 19 16 19H15" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </div>
                                <p>I've been shopping here for over a year now, and I'm consistently impressed by the fresh produce and friendly staff. The online ordering system is also very convenient!</p>
                                <div class="testimonial-rating">
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                </div>
                            </div>
                            <div class="testimonial-author">
                                <div class="author-image">
                                    <img src="/Assets/Images/Nirjala.jpg" alt="Customer2">
                                </div>
                                <div class="author-info">
                                    <h4>Ritik Bajoria</h4>
                                    <p>Regular Shopper</p>
                                </div>
                            </div>
                        </div>

                        <!-- Testimonial 3 -->
                        <div class="testimonial-item">
                            <div class="testimonial-content">
                                <div class="quote-icon">
                                    <svg width="40" height="40" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                                        <path d="M10 11H6C5.46957 11 4.96086 10.7893 4.58579 10.4142C4.21071 10.0391 4 9.53043 4 9V7C4 6.46957 4.21071 5.96086 4.58579 5.58579C4.96086 5.21071 5.46957 5 6 5H8C8.53043 5 9.03914 5.21071 9.41421 5.58579C9.78929 5.96086 10 6.46957 10 7V15C10 16.0609 9.57857 17.0783 8.82843 17.8284C8.07828 18.5786 7.06087 19 6 19H5" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                        <path d="M20 11H16C15.4696 11 14.9609 10.7893 14.5858 10.4142C14.2107 10.0391 14 9.53043 14 9V7C14 6.46957 14.2107 5.96086 14.5858 5.58579C14.9609 5.21071 15.4696 5 16 5H18C18.5304 5 19.0391 5.21071 19.4142 5.58579C19.7893 5.96086 20 6.46957 20 7V15C20 16.0609 19.5786 17.0783 18.8284 17.8284C18.0783 18.5786 17.0609 19 16 19H15" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
                                    </svg>
                                </div>
                                <p>The organic selection here is amazing! I appreciate how transparent they are about where their products come from. My family has noticed a difference in quality compared to other stores.</p>
                                <div class="testimonial-rating">
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                    <span class="star">★</span>
                                </div>
                            </div>
                            <div class="testimonial-author">
                                <div class="author-image">
                                    <img src="/Assets/Images/Nirjala.jpg" alt="customer3">
                                </div>
                                <div class="author-info">
                                    <h4>Salina Magar</h4>
                                    <p>Health Enthusiast</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="testimonial-nav">
                        <span class="nav-dot active"></span>
                        <span class="nav-dot"></span>
                        <span class="nav-dot"></span>
                    </div>
                </div>
            </div>
        </section>

        <!-- Add Font Awesome for icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </section>




</asp:Content>
