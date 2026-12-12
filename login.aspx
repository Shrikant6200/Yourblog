<%@ Page Language="C#" Title="Login - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Web.Configuration" %>
                <%@ Import Namespace="System.Web.Security" %>

                    <!DOCTYPE html>
                    <html xmlns="http://www.w3.org/1999/xhtml">

                    <head runat="server">
                        <meta charset="utf-8" />
                        <meta name="viewport" content="width=device-width, initial-scale=1" />
                        <title>Login - YourBlogs</title>
                        <!-- Bootstrap 5 CSS -->
                        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                            rel="stylesheet" />
                        <!-- FontAwesome -->
                        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
                            rel="stylesheet" />
                        <!-- Google Fonts -->
                        <link
                            href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap"
                            rel="stylesheet">

                        <style>
                            body {
                                font-family: 'Plus Jakarta Sans', sans-serif;
                                background-color: #0f172a;
                                color: #ffffff;
                                min-height: 100vh;
                                overflow-x: hidden;
                                background: linear-gradient(-45deg, #020617, #1e1b4b, #0f172a, #1e293b);
                                background-size: 400% 400%;
                                animation: gradientBG 15s ease infinite;
                            }

                            .text-muted {
                                color: #94a3b8 !important;
                                /* Brighter slate for better contrast */
                            }

                            @keyframes gradientBG {
                                0% {
                                    background-position: 0% 50%;
                                }

                                50% {
                                    background-position: 100% 50%;
                                }

                                100% {
                                    background-position: 0% 50%;
                                }
                            }

                            /* Animations */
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

                            @keyframes fadeInLeft {
                                from {
                                    opacity: 0;
                                    transform: translateX(-30px);
                                }

                                to {
                                    opacity: 1;
                                    transform: translateX(0);
                                }
                            }

                            @keyframes fadeIn {
                                from {
                                    opacity: 0;
                                }

                                to {
                                    opacity: 1;
                                }
                            }

                            @keyframes float {

                                0%,
                                100% {
                                    transform: translateY(0);
                                }

                                50% {
                                    transform: translateY(-10px);
                                }
                            }

                            .main-container {
                                height: 100vh;
                                width: 100vw;
                                display: flex;
                            }

                            /* Left Split - Hero Section */
                            .hero-section {
                                background: transparent;
                                padding: 4rem;
                                display: flex;
                                flex-direction: column;
                                justify-content: center;
                                position: relative;
                                animation: fadeInLeft 1s ease-out;
                            }

                            .hero-content {
                                max-width: 600px;
                                margin: 0 auto;
                            }

                            .brand-logo {
                                position: absolute;
                                top: 2rem;
                                left: 2rem;
                                font-size: 1.5rem;
                                font-weight: 700;
                                color: white;
                                text-decoration: none;
                                display: flex;
                                align-items: center;
                                animation: fadeIn 1s ease-out, float 6s ease-in-out infinite;
                            }

                            .top-nav {
                                position: absolute;
                                top: 2rem;
                                right: 2rem;
                                display: flex;
                                gap: 1.5rem;
                                align-items: center;
                                animation: fadeIn 1s ease-out 0.5s backwards;
                            }

                            .nav-link {
                                color: white;
                                text-decoration: none;
                                font-weight: 600;
                                transition: color 0.3s ease;
                            }

                            .nav-link:hover {
                                color: #818cf8;
                            }

                            .btn-get-started {
                                background-color: #6366f1;
                                color: white;
                                padding: 0.5rem 1.5rem;
                                border-radius: 8px;
                                text-decoration: none;
                                font-weight: 600;
                                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                                border: 1px solid rgba(255, 255, 255, 0.1);
                            }

                            .btn-get-started:hover {
                                background-color: #4f46e5;
                                transform: translateY(-2px);
                                box-shadow: 0 4px 15px rgba(99, 102, 241, 0.4);
                                border-color: rgba(255, 255, 255, 0.2);
                            }

                            .hero-title {
                                font-size: 3.5rem;
                                font-weight: 800;
                                line-height: 1.2;
                                margin-bottom: 1.5rem;
                                animation: fadeInUp 0.8s ease-out 0.2s backwards;
                                background: linear-gradient(to right, #ffffff, #94a3b8);
                                -webkit-background-clip: text;
                                -webkit-text-fill-color: transparent;
                            }

                            .hero-subtitle {
                                color: #cbd5e1;
                                font-size: 1.1rem;
                                line-height: 1.6;
                                margin-bottom: 3rem;
                                animation: fadeInUp 0.8s ease-out 0.4s backwards;
                            }

                            /* Feature Grid */
                            .feature-grid {
                                display: grid;
                                grid-template-columns: 1fr 1fr;
                                gap: 1.5rem;
                            }

                            .feature-card {
                                background-color: rgba(31, 41, 55, 0.6);
                                backdrop-filter: blur(8px);
                                padding: 1.5rem;
                                border-radius: 12px;
                                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                                border: 1px solid rgba(255, 255, 255, 0.05);
                                animation: fadeInUp 0.8s ease-out 0.6s backwards;
                            }

                            .feature-card:hover {
                                transform: translateY(-8px) scale(1.02);
                                background-color: rgba(31, 41, 55, 0.8);
                                border-color: rgba(255, 255, 255, 0.1);
                                box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.2);
                            }

                            .feature-card:nth-child(2) {
                                animation-delay: 0.7s;
                            }

                            .feature-card:nth-child(3) {
                                animation-delay: 0.8s;
                            }

                            .feature-card:nth-child(4) {
                                animation-delay: 0.9s;
                            }

                            .feature-icon {
                                font-size: 2rem;
                                margin-bottom: 1rem;
                                transition: transform 0.3s ease;
                            }

                            .feature-card:hover .feature-icon {
                                transform: scale(1.2) rotate(5deg);
                            }

                            .icon-code {
                                color: #818cf8;
                            }

                            .icon-plane {
                                color: #a78bfa;
                            }

                            .icon-food {
                                color: #c084fc;
                            }

                            .icon-bulb {
                                color: #818cf8;
                            }

                            .feature-title {
                                font-weight: 700;
                                font-size: 1.1rem;
                                margin-bottom: 0.5rem;
                            }

                            .feature-desc {
                                color: #9ca3af;
                                font-size: 0.9rem;
                                line-height: 1.4;
                            }

                            /* Right Split - Login Form */
                            .login-section {
                                display: flex;
                                align-items: center;
                                justify-content: center;
                                padding: 2rem;
                                background: transparent;
                            }

                            .login-card {
                                background-color: rgba(255, 255, 255, 0.98);
                                backdrop-filter: blur(20px);
                                color: #111827;
                                padding: 3rem;
                                border-radius: 20px;
                                width: 100%;
                                max-width: 480px;
                                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
                                animation: fadeInLeft 1s cubic-bezier(0.23, 1, 0.32, 1) 0.5s backwards;
                                border: 1px solid rgba(255, 255, 255, 0.1);
                            }

                            .login-header {
                                margin-bottom: 2rem;
                            }

                            .login-title {
                                font-size: 2rem;
                                font-weight: 800;
                                margin-bottom: 0.5rem;
                                letter-spacing: -0.025em;
                            }

                            .login-subtitle {
                                color: #6b7280;
                                font-size: 0.95rem;
                            }

                            .form-label {
                                font-weight: 600;
                                font-size: 0.875rem;
                                margin-bottom: 0.5rem;
                                color: #374151;
                                display: block;
                            }

                            .form-control {
                                background-color: #f3f4f6;
                                border: 2px solid transparent;
                                padding: 0.875rem 1rem;
                                border-radius: 10px;
                                margin-bottom: 1.25rem;
                                color: #111827;
                                transition: all 0.2s ease;
                            }

                            .form-control:focus {
                                background-color: #fff;
                                border-color: #6366f1;
                                box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.1);
                                outline: none;
                            }

                            .forgot-link {
                                color: #4f46e5;
                                text-decoration: none;
                                font-size: 0.875rem;
                                font-weight: 600;
                                float: right;
                                margin-top: -1.5rem;
                                position: relative;
                                z-index: 2;
                                transition: color 0.2s;
                            }

                            .forgot-link:hover {
                                color: #3730a3;
                                text-decoration: underline;
                            }

                            .btn-signin {
                                background-color: #4f46e5;
                                color: white;
                                width: 100%;
                                padding: 1rem;
                                border: none;
                                border-radius: 10px;
                                font-weight: 700;
                                font-size: 1rem;
                                margin-top: 1rem;
                                transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                                cursor: pointer;
                                box-shadow: 0 10px 15px -3px rgba(79, 70, 229, 0.3);
                            }

                            .btn-signin:hover {
                                background-color: #4338ca;
                                transform: translateY(-2px);
                                box-shadow: 0 20px 25px -5px rgba(79, 70, 229, 0.4);
                            }

                            .btn-signin:active {
                                transform: translateY(0);
                            }

                            .signup-text {
                                text-align: center;
                                margin-top: 2rem;
                                color: #6b7280;
                                font-size: 0.875rem;
                            }

                            .signup-link {
                                color: #4f46e5;
                                text-decoration: none;
                                font-weight: 700;
                                transition: color 0.2s;
                            }

                            .signup-link:hover {
                                color: #3730a3;
                                text-decoration: underline;
                            }

                            /* Responsive */
                            @media (max-width: 992px) {
                                .hero-section {
                                    display: none;
                                }

                                .login-section {
                                    width: 100%;
                                    padding: 1.5rem;
                                }

                                .login-card {
                                    padding: 2.5rem;
                                }
                            }

                            .alert-danger {
                                background-color: #fef2f2;
                                color: #991b1b;
                                border: 1px solid #fee2e2;
                                padding: 0.75rem;
                                border-radius: 8px;
                                font-size: 0.875rem;
                                margin-bottom: 1.5rem;
                                animation: fadeInUp 0.3s ease-out;
                            }

                            /* Password Toggle Style */
                            .password-wrapper {
                                position: relative;
                            }

                            .password-toggle {
                                position: absolute;
                                right: 12px;
                                top: 50%;
                                transform: translateY(-50%);
                                background: none;
                                border: none;
                                color: #64748b;
                                cursor: pointer;
                                padding: 4px;
                                display: flex;
                                align-items: center;
                                justify-content: center;
                                transition: color 0.2s;
                                z-index: 10;
                            }

                            .password-toggle:hover {
                                color: #6366f1;
                            }

                            /* Landing Sections & Footer */
                            .section-padding {
                                padding: 5rem 0;
                            }

                            .bg-glass {
                                background: rgba(15, 23, 42, 0.5);
                                backdrop-filter: blur(12px);
                                border-top: 1px solid rgba(255, 255, 255, 0.06);
                                border-bottom: 1px solid rgba(255, 255, 255, 0.06);
                            }

                            .section-title {
                                font-size: 2.25rem;
                                font-weight: 800;
                                margin-bottom: 3rem;
                                letter-spacing: -0.025em;
                            }

                            .step-card {
                                background-color: rgba(31, 41, 55, 0.6);
                                backdrop-filter: blur(8px);
                                border: 1px solid rgba(255, 255, 255, 0.08);
                                border-radius: 16px;
                                padding: 2.25rem 1.75rem;
                                height: 100%;
                                display: flex;
                                flex-direction: column;
                                align-items: center;
                                text-align: center;
                                transition: transform 0.3s ease, border-color 0.3s ease, background-color 0.3s ease;
                            }

                            .step-card:hover {
                                transform: translateY(-6px);
                                background-color: rgba(31, 41, 55, 0.85);
                                border-color: rgba(129, 140, 248, 0.35);
                            }

                            .step-number {
                                width: 48px;
                                height: 48px;
                                border-radius: 50%;
                                background: linear-gradient(135deg, #6366f1, #4f46e5);
                                color: #ffffff;
                                font-weight: 700;
                                font-size: 1.25rem;
                                display: flex;
                                align-items: center;
                                justify-content: center;
                                margin: 0 auto 1.25rem;
                                box-shadow: 0 8px 20px rgba(99, 102, 241, 0.35);
                            }

                            .step-card h3 {
                                font-size: 1.25rem;
                                font-weight: 700;
                                margin-bottom: 0.75rem;
                                color: #ffffff;
                            }

                            .step-card p {
                                margin-bottom: 0;
                                font-size: 0.95rem;
                                line-height: 1.6;
                            }

                            .stat-item {
                                background-color: rgba(31, 41, 55, 0.45);
                                border: 1px solid rgba(255, 255, 255, 0.06);
                                border-radius: 16px;
                                padding: 2.25rem 1.5rem;
                                height: 100%;
                                display: flex;
                                flex-direction: column;
                                align-items: center;
                                justify-content: center;
                            }

                            .stat-number {
                                display: block;
                                font-size: 2.5rem;
                                font-weight: 800;
                                line-height: 1.1;
                                margin-bottom: 0.5rem;
                                background: linear-gradient(to right, #ffffff, #818cf8);
                                -webkit-background-clip: text;
                                -webkit-text-fill-color: transparent;
                            }

                            .stat-label {
                                display: block;
                                color: #94a3b8;
                                font-size: 0.95rem;
                                font-weight: 500;
                            }

                            .footer {
                                padding: 4rem 0 1.5rem;
                                border-bottom: none;
                            }

                            .footer-link {
                                color: #94a3b8;
                                text-decoration: none;
                                display: inline-block;
                                margin-bottom: 0.5rem;
                                font-size: 0.95rem;
                                transition: color 0.2s ease;
                            }

                            .footer-link:hover {
                                color: #ffffff;
                            }
                        </style>
                    </head>

                    <script runat="server">
                        protected void Page_Load(object sender, EventArgs e)
                        {
                            // Redirect if already logged in
                            if (Session["uid"] != null) {
                                Response.Redirect("Default.aspx");
                            }

                            if (!IsPostBack) {
                                txtEmail.Text = string.Empty;
                                txtPwd.Text = string.Empty;
                            }
                        }

                        protected void btnLogin_Click(object sender, EventArgs e)
                        {
        string connStr = WebConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

                            using(SqlConnection con = new SqlConnection(connStr))
                            {
            string query = "SELECT uid, profile, fname FROM users WHERE email = @email AND pwd = @pwd";
            SqlCommand cmd = new SqlCommand(query, con);

                                cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                                cmd.Parameters.AddWithValue("@pwd", Security.HashPassword(txtPwd.Text));

                                try {
                                    con.Open();
                                    using(SqlDataReader reader = cmd.ExecuteReader())
                                    {
                                        if (reader.HasRows) {
                                            reader.Read();

                                            Session["uid"] = reader["uid"];
                                            Session["fname"] = reader["fname"];
                                            Session["profile"] = reader["profile"];
                                            FormsAuthentication.RedirectFromLoginPage(txtEmail.Text.Trim(), false);
                                        }
                                        else {
                                            lblMsg.Text = "Invalid email or password.";
                                            lblMsg.CssClass = "alert alert-danger p-2 mb-3 small fw-bold text-center rounded-3 d-block";
                                        }
                                    }
                                }
                                catch (Exception ex)
                                {
                                    lblMsg.Text = "Error: " + ex.Message;
                                    lblMsg.CssClass = "alert alert-danger p-2 mb-3 small fw-bold text-center rounded-3 d-block";
                                }
                            }
                        }
                    </script>

                    <body>
                        <form id="form1" runat="server">
                            <div class="container-fluid p-0">
                                <div class="row g-0 min-vh-100">
                                    <!-- Left Side: Login Form (Now Left) -->
                                    <div class="col-lg-5 login-section">
                                        <!-- Brand -->
                                        <a href="Default.aspx" class="brand-logo">
                                            <i class="fa-solid fa-feather-pointed me-2 text-primary"></i>YOURBLOGS
                                        </a>
                                        <div class="login-card">
                                            <div class="login-header">
                                                <h2 class="login-title">Welcome back</h2>
                                                <p class="login-subtitle">Please enter your details to sign in.</p>
                                            </div>

                                            <asp:Label ID="lblMsg" runat="server" EnableViewState="false" />

                                            <div class="mb-3">
                                                <label class="form-label">Email Address</label>
                                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                                    placeholder="name@company.com" autocomplete="off" />
                                            </div>

                                            <div class="mb-4">
                                                <div class="d-flex justify-content-between">
                                                    <label class="form-label">Password</label>
                                                    <a href="all/forgotpassword.aspx" class="forgot-link">Forgot
                                                        password?</a>
                                                </div>
                                                <div class="password-wrapper">
                                                    <asp:TextBox ID="txtPwd" runat="server" CssClass="form-control"
                                                        TextMode="Password" placeholder="********" autocomplete="off" />
                                                    <button type="button" class="password-toggle"
                                                        onclick="togglePassword('txtPwd', this)">
                                                        <i class="fa-regular fa-eye"></i>
                                                    </button>
                                                </div>
                                            </div>

                                            <script>
                                                function togglePassword(inputId, btn) {
                                                    const input = document.getElementById(inputId);
                                                    const icon = btn.querySelector('i');
                                                    if (input.type === 'password') {
                                                        input.type = 'text';
                                                        icon.classList.replace('fa-eye', 'fa-eye-slash');
                                                    } else {
                                                        input.type = 'password';
                                                        icon.classList.replace('fa-eye-slash', 'fa-eye');
                                                    }
                                                }
                                            </script>

                                            <asp:Button ID="btnLogin" runat="server" Text="Sign in"
                                                OnClick="btnLogin_Click" CssClass="btn-signin" />

                                            <div class="signup-text">
                                                Don't have an account? <a href="all/register.aspx"
                                                    class="signup-link">Sign
                                                    up free</a>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Right Side: Hero & Features (Now Right) -->
                                    <div class="col-lg-7 hero-section">
                                        <!-- Top Nav -->
                                        <div class="top-nav">
                                            <a href="explore.aspx" class="nav-link">Explore</a>
                                            <a href="all/register.aspx" class="btn-get-started">Get Started</a>
                                        </div>

                                        <div class="hero-content">
                                            <h1 class="hero-title">Unleash your creativity.</h1>
                                            <p class="hero-subtitle">
                                                Join our community of writers and share your unique perspective with the
                                                world. Here's what you can write about:
                                            </p>

                                            <div class="feature-grid">
                                                <!-- Card 1 -->
                                                <div class="feature-card">
                                                    <i class="fa-solid fa-code feature-icon icon-code"></i>
                                                    <h3 class="feature-title">Technology & Code</h3>
                                                    <p class="feature-desc">Share tutorials, dev logs, and the latest in
                                                        tech trends.</p>
                                                </div>
                                                <!-- Card 2 -->
                                                <div class="feature-card">
                                                    <i class="fa-solid fa-plane-departure feature-icon icon-plane"></i>
                                                    <h3 class="feature-title">Travel & Adventure</h3>
                                                    <p class="feature-desc">Document your journeys and hidden gems from
                                                        around the globe.</p>
                                                </div>
                                                <!-- Card 3 -->
                                                <div class="feature-card">
                                                    <i class="fa-solid fa-utensils feature-icon icon-food"></i>
                                                    <h3 class="feature-title">Food & Lifestyle</h3>
                                                    <p class="feature-desc">Delicious recipes, restaurant reviews, and
                                                        daily
                                                        inspirations.</p>
                                                </div>
                                                <!-- Card 4 -->
                                                <div class="feature-card">
                                                    <i class="fa-solid fa-lightbulb feature-icon icon-bulb"></i>
                                                    <h3 class="feature-title">Personal Growth</h3>
                                                    <p class="feature-desc">Reflections, lessons learned, and
                                                        productivity
                                                        tips.</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div> <!-- end row main entry -->

                                <!-- How it Works Section -->
                                <div class="section-padding bg-glass">
                                    <div class="container text-center">
                                        <h2 class="section-title">How it Works</h2>
                                        <div class="row g-4 align-items-stretch">
                                            <div class="col-md-4">
                                                <div class="step-card">
                                                    <div class="step-number">1</div>
                                                    <h3>Create an Account</h3>
                                                    <p class="text-muted">Join our community in seconds. Just your email
                                                        and you're ready to go.</p>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="step-card">
                                                    <div class="step-number">2</div>
                                                    <h3>Write Your Story</h3>
                                                    <p class="text-muted">Use our modern editor to give your thoughts a
                                                        beautiful home.</p>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="step-card">
                                                    <div class="step-number">3</div>
                                                    <h3>Share & Grow</h3>
                                                    <p class="text-muted">Engage with readers and build your audience
                                                        through organic sharing.</p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Community Growth Section -->
                                <div class="section-padding">
                                    <div class="container text-center">
                                        <h2 class="section-title">Our Community</h2>
                                        <div class="row g-4 align-items-stretch">
                                            <div class="col-md-4">
                                                <div class="stat-item">
                                                    <span class="stat-number">10K+</span>
                                                    <span class="stat-label">Active Writers</span>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="stat-item">
                                                    <span class="stat-number">50K+</span>
                                                    <span class="stat-label">Stories Shared</span>
                                                </div>
                                            </div>
                                            <div class="col-md-4">
                                                <div class="stat-item">
                                                    <span class="stat-number">1M+</span>
                                                    <span class="stat-label">Monthly Readers</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Footer -->
                                <footer class="footer bg-glass">
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-6 mb-4">
                                                <div class="brand-logo position-static mb-3 text-white">
                                                    <i
                                                        class="fa-solid fa-feather-pointed me-2 text-primary"></i>YOURBLOGS
                                                </div>
                                                <p class="text-muted" style="max-width: 400px;">
                                                    Empowering creators to share their voices with the world through a
                                                    premium, distraction-free writing experience.
                                                </p>
                                            </div>
                                            <div class="col-md-3 mb-4">
                                                <h5 class="fw-bold mb-3">Community</h5>
                                                <ul class="list-unstyled">
                                                    <li><a href="#" class="footer-link">Creators</a></li>
                                                    <li><a href="#" class="footer-link">Guidelines</a></li>
                                                    <li><a href="#" class="footer-link">Support</a></li>
                                                </ul>
                                            </div>
                                            <div class="col-md-3 mb-4">
                                                <h5 class="fw-bold mb-3">Legal</h5>
                                                <ul class="list-unstyled">
                                                    <li><a href="#" class="footer-link">Privacy</a></li>
                                                    <li><a href="#" class="footer-link">Terms</a></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <hr class="border-secondary opacity-25" />
                                        <div class="text-center text-muted small py-3">
                                            &copy; 2026 YOURBLOGS. All rights reserved.
                                        </div>
                                    </div>
                                </footer>
                            </div> <!-- end fluid container -->
                        </form>

                        <script>
                            // Prevent form resubmission
                            if (window.history.replaceState) {
                                window.history.replaceState(null, null, window.location.href);
                            }

                            // Force clear fields to bypass browser autofill
                            window.onload = function () {
                                setTimeout(function () {
                                    var email = document.getElementById('<%= txtEmail.ClientID %>');
                                    var pwd = document.getElementById('<%= txtPwd.ClientID %>');
                                    if (email) email.value = '';
                                    if (pwd) pwd.value = '';
                                }, 50);
                            };
                        </script>
                    </body>

                    </html>