<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Explore Blogs - YourBlogs" %>

    <script runat="server">
    protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
            string query = Request.QueryString["q"];
                if (!string.IsNullOrEmpty(query)) {
                    lblTitle.Text = "Search Results for \"" + Server.HtmlEncode(query) + "\"";
                    SqlDataSource1.SelectCommand = "SELECT bid, u.uid, title, [content], fname, postedon FROM blogs b, users u WHERE b.uid = u.uid AND (title LIKE @q OR [content] LIKE @q) ORDER BY bid DESC";
                    SqlDataSource1.SelectParameters.Clear();
                    SqlDataSource1.SelectParameters.Add("q", "%" + query + "%");
                }
                else {
                    lblTitle.Text = "Explore Blogs";
                    // Show other users blogs if logged in, else show all
                    if (Session["uid"] != null) {
                        SqlDataSource1.SelectCommand = "SELECT bid, u.uid, title, [content], fname, postedon FROM blogs b, users u WHERE b.uid = u.uid AND b.uid <> @myuid ORDER BY bid DESC";
                        SqlDataSource1.SelectParameters.Clear();
                        SqlDataSource1.SelectParameters.Add("myuid", Session["uid"].ToString());
                    }
                }
            }
        }

    public string GetShortContent(object content)
        {
        string s = content.ToString();
            if (string.IsNullOrEmpty(s)) return "";
            // Simple HTML strip-like logic
            s = System.Text.RegularExpressions.Regex.Replace(s, "<.*?>", String.Empty);
            return s.Length > 120 ? s.Substring(0, 120) + "..." : s;
        }
    </script>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <div class="mb-5">
            <h1 class="fw-bold display-5 mb-2 text-white">
                <asp:Label ID="lblTitle" runat="server" Text="Explore Blogs"></asp:Label>
            </h1>
            <p class="text-white-50 lead">Discover fresh perspectives from our community.</p>
        </div>

        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
            <HeaderTemplate>
                <div class="row g-4">
            </HeaderTemplate>
            <ItemTemplate>
                <div class="col-md-6 col-lg-4 mb-4">
                    <div class="glass-card h-100 d-flex flex-column border-0 overflow-hidden">
                        <div class="card-body flex-grow-1 p-4">
                            <h3 class="h5 fw-bold mb-3">
                                <a href='<%# "showblog.aspx?bid=" + Eval("bid") %>'
                                    class="text-decoration-none text-white stretched-link">
                                    <%# Eval("title") %>
                                </a>
                            </h3>
                            <p class="text-light opacity-75 small mb-3">
                                <%# GetShortContent(Eval("content")) %>
                            </p>
                            <div class="mt-auto pt-3 border-top border-secondary border-opacity-25 d-flex align-items-center position-relative"
                                style="z-index: 2;">
                                <img src='<%# "https://ui-avatars.com/api/?name=" + Eval("fname") + "&background=random" %>'
                                    class="rounded-circle me-2" width="32" height="32" />
                                <div>
                                    <a href='<%# "showuser.aspx?uid=" + Eval("uid") %>'
                                        class="text-decoration-none fw-bold small text-primary">
                                        <%# Eval("fname") %>
                                    </a>
                                    <div class="text-white-50" style="font-size: 0.75rem;">
                                        <%# Eval("postedon", "{0:MMM dd, yyyy}" ) %>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate>
                <%# Repeater1.Items.Count==0
                    ? "<div class='col-12 text-center py-5'><i class='fa-solid fa-magnifying-glass display-1 text-white-50 mb-3'></i><p class='text-white-50 mt-3'>No blogs found matching your criteria.</p></div>"
                    : "" %>
                    </div>
            </FooterTemplate>
        </asp:Repeater>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            SelectCommand="SELECT bid, u.uid, title, [content], fname, postedon FROM blogs b, users u WHERE b.uid = u.uid ORDER BY bid DESC">
        </asp:SqlDataSource>
    </asp:Content>