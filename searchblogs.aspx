<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Search Blogs - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Web.Configuration" %>
                <%@ Import Namespace="System.Collections.Generic" %>

                    <script runat="server" language="C#">
    protected void btnSearch_Click(object sender, EventArgs e)
                        {
        string sql = "SELECT u.uid, bid, title, fname, postedon FROM users u, blogs b WHERE u.uid = b.uid";

                            // Use a list to hold parameters.
                            List < SqlParameter > parameters = new List < SqlParameter > ();

                            if (!string.IsNullOrEmpty(txtTitle.Text)) {
                                sql += " AND title LIKE @title";
                                parameters.Add(new SqlParameter("@title", "%" + txtTitle.Text + "%"));
                            }

                            if (!string.IsNullOrEmpty(txtAuthor.Text)) {
                                sql += " AND fname LIKE @fname";
                                parameters.Add(new SqlParameter("@fname", "%" + txtAuthor.Text + "%"));
                            }

                            if (!string.IsNullOrEmpty(txtFromDate.Text)) {
                                // Simple string check, ideally parse date
                                sql += " AND postedon >= @fromDate";
                                parameters.Add(new SqlParameter("@fromDate", txtFromDate.Text));
                            }

                            if (!string.IsNullOrEmpty(txtToDate.Text)) {
                                sql += " AND postedon <= @toDate";
                                parameters.Add(new SqlParameter("@toDate", txtToDate.Text));
                            }

                            sql += " ORDER BY postedon DESC";

        string connStr = Database.ConnectionString;
                            using(SqlConnection con = new SqlConnection(connStr))
                            {
                                try {
                                    con.Open();
                SqlCommand cmd = new SqlCommand(sql, con);
                                    cmd.Parameters.AddRange(parameters.ToArray());

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                                    da.Fill(ds, "blogs");

                                    Repeater1.DataSource = ds.Tables[0];
                                    Repeater1.DataBind();

                                    if (ds.Tables[0].Rows.Count == 0)
                                        lblMsg.Text = "No results found.";
                                    else
                                        lblMsg.Text = "";
                                }
                                catch (Exception ex) {
                                    lblMsg.Text = "Error: " + ex.Message;
                                }
                            }
                        }
                    </script>

                    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
                        <div class="row justify-content-center">
                            <div class="col-lg-8">
                                <h2 class="h3 fw-bold text-center mb-4 text-white">Search Stories</h2>

                                <div class="glass-card p-4 mb-5">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-white-50">Title</label>
                                            <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control"
                                                placeholder="Blog title..."></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-white-50">Author</label>
                                            <asp:TextBox ID="txtAuthor" runat="server" CssClass="form-control"
                                                placeholder="Writer's name..."></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-white-50">From Date</label>
                                            <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control"
                                                placeholder="mm/dd/yyyy" TextMode="Date"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label fw-bold text-white-50">To Date</label>
                                            <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control"
                                                placeholder="mm/dd/yyyy" TextMode="Date"></asp:TextBox>
                                        </div>
                                        <div class="col-12 mt-4 text-center">
                                            <asp:Button ID="btnSearch" runat="server" OnClick="btnSearch_Click"
                                                Text="Search"
                                                CssClass="btn btn-primary px-5 py-2 fw-bold rounded-pill shadow-sm" />
                                        </div>
                                    </div>
                                </div>

                                <asp:Label ID="lblMsg" runat="server"
                                    CssClass="text-danger d-block text-center mb-3 fw-bold" />

                                <asp:Repeater ID="Repeater1" runat="server">
                                    <ItemTemplate>
                                        <div class="glass-card mb-3 border-0">
                                            <div class="card-body p-4">
                                                <h3 class="h5 fw-bold"><a
                                                        href='<%# "showblog.aspx?bid=" + Eval("bid") %>'
                                                        class="text-decoration-none text-white stretched-link">
                                                        <%# Eval("title") %>
                                                    </a></h3>
                                                <div class="text-white-50 small mb-2">
                                                    By <a href='<%# "showuser.aspx?uid=" + Eval("uid") %>'
                                                        class="text-decoration-none text-primary fw-bold"
                                                        style="position: relative; z-index: 2;">
                                                        <%# Eval("fname") %>
                                                    </a>
                                                    &bull; <%# Eval("postedon", "{0:MMM dd, yyyy}" ) %>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </asp:Content>