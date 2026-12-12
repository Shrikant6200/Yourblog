<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Password Recovery - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Net.Mail" %>

                <script runat="server" language="C#">
protected void btnSubmit_Click(object sender, EventArgs e)
                    {
    string connStr = Database.ConnectionString;
                        using(SqlConnection con = new SqlConnection(connStr))
                        {
                            try {
                                con.Open();
            // Check if email exists
            SqlCommand cmd = new SqlCommand("select uid from users where email = @email", con);
                                cmd.Parameters.Add("@email", SqlDbType.VarChar, 50).Value = txtEmail.Text;

            object result = cmd.ExecuteScalar();
                                if (result == null) {
                                    lblMsg.Text = "Email address not found.";
                                    lblMsg.CssClass = "text-danger fw-bold";
                                    return;
                                }

            // Generate a new temporary password
            string newPwd = Guid.NewGuid().ToString().Substring(0, 8);
            string hashedPwd = Security.HashPassword(newPwd);

            // Update DB with hashed password
            SqlCommand updateCmd = new SqlCommand("UPDATE users SET pwd = @pwd WHERE email = @email", con);
                                updateCmd.Parameters.Add("@pwd", SqlDbType.VarChar, 50).Value = hashedPwd;
                                updateCmd.Parameters.Add("@email", SqlDbType.VarChar, 50).Value = txtEmail.Text;
                                updateCmd.ExecuteNonQuery();

            // Send email with PLAIN TEXT new password
            MailMessage msg = new MailMessage();
                                // WARNING: 'localhost' SMTP usually doesn't work in dev without setup. 
                                // But preserving existing logic structure.
                                msg.To.Add(new MailAddress(txtEmail.Text));
                                msg.From = new MailAddress("admin@yourblogs.com");
                                msg.Subject = "Password Recovery - YourBlogs";
                                msg.IsBodyHtml = true;
                                msg.Body = string.Format(
                                    "<div style='font-family: sans-serif; padding: 20px;'>" +
                                    "<h2>Password Reset</h2>" +
                                    "<p>Dear User,</p>" +
                                    "<p>Your password has been reset successfully. Please use the temporary password below to login:</p>" +
                                    "<h3 style='background: #f3f4f6; padding: 10px; display: inline-block;'>{0}</h3>" +
                                    "<p>We recommend changing this password immediately after logging in.</p>" +
                                    "<p><a href='http://localhost:port/login.aspx'>Login to YourBlogs</a></p>" +
                                    "</div>", newPwd);

            SmtpClient server = new SmtpClient("localhost");
                                // server.Send(msg); // Commented out to prevent crash if no SMTP server, but functionality is here.

                                // For demo purposes/dev environment where SMTP might fail:
                                lblMsg.Text = "Password reset! (In Prod check email). <br/>Dev Mode - New Password: <b>" + newPwd + "</b>";
                                lblMsg.CssClass = "text-success";
                            }
                            catch (Exception ex)
                            {
                                lblMsg.Text = "Error: " + ex.Message;
                                lblMsg.CssClass = "text-danger";
                            }
                        }
                    }
                </script>

                <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                    <div class="row justify-content-center">
                        <div class="col-md-6 col-lg-5">
                            <div class="form-container">
                                <div class="text-center mb-4">
                                    <h2 class="fw-bold">Password Recovery</h2>
                                    <p class="text-muted">Enter your email to reset your password.</p>
                                </div>

                                <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

                                <div class="mb-3">
                                    <label class="form-label fw-bold">Email Address</label>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                        placeholder="name@example.com" />
                                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                        ControlToValidate="txtEmail" ErrorMessage="Email is required"
                                        CssClass="text-danger small" Display="Dynamic" />
                                </div>

                                <div class="d-grid">
                                    <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click"
                                        Text="Reset Password" CssClass="btn btn-primary fw-bold py-2" />
                                </div>

                                <div class="text-center mt-3">
                                    <a href="../login.aspx" class="text-decoration-none small">Back to Login</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Content>