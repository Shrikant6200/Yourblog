<%@ Page Language="C#" Title="Register - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Web.Configuration" %>

                <!DOCTYPE html>
                <html xmlns="http://www.w3.org/1999/xhtml">

                <head runat="server">
                    <meta charset="utf-8" />
                    <meta name="viewport" content="width=device-width, initial-scale=1" />
                    <title>Register - YourBlogs</title>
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
                    <!-- Custom CSS -->
                    <link href="../App_Themes/Theme1/custom.css" rel="stylesheet" />

                    <style>
                        /* Reusing Login Page Styles for Consistency */
                        body {
                            font-family: 'Plus Jakarta Sans', sans-serif;
                            overflow-x: hidden;
                            background-color: #0f172a;
                        }

                        /* Animated Background (Same as custom.css/login but localized for standalone) */
                        .animated-bg {
                            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
                            background-size: 400% 400%;
                            animation: gradient-anim 15s ease infinite;
                            position: fixed;
                            top: 0;
                            left: 0;
                            width: 100%;
                            height: 100%;
                            z-index: -2;
                        }

                        @keyframes gradient-anim {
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

                        .overlay {
                            position: fixed;
                            top: 0;
                            left: 0;
                            width: 100%;
                            height: 100%;
                            background: rgba(15, 23, 42, 0.85);
                            z-index: -1;
                        }

                        .content-wrapper {
                            position: relative;
                            z-index: 2;
                        }

                        /* Value Prop Cards */
                        .feature-item {
                            display: flex;
                            align-items: flex-start;
                            margin-bottom: 2rem;
                        }

                        .feature-icon {
                            width: 48px;
                            height: 48px;
                            background: rgba(99, 102, 241, 0.1);
                            border-radius: 12px;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            color: #818cf8;
                            font-size: 1.25rem;
                            margin-right: 1.5rem;
                            flex-shrink: 0;
                        }

                        /* Register Box */
                        .register-container {
                            background: rgba(30, 41, 59, 0.7);
                            /* Dark Glass */
                            backdrop-filter: blur(12px);
                            -webkit-backdrop-filter: blur(12px);
                            border: 1px solid rgba(148, 163, 184, 0.1);
                            border-radius: 20px;
                            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
                            padding: 2.5rem;
                            color: white;
                        }

                        .form-control {
                            background-color: rgba(15, 23, 42, 0.5);
                            border: 1px solid rgba(148, 163, 184, 0.2);
                            color: white;
                            padding: 0.75rem 1rem;
                            border-radius: 10px;
                        }

                        .form-control:focus {
                            background-color: rgba(15, 23, 42, 0.8);
                            border-color: #6366f1;
                            color: white;
                            box-shadow: 0 0 0 4px rgba(99, 102, 241, 0.1);
                        }

                        .form-control::placeholder {
                            color: #64748b;
                        }

                        .btn-primary {
                            background: linear-gradient(45deg, #4f46e5, #6366f1);
                            border: none;
                            padding: 0.75rem;
                            font-weight: 600;
                            border-radius: 10px;
                            transition: transform 0.2s;
                        }

                        .btn-primary:hover {
                            transform: scale(1.02);
                            background: linear-gradient(45deg, #4338ca, #4f46e5);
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
                    </style>
                </head>

                <script runat="server">
protected void Page_Load(object sender, EventArgs e)
                    {
                        // Redirect if already logged in
                        if (Session["uid"] != null) {
                            Response.Redirect("../Default.aspx");
                        }
                    }

protected void btnRegister_Click(object sender, EventArgs e)
                    {
                        // Ensure validators have passed
                        if (!Page.IsValid)
                            return;

    // Ensure Database class exists or replace with manual string
    string connStr = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

                        using(SqlConnection con = new SqlConnection(connStr))
                        {
        string query = "INSERT INTO users (fname, email, pwd, profile, is_verified) VALUES (@fname, @email, @pwd, @profile, 1)";
        SqlCommand cmd = new SqlCommand(query, con);

                            cmd.Parameters.AddWithValue("@fname", txtName.Text.Trim());
                            cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@pwd", Security.HashPassword(txtPwd.Text));
                            cmd.Parameters.AddWithValue("@profile", txtProfile.Text.Trim());

                            try {
                                con.Open();
                                cmd.ExecuteNonQuery();

                                lblMsg.Text = "Registration successful! You can now log in.";
                                lblMsg.CssClass = "d-block mb-3 fw-bold text-center text-success bg-white p-3 rounded-2 shadow-sm";

                                // Disable registration button to prevent double submits
                                btnRegister.Enabled = false;
                                btnRegister.Text = "Registered";
                            }
                            catch (SqlException ex) {
                                if (ex.Number == 2627)
                                    lblMsg.Text = "This email is already registered.";
                                else
                                    lblMsg.Text = "Database Error: " + ex.Message;
                                lblMsg.CssClass = "d-block mb-3 fw-bold text-center text-danger";
                            }
        catch (Exception ex) {
                                lblMsg.Text = "Error: " + ex.Message;
                                lblMsg.CssClass = "d-block mb-3 fw-bold text-center text-danger";
                            }
                        }
                    }


                </script>

                <body>
                    <form id="form1" runat="server" autocomplete="off">
                        <div class="animated-bg"></div>
                        <div class="overlay"></div>

                        <div class="content-wrapper">
                            <!-- Navbar -->
                            <nav class="navbar navbar-expand-lg navbar-dark bg-transparent py-4 text-white">
                                <div class="container">
                                    <a class="navbar-brand fs-4 text-white" href="../login.aspx">
                                        <i class="fa-solid fa-feather-pointed me-2 text-primary"></i>YOURBLOGS
                                    </a>
                                    <div class="d-flex align-items-center">
                                        <span class="text-white-50 me-3 d-none d-md-block">Already have an
                                            account?</span>
                                        <a href="../login.aspx"
                                            class="btn btn-outline-light px-4 border-secondary text-white">Log In</a>
                                    </div>
                                </div>
                            </nav>

                            <main class="container py-5">
                                <div class="row justify-content-center align-items-center g-5">
                                    <!-- Left Column: Value Prop -->
                                    <div class="col-lg-6 text-white d-none d-lg-block pe-5">
                                        <h1 class="display-5 fw-bold mb-4">Join a community of storytellers.</h1>
                                        <p class="lead text-white-50 mb-5">Create your account to start writing,
                                            connecting, and sharing your ideas with the world.</p>

                                        <div class="feature-item">
                                            <div class="feature-icon"><i class="fa-solid fa-pen-nib"></i></div>
                                            <div>
                                                <h5 class="fw-bold mb-1">Powerful Editor</h5>
                                                <p class="text-white-50 small mb-0">Write beautifully formatted posts
                                                    with ease.</p>
                                            </div>
                                        </div>

                                        <div class="feature-item">
                                            <div class="feature-icon"><i class="fa-solid fa-users"></i></div>
                                            <div>
                                                <h5 class="fw-bold mb-1">Global Audience</h5>
                                                <p class="text-white-50 small mb-0">Reach readers from every corner of
                                                    the globe.</p>
                                            </div>
                                        </div>

                                        <div class="feature-item">
                                            <div class="feature-icon"><i class="fa-solid fa-chart-line"></i></div>
                                            <div>
                                                <h5 class="fw-bold mb-1">Track Growth</h5>
                                                <p class="text-white-50 small mb-0">See how your stories perform with
                                                    built-in analytics.</p>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Right Column: Registration Form -->
                                    <div class="col-lg-6 col-xl-5">
                                        <div class="register-container">
                                            <div class="text-center mb-4">
                                                <h2 class="h3 fw-bold mb-1">Create Account</h2>
                                                <p class="text-white-50 small">It's free and takes less than a minute.
                                                </p>
                                            </div>

                                            <asp:Label ID="lblMsg" runat="server"
                                                CssClass="d-block mb-3 fw-medium text-center" />

                                            <div class="mb-3">
                                                <label class="form-label small fw-bold text-white-50">Full Name</label>
                                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                                    placeholder="John Doe" autocomplete="off" />
                                                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                                    ControlToValidate="txtName" ErrorMessage="Name is required"
                                                    CssClass="text-danger small" Display="Dynamic" />
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label small fw-bold text-white-50">Email
                                                    Address</label>
                                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                                    placeholder="name@example.com" autocomplete="new-password" />
                                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                                    ControlToValidate="txtEmail" ErrorMessage="Email is required"
                                                    CssClass="text-danger small" Display="Dynamic" />
                                                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                                    ControlToValidate="txtEmail" ErrorMessage="Invalid email format"
                                                    CssClass="text-danger small" Display="Dynamic"
                                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                            </div>

                                            <div class="mb-3">
                                                <label class="form-label small fw-bold text-white-50">Password</label>
                                                <div class="password-wrapper">
                                                    <asp:TextBox ID="txtPwd" runat="server" CssClass="form-control"
                                                        TextMode="Password" placeholder="********"
                                                        autocomplete="new-password" />
                                                    <button type="button" class="password-toggle"
                                                        onclick="togglePassword('txtPwd', this)">
                                                        <i class="fa-regular fa-eye"></i>
                                                    </button>
                                                </div>
                                                <asp:RequiredFieldValidator ID="rfvPwd" runat="server"
                                                    ControlToValidate="txtPwd" ErrorMessage="Password is required"
                                                    CssClass="text-danger small" Display="Dynamic" />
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

                                            <div class="mb-4">
                                                <label class="form-label small fw-bold text-white-50">Bio
                                                    (Optional)</label>
                                                <asp:TextBox ID="txtProfile" runat="server" CssClass="form-control"
                                                    TextMode="MultiLine" Rows="3"
                                                    placeholder="Tell us a bit about yourself..." autocomplete="off" />
                                            </div>

                                            <asp:Button ID="btnRegister" runat="server" Text="Create Account"
                                                OnClick="btnRegister_Click"
                                                CssClass="btn btn-primary w-100 py-2 fw-bold shadow-sm"
                                                UseSubmitBehavior="false" OnClientClick="this.disabled=true;" />

                                            <div class="text-center mt-4 d-lg-none">
                                                <small class="text-white-50">Already have an account? <a
                                                        href="../login.aspx"
                                                        class="text-primary fw-bold text-decoration-none">Log
                                                        in</a></small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </main>

                            <footer class="text-center text-white-50 py-4 mt-auto">
                                <div class="container">
                                    <small>&copy; <%: DateTime.Now.Year %> YourBlogs. All rights reserved.</small>
                                </div>
                            </footer>
                        </div>
                    </form>

                    <script>
                        // Prevent form resubmission on page refresh
                        if (window.history.replaceState) {
                            window.history.replaceState(null, null, window.location.href);
                        }
                    </script>
                </body>

                </html>