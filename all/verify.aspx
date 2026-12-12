<%@ Page Language="C#" Title="Verify Email - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Web.Configuration" %>

                <!DOCTYPE html>
                <html>

                <head runat="server">
                    <meta charset="utf-8" />
                    <meta name="viewport" content="width=device-width, initial-scale=1" />
                    <title>Verify Email - YourBlogs</title>
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
                        rel="stylesheet" />
                    <link
                        href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap"
                        rel="stylesheet">
                    <style>
                        body {
                            font-family: 'Plus Jakarta Sans', sans-serif;
                            background-color: #0f172a;
                            color: white;
                            height: 100vh;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            margin: 0;
                            background: linear-gradient(-45deg, #020617, #1e1b4b, #0f172a);
                        }

                        .verify-card {
                            background-color: rgba(30, 41, 59, 0.7);
                            backdrop-filter: blur(12px);
                            border: 1px solid rgba(148, 163, 184, 0.1);
                            padding: 3rem;
                            border-radius: 20px;
                            max-width: 500px;
                            width: 100%;
                            text-align: center;
                            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
                        }

                        .btn-primary {
                            background-color: #4f46e5;
                            border: none;
                            padding: 0.75rem 2rem;
                            font-weight: 700;
                            border-radius: 10px;
                            transition: all 0.3s;
                        }

                        .btn-primary:hover {
                            background-color: #4338ca;
                            transform: translateY(-2px);
                        }
                    </style>
                </head>

                <body>
                    <form id="form1" runat="server">
                        <div class="verify-card shadow-lg">
                            <h2 class="fw-bold mb-3">Email Verification</h2>
                            <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-4 fs-5" />
                            <div id="divAction" runat="server">
                                <a href="../login.aspx" class="btn btn-primary">Go to Login</a>
                            </div>
                        </div>
                    </form>

                    <script runat="server">
        protected void Page_Load(object sender, EventArgs e)
                        {
                            if (!IsPostBack) {
                string token = Request.QueryString["token"];
                                if (string.IsNullOrEmpty(token)) {
                                    lblMsg.Text = "Invalid verification link. No token provided.";
                                    lblMsg.CssClass += " text-warning";
                                    return;
                                }

                                VerifyToken(token);
                            }
                        }

        private void VerifyToken(string token)
                        {
            string connStr = WebConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                            using(SqlConnection con = new SqlConnection(connStr))
                            {
                                try {
                                    con.Open();
                    // Update user where token matches
                    string query = "UPDATE users SET is_verified = 1, verification_token = NULL WHERE verification_token = @token";
                    SqlCommand cmd = new SqlCommand(query, con);
                                    cmd.Parameters.AddWithValue("@token", token);

                    int rows = cmd.ExecuteNonQuery();
                                    if (rows > 0) {
                                        lblMsg.Text = "Your email has been successfully verified! You can now log in to your account.";
                                        lblMsg.CssClass += " text-success fw-bold";
                                    }
                                    else {
                                        lblMsg.Text = "The verification link is invalid or has already been used.";
                                        lblMsg.CssClass += " text-danger";
                                    }
                                }
                                catch (Exception ex)
                                {
                                    lblMsg.Text = "An error occurred: " + ex.Message;
                                    lblMsg.CssClass += " text-danger";
                                }
                            }
                        }
                    </script>
                </body>

                </html>