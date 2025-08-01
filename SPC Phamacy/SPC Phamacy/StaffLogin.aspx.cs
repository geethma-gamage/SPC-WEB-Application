using System;
using System.Data.SqlClient;
using System.Web.Security;

namespace YourNamespace
{
    public partial class StaffLogin : System.Web.UI.Page
    {
        private readonly string connectionString = @"Server=ROSHANDAMMIKA\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear any existing session
                Session.Clear();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = "SELECT StaffID, FullName, Position, Password FROM Staff WHERE Email = @Email";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Get the stored password
                                string storedPassword = reader["Password"].ToString();

                                // Verify password (using the same basic encoding as in registration)
                                // In production, use proper password hashing
                                string encodedPassword = Convert.ToBase64String(
                                    System.Text.Encoding.UTF8.GetBytes(password)
                                );

                                if (storedPassword == encodedPassword)
                                {
                                    // Store user information in session
                                    Session["StaffID"] = reader["StaffID"].ToString();
                                    Session["FullName"] = reader["FullName"].ToString();
                                    Session["Position"] = reader["Position"].ToString();
                                    Session["Email"] = email;

                                    // Create authentication ticket
                                    FormsAuthentication.SetAuthCookie(email, false);

                                    // Redirect to dashboard or home page
                                    Response.Redirect("StaffPanel.aspx", false);
                                    Context.ApplicationInstance.CompleteRequest();
                                }
                                else
                                {
                                    ShowError("Invalid email or password.");
                                }
                            }
                            else
                            {
                                ShowError("Invalid email or password.");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the error in production
                ShowError("An error occurred during login. Please try again.");
            }
        }

        private void ShowError(string message)
        {
            lblError.Text = message;
            lblError.Visible = true;
        }
    }
}