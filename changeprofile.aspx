<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Edit Profile - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>

            <script runat="server" language="C#">
protected void Page_Load(object sender, EventArgs e)
                {
                    if (!IsPostBack) {
                        if (Session["uid"] == null)
                            Response.Redirect("login.aspx");

                        LoadProfile();
                    }
                }

                void LoadProfile()
                {
    string connStr = Database.ConnectionString;
                    using(SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();
        SqlCommand cmd = new SqlCommand("SELECT fname, profile, photo FROM users WHERE uid = @uid", con);
                        cmd.Parameters.AddWithValue("@uid", Session["uid"]);
        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.Read()) {
                            txtFn.Text = dr["fname"] != DBNull.Value ? dr["fname"].ToString() : "";
                            txtBio.Text = dr["profile"] != DBNull.Value ? dr["profile"].ToString() : "";
                        string photoFlag = dr["photo"] != DBNull.Value ? dr["photo"].ToString() : "n";
                        string fname = dr["fname"] != DBNull.Value ? dr["fname"].ToString() : "";
                            if (photoFlag.ToLower() == "y" && Session["uid"] != null)
                                imgPrev.ImageUrl = "photos/" + Server.UrlEncode(Session["uid"].ToString()) + ".jpg";
                            else
                                imgPrev.ImageUrl = "https://ui-avatars.com/api/?name=" + Server.UrlEncode(fname) + "&background=random";
                        }
                    }
                }

protected void btnSave_Click(object sender, EventArgs e)
                {
    string connStr = Database.ConnectionString;
                    using(SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();
        string sql = "UPDATE users SET fname = @fname, profile = @profile WHERE uid = @uid";
        SqlCommand cmd = new SqlCommand(sql, con);
                        cmd.Parameters.AddWithValue("@fname", txtFn.Text);
                        cmd.Parameters.AddWithValue("@profile", txtBio.Text);
                        cmd.Parameters.AddWithValue("@uid", Session["uid"]);

                        cmd.ExecuteNonQuery();

                        lblMsg.Text = "Profile updated successfully!";
                        lblMsg.CssClass = "text-success fw-bold";

                        // Update Session fname if changed
                        Session["fname"] = txtFn.Text;
                    }
                }
            </script>

            <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                <div class="row justify-content-center">
                    <div class="col-md-8 col-lg-6">
                        <div class="glass-card p-5">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <div class="d-flex align-items-center gap-3">
                                    <asp:Image ID="imgPrev" runat="server"
                                        CssClass="rounded-circle shadow-sm border border-2 border-secondary"
                                        style="width: 64px; height: 64px; object-fit: cover;" />
                                    <h2 class="fw-bold mb-0 text-white">Edit Profile</h2>
                                </div>
                                <a href="changephoto.aspx"
                                    class="btn btn-outline-light btn-sm rounded-pill border-secondary border-opacity-50">
                                    <i class="fa-solid fa-camera me-1"></i> Change Photo
                                </a>
                            </div>

                            <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

                            <div class="mb-3">
                                <label class="form-label fw-bold text-white-50">Full Name</label>
                                <asp:TextBox ID="txtFn" runat="server" CssClass="form-control form-control-lg" />
                                <asp:RequiredFieldValidator ID="rfvFn" runat="server" ControlToValidate="txtFn"
                                    ErrorMessage="Name is required" CssClass="text-danger small mt-1"
                                    Display="Dynamic" />
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-white-50">Bio</label>
                                <asp:TextBox ID="txtBio" runat="server" CssClass="form-control" TextMode="MultiLine"
                                    Rows="4" />
                            </div>

                            <div class="d-flex gap-2">
                                <asp:Button ID="btnSave" runat="server" OnClick="btnSave_Click" Text="Save Changes"
                                    CssClass="btn btn-primary fw-bold px-4 rounded-pill shadow-sm" />
                                <a href="changepwd.aspx"
                                    class="btn btn-outline-light border-secondary text-white-50 rounded-pill px-3">Change
                                    Password</a>
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Content>