<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Comments - YourBlogs" %>

    <script runat="server" language="C#">
    protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                // Check if bid is present
                if (Request.QueryString["bid"] == null)
                    Response.Redirect("Default.aspx");
            }
        }
    </script>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2 class="h3 fw-bold text-white mb-0">Comments</h2>
                    <a href="Default.aspx"
                        class="btn btn-outline-light btn-sm rounded-pill border-secondary border-opacity-50 text-white-50">
                        <i class="fa-solid fa-arrow-left me-2"></i>Back to Blogs
                    </a>
                </div>

                <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
                    <ItemTemplate>
                        <div class="glass-card mb-3 border-0">
                            <div class="card-body p-4">
                                <div class="d-flex justify-content-between mb-2">
                                    <h5 class="fw-bold mb-0 text-white">
                                        <i class="fa-regular fa-user-circle me-2 text-primary"></i>
                                        <%# Eval("email") %>
                                    </h5>
                                    <small class="text-white-50">
                                        <%# Eval("postedon", "{0:MMM dd, yyyy HH:mm}" ) %>
                                    </small>
                                </div>
                                <p class="card-text text-light opacity-75">
                                    <%# Eval("text") %>
                                </p>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        <%# Repeater1.Items.Count==0
                            ? "<div class='alert alert-info bg-transparent text-white border-secondary text-center'>No comments yet. Be the first to verify!</div>"
                            : "" %>
                    </FooterTemplate>
                </asp:Repeater>

                <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    SelectCommand="SELECT [email], [text], [postedon] FROM [comments] WHERE ([bid] = @bid) ORDER BY [postedon] DESC">
                    <SelectParameters>
                        <asp:QueryStringParameter Name="bid" QueryStringField="bid" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
    </asp:Content>