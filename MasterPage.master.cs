using System;
using System.Web;
using System.Web.UI;
using System.Web.Security;

namespace YourBlogs
{
    // Inheriting from System.Web.UI.MasterPage fixes the 'Context' errors 
    public partial class MasterPage : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Use 'Context.Session' for maximum compatibility
            if (Context.Session != null && Context.Session["fname"] != null)
            {
                lblUser.Text = Context.Session["fname"].ToString();
                pnlLoggedIn.Visible = true;
                pnlLoggedOut.Visible = false;
            }
            else
            {
                pnlLoggedIn.Visible = false;
                pnlLoggedOut.Visible = true;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Context.Session.Abandon();
            System.Web.Security.FormsAuthentication.SignOut();
            Response.Redirect("~/login.aspx");
        }
    }
}