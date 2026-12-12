<%@ Page Language="C#" %>
    <%@ Import Namespace="System.Data.SqlClient" %>
        <%@ Import Namespace="System.Web.Configuration" %>

            <script runat="server">
    protected void Page_Load(object sender, EventArgs e)
                {
        string connStr = WebConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;
                    Response.Write("<h3>Database Migration Debug Tool</h3>");
                    Response.Write("<p>Connection String: " + connStr + "</p>");

                    using(SqlConnection con = new SqlConnection(connStr))
                    {
                        try {
                            con.Open();
                            Response.Write("<p style='color:green'>[SUCCESS] Connected to database.</p>");

                // 1. Check if 'users' table exists
                SqlCommand checkTable = new SqlCommand("SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'users'", con);
                int tableExists = (int)checkTable.ExecuteScalar();
                            if (tableExists == 0) {
                                Response.Write("<p style='color:red'>[ERROR] Table 'users' does not exist!</p>");
                                return;
                            }
                            Response.Write("<p style='color:green'>[INFO] Table 'users' found.</p>");

                            // 2. Add is_verified
                            try {
                    string sql1 = "IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('users') AND name = 'is_verified') " +
                                    "ALTER TABLE users ADD is_verified BIT DEFAULT 0 NOT NULL;";
                    SqlCommand cmd1 = new SqlCommand(sql1, con);
                                cmd1.ExecuteNonQuery();
                                Response.Write("<p style='color:green'>[SUCCESS] 'is_verified' column check/add complete.</p>");
                            } catch (Exception ex) {
                                Response.Write("<p style='color:orange'>[WARNING] Error adding 'is_verified': " + ex.Message + "</p>");
                            }

                            // 3. Add verification_token
                            try {
                    string sql2 = "IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('users') AND name = 'verification_token') " +
                                    "ALTER TABLE users ADD verification_token NVARCHAR(100);";
                    SqlCommand cmd2 = new SqlCommand(sql2, con);
                                cmd2.ExecuteNonQuery();
                                Response.Write("<p style='color:green'>[SUCCESS] 'verification_token' column check/add complete.</p>");
                            } catch (Exception ex) {
                                Response.Write("<p style='color:orange'>[WARNING] Error adding 'verification_token': " + ex.Message + "</p>");
                            }

                            // 4. Update existing users
                            try {
                    string sql3 = "UPDATE users SET is_verified = 1 WHERE is_verified IS NULL;";
                    SqlCommand cmd3 = new SqlCommand(sql3, con);
                    int rows = cmd3.ExecuteNonQuery();
                                Response.Write("<p style='color:green'>[SUCCESS] Set is_verified=1 for " + rows + " existing users.</p>");
                            } catch (Exception ex) {
                                Response.Write("<p style='color:orange'>[WARNING] Error updating existing users: " + ex.Message + "</p>");
                            }

                            Response.Write("<h4 style='color:blue'>Migration Complete! Please try the registration/login page again.</h4>");
                        }
                        catch (Exception ex)
                        {
                            Response.Write("<p style='color:red'>[CRITICAL ERROR] " + ex.Message + "</p>");
                            Response.Write("<pre>" + ex.StackTrace + "</pre>");
                        }
                    }
                }
            </script>