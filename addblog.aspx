<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Add New Blog - YourBlogs" ValidateRequest="false" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>
            <%@ Import Namespace="System.Configuration" %>

                <script runat="server" language="C#">
protected void btnPost_Click(object sender, EventArgs e)
                    {
                        // Ensure user is logged in
                        if (Session["uid"] == null) {
                            lblMsg.CssClass = "alert alert-danger d-block";
                            lblMsg.Text = "You must be logged in to post a blog.";
                            return;
                        }

    int uid;
                        if (!int.TryParse(Session["uid"].ToString(), out uid)) {
                            lblMsg.CssClass = "alert alert-danger d-block";
                            lblMsg.Text = "Invalid user session.";
                            return;
                        }

    // Using ConfigurationManager directly to match other pages logic
    string connStr = Database.ConnectionString;
                        using(SqlConnection con = new SqlConnection(connStr))
                        {
                            try {
                                con.Open();
                                using(SqlCommand cmd = new SqlCommand("addblog", con))
                                {
                                    cmd.CommandType = CommandType.StoredProcedure;
                                    cmd.Parameters.Add("@userid", SqlDbType.Int).Value = uid;
                                    cmd.Parameters.Add("@title", SqlDbType.VarChar, 100).Value = txtTitle.Text;
                                    cmd.Parameters.Add("@text", SqlDbType.Text).Value = txtText.Text;
                                    cmd.ExecuteNonQuery();
                                }

                                // Show success and clear
                                lblMsg.CssClass = "alert alert-success d-block";
                                lblMsg.Text = "Blog posted successfully! <a href='Default.aspx' class='alert-link'>View it here</a>.";
                                txtTitle.Text = "";
                                txtText.Text = "";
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
                    <!-- TinyMCE CDN -->
                    <script src="https://cdn.tiny.cloud/1/no-api-key/tinymce/6/tinymce.min.js"
                        referrerpolicy="origin"></script>
                    <script>
                        tinymce.init({
                            selector: '#<%= txtText.ClientID %>',
                            height: 400,
                            plugins: 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount',
                            toolbar: 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table mergetags | align lineheight | tinycomments | checklist numlist bullist indent outdent | emoticons charmap | removeformat',
                        });
                    </script>

                    <div class="row justify-content-center">
                        <div class="col-lg-10">

                            <asp:Label ID="lblMsg" runat="server" EnableViewState="false"></asp:Label>

                            <div class="glass-card p-5">
                                <div class="d-flex justify-content-between align-items-center mb-4">
                                    <h2 class="h3 fw-bold text-white mb-0">Write a new Story</h2>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label fw-bold text-white-50">Title</label>
                                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control form-control-lg"
                                        placeholder="Enter a catchy title..."></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server"
                                        ControlToValidate="txtTitle" ErrorMessage="Title is required"
                                        CssClass="text-danger small mt-1" Display="Dynamic" />
                                </div>

                                <div class="mb-4">
                                    <label class="form-label fw-bold text-white-50">Content</label>
                                    <asp:TextBox ID="txtText" runat="server" TextMode="MultiLine"
                                        CssClass="form-control" Rows="15"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvText" runat="server" ControlToValidate="txtText"
                                        ErrorMessage="Content is required" CssClass="text-danger small mt-1"
                                        Display="Dynamic" />
                                </div>

                                <div class="d-flex justify-content-end">
                                    <asp:Button ID="btnPost" runat="server" OnClick="btnPost_Click" Text="Publish Story"
                                        CssClass="btn btn-primary px-5 py-2 fw-bold rounded-pill shadow-sm" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Content>