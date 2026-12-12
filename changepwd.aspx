<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Change Password - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>

            <script runat="server" language="C#">
    protected void btnChange_Click(object sender, EventArgs e)
                {
        string connStr = Database.ConnectionString;
                    using(SqlConnection con = new SqlConnection(connStr))
                    {
                        try {
                            con.Open();
                // We must verify the OLD password first (hashed)
                // And then update to the NEW password (hashed)
                
                string query = "UPDATE users SET pwd = @newpwd WHERE uid = @uid AND pwd = @oldpwd";
                SqlCommand cmd = new SqlCommand(query, con);

                            cmd.Parameters.Add("@uid", SqlDbType.Int).Value = Session["uid"];
                            // Hash the old password input to check against DB
                            cmd.Parameters.Add("@oldpwd", SqlDbType.VarChar, 50).Value = Security.HashPassword(txtOldPwd.Text);
                            // Hash the new password input for storage
                            cmd.Parameters.Add("@newpwd", SqlDbType.VarChar, 50).Value = Security.HashPassword(txtNewPwd.Text);
                
                int rows = cmd.ExecuteNonQuery();

                            if (rows == 1) {
                                lblMsg.Text = "Password changed successfully!";
                                lblMsg.CssClass = "text-success fw-bold";
                                // Clear fields
                                txtOldPwd.Text = "";
                                txtNewPwd.Text = "";
                                txtNewPwd2.Text = "";
                            }
                            else {
                                lblMsg.Text = "Old password is incorrect. Please try again!";
                                lblMsg.CssClass = "text-danger fw-bold";
                            }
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
                <style>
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
                <div class="row justify-content-center">
                    <div class="col-md-6 col-lg-5">
                        <div class="glass-card p-5">
                            <div class="text-center mb-4">
                                <h2 class="fw-bold text-white">Change Password</h2>
                                <p class="text-white-50">Keep your account secure.</p>
                            </div>

                            <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

                            <div class="mb-3">
                                <label class="form-label fw-bold text-white-50">Current Password</label>
                                <div class="password-wrapper">
                                    <asp:TextBox ID="txtOldPwd" runat="server" CssClass="form-control"
                                        TextMode="Password" />
                                    <button type="button" class="password-toggle"
                                        onclick="togglePassword('txtOldPwd', this)">
                                        <i class="fa-regular fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvOld" runat="server" ControlToValidate="txtOldPwd"
                                    ErrorMessage="Required" CssClass="text-danger small mt-1" Display="Dynamic" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold text-white-50">New Password</label>
                                <div class="password-wrapper">
                                    <asp:TextBox ID="txtNewPwd" runat="server" CssClass="form-control"
                                        TextMode="Password" />
                                    <button type="button" class="password-toggle"
                                        onclick="togglePassword('txtNewPwd', this)">
                                        <i class="fa-regular fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPwd"
                                    ErrorMessage="Required" CssClass="text-danger small mt-1" Display="Dynamic" />
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-white-50">Confirm New Password</label>
                                <div class="password-wrapper">
                                    <asp:TextBox ID="txtNewPwd2" runat="server" CssClass="form-control"
                                        TextMode="Password" />
                                    <button type="button" class="password-toggle"
                                        onclick="togglePassword('txtNewPwd2', this)">
                                        <i class="fa-regular fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvNew2" runat="server" ControlToValidate="txtNewPwd2"
                                    ErrorMessage="Required" CssClass="text-danger small mt-1" Display="Dynamic" />
                                <asp:CompareValidator ID="cvPwd" runat="server" ControlToCompare="txtNewPwd"
                                    ControlToValidate="txtNewPwd2" ErrorMessage="Passwords do not match"
                                    CssClass="text-danger small mt-1" Display="Dynamic" />
                            </div>

                            <div class="d-grid gap-2">
                                <asp:Button ID="btnChange" runat="server" OnClick="btnChange_Click"
                                    Text="Update Password"
                                    CssClass="btn btn-primary fw-bold py-2 rounded-pill shadow-sm" />
                                <a href="changeprofile.aspx"
                                    class="btn btn-outline-light border-secondary text-white-50 rounded-pill py-2">Cancel</a>
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Content>