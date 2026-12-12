<%@ Page Language="C#" MasterPageFile="~/MasterPage.master" Title="Edit Blog - YourBlogs" ValidateRequest="false" %>

    <script runat="server" language="C#">
    protected void FormView1_ItemUpdated(object sender, FormViewUpdatedEventArgs e)
        {
            if (e.Exception == null) {
                Response.Redirect("Default.aspx");
            }
        }
    </script>

    <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <!-- TinyMCE CDN -->
        <script src="https://cdn.tiny.cloud/1/no-api-key/tinymce/6/tinymce.min.js" referrerpolicy="origin"></script>
        <script>
            tinymce.init({
                selector: '.tinymce-editor',
                height: 400,
                plugins: 'anchor autolink charmap codesample emoticons image link lists media searchreplace table visualblocks wordcount',
                toolbar: 'undo redo | blocks fontfamily fontsize | bold italic underline strikethrough | link image media table mergetags | align lineheight | tinycomments | checklist numlist bullist indent outdent | emoticons charmap | removeformat',
            });
        </script>

        <div class="row justify-content-center">
            <div class="col-lg-10">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="bid" DataSourceID="SqlDataSource1"
                    DefaultMode="Edit" OnItemUpdated="FormView1_ItemUpdated" RenderOuterTable="false">
                    <EditItemTemplate>
                        <div class="glass-card p-5">
                            <h2 class="h3 fw-bold text-white mb-4">Edit Story</h2>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-white-50">Title</label>
                                <asp:TextBox ID="titleTextBox" runat="server" Text='<%# Bind("title") %>'
                                    CssClass="form-control form-control-lg text-white"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvTitle" runat="server"
                                    ControlToValidate="titleTextBox" ErrorMessage="Title is required"
                                    CssClass="text-danger small mt-1" Display="Dynamic" />
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold text-white-50">Content</label>
                                <!-- Note: Changed Bind("text") to Bind("content") to match DB -->
                                <asp:TextBox ID="textTextBox" runat="server" Text='<%# Bind("content") %>'
                                    TextMode="MultiLine" CssClass="form-control tinymce-editor" Rows="15"></asp:TextBox>
                            </div>

                            <div class="d-flex justify-content-end gap-2">
                                <asp:Button ID="UpdateCancelButton" runat="server" CausesValidation="False"
                                    CommandName="Cancel" Text="Cancel"
                                    CssClass="btn btn-outline-light border-secondary text-white-50 px-4 py-2 rounded-pill fw-bold" />
                                <asp:Button ID="UpdateButton" runat="server" CausesValidation="True"
                                    CommandName="Update" Text="Save Changes"
                                    CssClass="btn btn-primary px-4 py-2 fw-bold rounded-pill shadow-sm" />
                            </div>
                        </div>
                    </EditItemTemplate>

                    <ItemTemplate>
                        <!-- Fallback or read-only view if needed, though DefaultMode is Edit -->
                        <div class="alert alert-warning">
                            You are in View mode. <asp:LinkButton ID="EditButton" runat="server"
                                CausesValidation="False" CommandName="Edit" Text="Edit"></asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:FormView>
            </div>
        </div>

        <!-- Corrected column name 'text' -> 'content' in SQL commands -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            DeleteCommand="DELETE FROM [blogs] WHERE [bid] = @bid"
            InsertCommand="INSERT INTO [blogs] ([bid], [title], [content]) VALUES (@bid, @title, @content)"
            SelectCommand="SELECT [bid], [title], [content] FROM [blogs] WHERE ([bid] = @bid)"
            UpdateCommand="UPDATE [blogs] SET [title] = @title, [content] = @content WHERE [bid] = @bid">
            <UpdateParameters>
                <asp:Parameter Name="title" Type="String" />
                <asp:Parameter Name="content" Type="String" />
                <asp:Parameter Name="bid" Type="Int32" />
            </UpdateParameters>
            <SelectParameters>
                <asp:QueryStringParameter Name="bid" QueryStringField="bid" Type="Int32" />
            </SelectParameters>
        </asp:SqlDataSource>
    </asp:Content>