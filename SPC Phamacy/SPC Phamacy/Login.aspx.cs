using System;

namespace SPC_Phamacy
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSupplierLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("SupplierLogin.aspx");
        }

        protected void btnUserLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("StaffLogin.aspx");
        }

        protected void btnPharmacistLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("PharmacistLogin.aspx");
        }
    }
}