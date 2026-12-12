<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="User Profile - YourBlogs" %>

  <script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
      if (Request.QueryString["uid"] == null)
        Response.Redirect("Default.aspx");
    }
  </script>

  <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="row justify-content-center">
      <div class="col-md-6">
        <asp:FormView ID="FormView1" runat="server" DataSourceID="SqlDataSource1" RenderOuterTable="false">
          <ItemTemplate>
            <div class="glass-card overflow-hidden">
              <div class="card-header bg-transparent border-bottom border-secondary border-opacity-25 text-center py-5">
                <div class="display-1 mb-2">
                  <%# Eval("photo").ToString()=="y" ? "<img src='photos/" + Eval("uid")
                    + ".jpg' class='rounded-circle shadow border border-4 border-secondary' style='width:150px; height:150px; object-fit:cover;' />"
                    : "<i class='fa-regular fa-circle-user text-white-50'></i>" %>
                </div>
                <h2 class="fw-bold text-white">
                  <%# Eval("fname") %>
                </h2>
                <p class="mb-0 text-white-50"><i class="fa-regular fa-envelope me-1"></i>
                  <%# Eval("email") %>
                </p>
              </div>
              <div class="card-body p-5">
                <h5 class="fw-bold text-primary mb-3">About</h5>
                <p class="lead text-light opacity-75">
                  <%# string.IsNullOrEmpty(Eval("profile").ToString()) ? "No profile information available." :
                    Eval("profile") %>
                </p>

                <hr class="my-4 border-secondary" />

                <div class="d-grid">
                  <a href="Default.aspx"
                    class="btn btn-outline-light border-secondary text-white-50 fw-bold rounded-pill">
                    <i class="fa-solid fa-arrow-left me-2"></i>Back to Home
                  </a>
                </div>
              </div>
            </div>
          </ItemTemplate>
        </asp:FormView>
      </div>
    </div>

    <!-- Corrected Query: removed lname, occupation, location, dj -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
      SelectCommand="SELECT uid, [fname], [email], [profile], [photo] FROM [users] WHERE ([uid] = @uid)">
      <SelectParameters>
        <asp:QueryStringParameter Name="uid" QueryStringField="uid" Type="Int32" />
      </SelectParameters>
    </asp:SqlDataSource>
  </asp:Content>