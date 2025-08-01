using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class SupplierLogin : Page
    {
        private const string ConnectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            try
            {
                using (SqlConnection conn = new SqlConnection(ConnectionString))
                {
                    conn.Open();
                    string query = "SELECT SupplierName FROM tblSuppliers WHERE Email = @Email AND Password = @Password";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Password", password);

                        object result = cmd.ExecuteScalar();

                        if (result != null)
                        {
                            Session["SupplierEmail"] = email;
                            Session["SupplierName"] = result.ToString();
                            Response.Redirect("SupplierDashboard.aspx");
                        }
                        else
                        {
                            lblMessage.Text = "Invalid email or password";
                            txtPassword.Text = string.Empty;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Login error occurred";
                txtPassword.Text = string.Empty;
            }
        }
    }
}