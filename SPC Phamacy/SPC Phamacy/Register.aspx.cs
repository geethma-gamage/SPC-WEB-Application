 using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class Register : Page
    {
        private const string ConnectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Page load logic if needed
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection conn = new SqlConnection(ConnectionString))
                {
                    conn.Open();
                    string query = @"INSERT INTO tblSuppliers (SupplierName, Email, Phone, CompanyName, Password)
                                   VALUES (@SupplierName, @Email, @Phone, @CompanyName, @Password)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@SupplierName", txtSupplierName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@CompanyName", txtCompany.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                        cmd.ExecuteNonQuery();

                        // Clear form after successful registration
                        ClearForm();
                        Response.Write("<script>alert('Registration successful!');</script>");
                    }
                }
            }
            catch (SqlException ex)
            {
                Response.Write("<script>alert('Database error: " + ex.Message.Replace("'", "\'") + "');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('An error occurred: " + ex.Message.Replace("'", "\'") + "');</script>");
            }
        }

        private void ClearForm()
        {
            txtSupplierName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhone.Text = string.Empty;
            txtCompany.Text = string.Empty;
            txtPassword.Text = string.Empty;
            txtConfirmPassword.Text = string.Empty;
        }
    }
}
