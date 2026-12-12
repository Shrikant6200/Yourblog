<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Change Photo - YourBlogs" %>
    <%@ Import Namespace="System.Data" %>
        <%@ Import Namespace="System.Data.SqlClient" %>

            <script runat="server">
    protected void btnSubmit_Click(object sender, EventArgs e)
                {
                    if (!FileUpload1.HasFile) {
                        lblMsg.Text = "Please select a photo file.";
                        lblMsg.CssClass = "text-danger fw-bold";
                        return;
                    }

        string connStr = Database.ConnectionString;
                    using(SqlConnection con = new SqlConnection(connStr))
                    {
                        try {
                // Save file
                string filename = Request.MapPath("photos/" + Session["uid"].ToString() + ".jpg");
                            FileUpload1.SaveAs(filename);

                            con.Open();
                // Use Parameterized Query
                SqlCommand cmd = new SqlCommand("UPDATE users SET photo = 'y' WHERE uid = @uid", con);
                            cmd.Parameters.AddWithValue("@uid", Session["uid"]);
                
                int rows = cmd.ExecuteNonQuery();

                            if (rows == 1) {
                                lblMsg.Text = "Photo uploaded successfully!";
                                lblMsg.CssClass = "text-success fw-bold";
                            }
                            else {
                                lblMsg.Text = "Could not update database.";
                                lblMsg.CssClass = "text-danger";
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
                <div class="row justify-content-center">
                    <div class="col-md-6 col-lg-5">
                        <div class="glass-card p-5">
                            <div class="text-center mb-4">
                                <h2 class="fw-bold text-white">Change Profile Photo</h2>
                                <p class="text-white-50">Upload a new picture for your profile.</p>
                            </div>

                            <asp:Label ID="lblMsg" runat="server" CssClass="d-block mb-3 text-center"></asp:Label>

                            <div class="mb-3">
                                <label class="form-label fw-bold text-white-50">Select Image</label>
                                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
                                <div class="form-text text-white-50">Supported formats: .jpg. Max size: 2MB.</div>
                            </div>

                            <div class="d-grid">
                                <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Upload Photo"
                                    CssClass="btn btn-primary fw-bold py-2 rounded-pill shadow-sm" />
                            </div>

                            <div class="text-center mt-3">
                                <a href="changeprofile.aspx" class="text-decoration-none small text-white-50">Back to
                                    Profile</a>
                            </div>
                        </div>
                    </div>
                </div>
            </asp:Content>