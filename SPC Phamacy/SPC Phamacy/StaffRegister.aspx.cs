using System;
using System.Data.SqlClient;
using System.Text.RegularExpressions;

namespace YourNamespace
{
    public partial class staffRegister : System.Web.UI.Page
    {
        // Connection string
        private readonly string connectionString = @"Server=ROSHANDAMMIKA\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Any initialization code if needed
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate input
                if (!ValidateInput())
                {
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"INSERT INTO Staff (FullName, Address, ContactNumber, Position, Email, Password) 
                                   VALUES (@FullName, @Address, @ContactNumber, @Position, @Email, @Password)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@ContactNumber", txtContact.Text.Trim());
                        cmd.Parameters.AddWithValue("@Position", txtPosition.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", HashPassword(txtPassword.Text.Trim())); // In production, use proper password hashing

                        cmd.ExecuteNonQuery();
                    }
                }

                // Clear form after successful registration
                ClearForm();
                // Show success message
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Registration successful!');", true);
            }
            catch (Exception ex)
            {
                // Log the error in production
                ClientScript.RegisterStartupScript(this.GetType(), "alert", $"alert('Registration failed: {ex.Message}');", true);
            }
        }

        private bool ValidateInput()
        {
            // Validate email format
            string emailPattern = @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$";
            if (!Regex.IsMatch(txtEmail.Text.Trim(), emailPattern))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a valid email address.');", true);
                return false;
            }

            // Validate password match
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Passwords do not match.');", true);
                return false;
            }

            // Validate password strength
            if (txtPassword.Text.Length < 6)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Password must be at least 6 characters long.');", true);
                return false;
            }

            // Validate phone number (basic validation)
            if (!Regex.IsMatch(txtContact.Text.Trim(), @"^\d{10}$"))
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please enter a valid 10-digit contact number.');", true);
                return false;
            }

            return true;
        }

        private string HashPassword(string password)
        {
            // In production, use a proper password hashing algorithm like bcrypt
            // This is just a basic example
            return Convert.ToBase64String(System.Text.Encoding.UTF8.GetBytes(password));
        }

        private void ClearForm()
        {
            txtFullName.Text = string.Empty;
            txtAddress.Text = string.Empty;
            txtContact.Text = string.Empty;
            txtPosition.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPassword.Text = string.Empty;
            txtConfirmPassword.Text = string.Empty;
        }
    }
}