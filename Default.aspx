<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="My Blogs - YourBlogs" %>

    <script runat="server">
    protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["uid"] == null)
                Response.Redirect("login.aspx");

            if (!IsPostBack) {
                LoadStats();
            }
        }

        void LoadStats()
        {
            using(System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(Database.ConnectionString))
            {
                con.Open();
                System.Data.SqlClient.SqlCommand cmd = new System.Data.SqlClient.SqlCommand("SELECT COUNT(*) FROM blogs WHERE uid = @uid", con);
                cmd.Parameters.AddWithValue("@uid", Session["uid"]);
                lblBlogCount.Text = cmd.ExecuteScalar().ToString();

                System.Data.SqlClient.SqlCommand cmdProfile = new System.Data.SqlClient.SqlCommand("SELECT profile FROM users WHERE uid = @uid", con);
                cmdProfile.Parameters.AddWithValue("@uid", Session["uid"]);
                object result = cmdProfile.ExecuteScalar();
                string bio = result != null ? result.ToString() : null;
                lblProfileStatus.Text = string.IsNullOrEmpty(bio) ? "Incomplete" : "Complete";
                lblProfileStatus.CssClass = string.IsNullOrEmpty(bio) ? "text-danger" : "text-success";
            }
        }

    protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Delete") {
                SqlDataSource1.DeleteParameters["bid"].DefaultValue = e.CommandArgument.ToString();
                SqlDataSource1.Delete();
                LoadStats(); // Refresh stats
            }
        }

    public string GetShortContent(object content)
        {
    string s = content.ToString();
            if (string.IsNullOrEmpty(s)) return "";
            s = System.Text.RegularExpressions.Regex.Replace(s, "<.*?>", String.Empty);
            return s.Length > 100 ? s.Substring(0, 100) + "..." : s;
        }
    </script>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <div class="mb-5 p-5 glass-card position-relative overflow-hidden" style="animation: fadeInUp 0.8s ease-out;">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="fw-bold display-5 mb-1 text-white">Welcome back, <%: (Session["fname"] !=null ?
                            Session["fname"].ToString() : "" ) %>!</h1>
                    <p class="text-muted lead mb-0">Manage your stories and see how your readers are engaging.
                    </p>
                </div>
                <div class="col-md-4 text-md-end mt-3 mt-md-0">
                    <div class="d-inline-flex gap-3 text-center">
                        <div class="p-3 rounded-4 border border-secondary border-opacity-25"
                            style="background: rgba(255,255,255,0.05);">
                            <div class="h4 fw-bold mb-0 text-white">
                                <asp:Label ID="lblBlogCount" runat="server" Text="0"></asp:Label>
                            </div>
                            <div class="small text-white-50">Blogs</div>
                        </div>
                        <div class="p-3 rounded-4 border border-secondary border-opacity-25"
                            style="background: rgba(255,255,255,0.05);">
                            <div class="h4 fw-bold mb-0 text-white">
                                <asp:Label ID="lblProfileStatus" runat="server" Text=""></asp:Label>
                            </div>
                            <div class="small text-muted fw-bold">Profile</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="h4 fw-bold mb-0 text-white">My Published Posts</h2>
            <a href="addblog.aspx" class="btn btn-primary rounded-pill px-4">
                <i class="fa-solid fa-plus me-2"></i>New Post
            </a>
        </div>

        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1" OnItemCommand="Repeater1_ItemCommand">
            <HeaderTemplate>
                <div class="row">
            </HeaderTemplate>
            <ItemTemplate>
                <div class="col-md-6 col-lg-4 mb-4"
                    style="animation: fadeInUp 0.8s ease-out backwards; animation-delay: <%# (Container.ItemIndex * 0.1) %>s;">
                    <div class="glass-card h-100 d-flex flex-column overflow-hidden border-0 card-hover">
                        <div class="card-body flex-grow-1 p-4">
                            <h3 class="h5 fw-bold text-white mb-2 text-truncate" title='<%# Eval("title") %>'>
                                <%# Eval("title") %>
                            </h3>
                            <div class="d-flex align-items-center mb-3 text-white-50 small">
                                <i class="fa-regular fa-calendar me-2"></i>
                                <%# Eval("postedon", "{0:MMM dd, yyyy}" ) %>
                            </div>
                            <p class="card-text text-gray-300 small" style="color: #cbd5e1;">
                                <%# GetShortContent(Eval("content")) %>
                            </p>
                        </div>
                        <div
                            class="card-footer bg-transparent border-top border-secondary border-opacity-25 d-flex justify-content-between p-3">
                            <div class="btn-group">
                                <a href='<%# "editblog.aspx?bid=" + Eval("bid") %>'
                                    class="btn btn-sm btn-outline-light rounded-pill me-1 px-3">
                                    <i class="fa-regular fa-pen-to-square me-1"></i> Edit
                                </a>
                                <a href='<%# "comments.aspx?bid=" + Eval("bid") %>'
                                    class="btn btn-sm btn-outline-secondary rounded-pill px-3 text-light">
                                    <i class="fa-regular fa-comments me-1"></i> Comments
                                </a>
                            </div>
                            <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete"
                                CommandArgument='<%# Eval("bid") %>'
                                CssClass="btn btn-sm btn-outline-danger rounded-circle"
                                OnClientClick="return confirm('Are you sure you want to delete this blog?');"
                                title="Delete">
                                <i class="fa-regular fa-trash-can"></i>
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                <%# Repeater1.Items.Count==0
                    ? "<div class='col-12'><div class='glass-card p-5 text-center'><div class='mb-3'><i class='fa-solid fa-feather fa-3x text-white-50'></i></div><h3 class='h5 text-white'>No stories yet</h3><p class='text-white-50 mb-3'>Share your first story with the world.</p><a href='addblog.aspx' class='btn btn-primary px-4 rounded-pill'>Write a Story</a></div></div>"
                    : "" %>
                    </div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT [bid], [title], [content], [postedon] FROM [blogs] WHERE ([uid] = @uid) ORDER BY [postedon] DESC"
            DeleteCommand="DELETE FROM [comments] WHERE [bid] = @bid; DELETE FROM [blogs] WHERE [bid] = @bid">
            <SelectParameters>
                <asp:SessionParameter Name="uid" SessionField="uid" Type="Int32" />
            </SelectParameters>
            <DeleteParameters>
                <asp:Parameter Name="bid" Type="Int32" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </asp:Content>