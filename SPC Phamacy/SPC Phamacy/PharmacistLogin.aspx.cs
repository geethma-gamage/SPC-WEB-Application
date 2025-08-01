using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class PharmacistLogin : System.Web.UI.Page
    {
        private string connectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable unobtrusive validation mode
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                // Clear any existing session
                Session.Clear();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        string query = "SELECT PharmacyID, PharmacyName, Password FROM Pharmacists WHERE Email = @Email";

                        using (SqlCommand cmd = new SqlCommand(query, conn))
                        {
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    string storedPassword = reader["Password"].ToString();
                                    string inputPassword = HashPassword(txtPassword.Text.Trim());

                                    if (storedPassword == inputPassword)
                                    {
                                        // Store user info in session
                                        Session["PharmacyID"] = reader["PharmacyID"].ToString();
                                        Session["PharmacyName"] = reader["PharmacyName"].ToString();
                                        Session["UserEmail"] = txtEmail.Text.Trim();

                                        // Redirect to management page
                                        Response.Redirect("PharmacyManagement.aspx");
                                    }
                                    else
                                    {
                                        ShowError("Invalid password");
                                    }
                                }
                                else
                                {
                                    ShowError("Email not found");
                                }
                            }
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowError("Login failed: " + ex.Message);
                }
            }
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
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