<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Read Story - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Web.Configuration" %>

                <script runat="server" language="C#">
    protected void btnAdd_Click(object sender, EventArgs e)
                    {
        string connStr = Database.ConnectionString;
                        using(SqlConnection con = new SqlConnection(connStr))
                        {
                            try {
                                con.Open();
                SqlCommand cmd = new SqlCommand("addcomment", con);
                                cmd.CommandType = CommandType.StoredProcedure;
                                cmd.Parameters.Add("@bid", SqlDbType.Int).Value = Request.QueryString["bid"];
                                cmd.Parameters.Add("@email", SqlDbType.VarChar, 100).Value = txtEmail.Text;
                                cmd.Parameters.Add("@text", SqlDbType.Text).Value = txtText.Text;
                                cmd.ExecuteNonQuery();

                                lblMsg.CssClass = "alert alert-success d-block";
                                lblMsg.Text = "Comment posted! Thank you.";
                                txtText.Text = "";
                                // Refresh comments list
                                RepeaterComments.DataBind();
                            }
                            catch (Exception ex)
                            {
                                lblMsg.CssClass = "alert alert-danger d-block";
                                lblMsg.Text = "Error: " + ex.Message;
                            }
                        }
                    }
                </script>

                <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                    <div class="row justify-content-center">
                        <div class="col-lg-8">
                            <!-- Blog Content -->
                            <asp:FormView ID="FormView1" runat="server" DataKeyNames="bid" DataSourceID="SqlDataSource1"
                                RenderOuterTable="false">
                                <ItemTemplate>
                                    <article class="blog-post mb-5 text-white">
                                        <h1 class="fw-bold mb-3 display-5 text-white">
                                            <%# Eval("title") %>
                                        </h1>
                                        <div class="d-flex align-items-center mb-4 text-white-50">
                                            <i class="fa-regular fa-user-circle me-2"></i>
                                            <span class="me-3">By <%# Eval("fname")%></span>
                                            <i class="fa-regular fa-calendar me-2"></i>
                                            <span>
                                                <%# Eval("postedon", "{0:MMM dd, yyyy}" ) %>
                                            </span>
                                        </div>
                                        <div class="blog-content fs-5 lh-lg text-gray-300" style="color: #cbd5e1;">
                                            <%# Eval("content") %>
                                        </div>
                                    </article>
                                </ItemTemplate>
                            </asp:FormView>

                            <hr class="my-5 border-secondary" />

                            <!-- Comments Section -->
                            <section class="comments-section">
                                <h3 class="fw-bold mb-4 text-white">Comments</h3>

                                <asp:Repeater ID="RepeaterComments" runat="server" DataSourceID="SqlDataSourceComments">
                                    <ItemTemplate>
                                        <div class="glass-card mb-3 border-0">
                                            <div class="card-body p-4">
                                                <div class="d-flex justify-content-between mb-2">
                                                    <h6 class="fw-bold mb-0 text-white">
                                                        <%# Eval("email") %>
                                                    </h6>
                                                    <small class="text-white-50">
                                                        <%# Eval("postedon", "{0:MMM dd, yyyy}" ) %>
                                                    </small>
                                                </div>
                                                <p class="card-text mb-0 text-light opacity-75">
                                                    <%# Eval("text") %>
                                                </p>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>

                                <asp:SqlDataSource ID="SqlDataSourceComments" runat="server"
                                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                    SelectCommand="SELECT [email], [text], [postedon] FROM [comments] WHERE ([bid] = @bid) ORDER BY [postedon] DESC">
                                    <SelectParameters>
                                        <asp:QueryStringParameter Name="bid" QueryStringField="bid" Type="Int32" />
                                    </SelectParameters>
                                </asp:SqlDataSource>

                                <!-- Add Comment Form -->
                                <div class="glass-card mt-5">
                                    <div class="card-body p-4">
                                        <h4 class="fw-bold mb-3 text-white">Leave a response</h4>
                                        <asp:Label ID="lblMsg" runat="server" EnableViewState="false" />

                                        <div class="mb-3">
                                            <label class="form-label fw-bold text-white-50">Email</label>
                                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                                                placeholder="Your email address"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                                ControlToValidate="txtEmail" ErrorMessage="Email is required"
                                                CssClass="text-danger small mt-1" Display="Dynamic" />
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label fw-bold text-white-50">Message</label>
                                            <asp:TextBox ID="txtText" runat="server" CssClass="form-control"
                                                TextMode="MultiLine" Rows="4" placeholder="What are your thoughts?">
                                            </asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvText" runat="server"
                                                ControlToValidate="txtText" ErrorMessage="Comment cannot be empty"
                                                CssClass="text-danger small mt-1" Display="Dynamic" />
                                        </div>
                                        <asp:Button ID="btnAdd" runat="server" OnClick="btnAdd_Click"
                                            Text="Post Comment"
                                            CssClass="btn btn-primary px-4 fw-bold rounded-pill shadow-sm" />
                                    </div>
                                </div>
                            </section>
                        </div>
                    </div>

                    <!-- Data Source for Blog -->
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        SelectCommand="SELECT bid, title, postedon, content, fname FROM users u, blogs b WHERE u.uid = b.uid AND bid = @bid">
                        <SelectParameters>
                            <asp:QueryStringParameter Name="bid" QueryStringField="bid" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </asp:Content>