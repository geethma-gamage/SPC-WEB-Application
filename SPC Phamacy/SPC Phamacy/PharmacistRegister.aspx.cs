using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class PharmacistRegister : System.Web.UI.Page

    {
        private string connectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // The PharmacyID field is now user-editable, so we do not generate a fixed value.
                txtphamacyID.Enabled = true;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();

                        // Check if PharmacyID already exists
                        string checkPharmacyIDQuery = "SELECT COUNT(*) FROM Pharmacists WHERE PharmacyID = @PharmacyID";
                        using (SqlCommand checkCmd = new SqlCommand(checkPharmacyIDQuery, conn))
                        {
                            checkCmd.Parameters.AddWithValue("@PharmacyID", txtphamacyID.Text.Trim());
                            int idCount = (int)checkCmd.ExecuteScalar();
                            if (idCount > 0)
                            {
                                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                    "alert('This Pharmacy ID is already in use. Please choose another one.');", true);
                                return;
                            }
                        }

                        // Check if email exists
                        string checkEmailQuery = "SELECT COUNT(*) FROM Pharmacists WHERE Email = @Email";
                        using (SqlCommand checkCmd = new SqlCommand(checkEmailQuery, conn))
                        {
                            checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            int emailCount = (int)checkCmd.ExecuteScalar();
                            if (emailCount > 0)
                            {
                                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                    "alert('This email is already registered.');", true);
                                return;
                            }
                        }

                        // Insert new pharmacist
                        string insertQuery = @"INSERT INTO Pharmacists 
                            (PharmacyID, PharmacyName, Email, PhoneNumber, CompanyOwner, Password) 
                            VALUES 
                            (@PharmacyID, @PharmacyName, @Email, @PhoneNumber, @CompanyOwner, @Password)";

                        using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                        {
                            cmd.Parameters.AddWithValue("@PharmacyID", txtphamacyID.Text.Trim());
                            cmd.Parameters.AddWithValue("@PharmacyName", txtphamacyName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text.Trim());
                            cmd.Parameters.AddWithValue("@CompanyOwner", txtCompany.Text.Trim());
                            cmd.Parameters.AddWithValue("@Password", HashPassword(txtPassword.Text.Trim()));

                            cmd.ExecuteNonQuery();

                            // Show success message and redirect
                            ClientScript.RegisterStartupScript(this.GetType(), "alert",
                                "alert('Registration successful!'); window.location='Login.aspx';", true);
                        }
                    }
                }
                catch (Exception ex)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        $"alert('Registration failed: {ex.Message}');", true);
                }
            }
        }

        private string HashPassword(string password)
        {
            using (var sha256 = System.Security.Cryptography.SHA256.Create())
            {
                var hashedBytes = sha256.ComputeHash(System.Text.Encoding.UTF8.GetBytes(password));
                return Convert.ToBase64String(hashedBytes);
            }
        }
    }
}
