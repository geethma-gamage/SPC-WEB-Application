using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PharmacySystem
{
    public partial class PharmacistManagement : System.Web.UI.Page
    {
        // Update the connection string with your server details
        private string connectionString = @"Data Source=ROSHANDAMMIKA\SQLEXPRESS;Initial Catalog=SPC;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPharmacists();
            }
        }

        private void LoadPharmacists()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT PharmacyID, PharmacyName, Email, PhoneNumber, CompanyOwner FROM Pharmacists", conn))
                {
                    try
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvPharmacists.DataSource = dt;
                        gvPharmacists.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading data: " + ex.Message;
                    }
                }
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"INSERT INTO Pharmacists (PharmacyName, Email, PhoneNumber, CompanyOwner, Password) 
                               VALUES (@PharmacyName, @Email, @PhoneNumber, @CompanyOwner, @Password)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        cmd.Parameters.AddWithValue("@PharmacyName", txtPharmacyName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@CompanyOwner", txtCompanyOwner.Text.Trim());
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        lblMessage.Text = "Pharmacy added successfully!";
                        ClearForm();
                        LoadPharmacists();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error saving data: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            if (string.IsNullOrEmpty(txtPharmacyId.Text))
            {
                lblMessage.Text = "Please select a pharmacy to update.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Pharmacists 
                               SET PharmacyName = @PharmacyName, 
                                   Email = @Email, 
                                   PhoneNumber = @PhoneNumber, 
                                   CompanyOwner = @CompanyOwner";

                // Only update password if a new one is provided
                if (!string.IsNullOrEmpty(txtPassword.Text))
                {
                    query += ", Password = @Password";
                }

                query += " WHERE PharmacyID = @PharmacyID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        cmd.Parameters.AddWithValue("@PharmacyID", Convert.ToInt32(txtPharmacyId.Text));
                        cmd.Parameters.AddWithValue("@PharmacyName", txtPharmacyName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                        cmd.Parameters.AddWithValue("@CompanyOwner", txtCompanyOwner.Text.Trim());

                        if (!string.IsNullOrEmpty(txtPassword.Text))
                        {
                            cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                        }

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        lblMessage.Text = "Pharmacy updated successfully!";
                        ClearForm();
                        LoadPharmacists();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error updating data: " + ex.Message;
                    }
                }
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPharmacyId.Text))
            {
                lblMessage.Text = "Please select a pharmacy to delete.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Pharmacists WHERE PharmacyID = @PharmacyID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        cmd.Parameters.AddWithValue("@PharmacyID", Convert.ToInt32(txtPharmacyId.Text));

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        lblMessage.Text = "Pharmacy deleted successfully!";
                        ClearForm();
                        LoadPharmacists();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error deleting data: " + ex.Message;
                    }
                }
            }
        }

        protected void gvPharmacists_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvPharmacists.SelectedRow;
            txtPharmacyId.Text = row.Cells[0].Text;
            txtPharmacyName.Text = row.Cells[1].Text;
            txtEmail.Text = row.Cells[2].Text;
            txtPhoneNumber.Text = row.Cells[3].Text;
            txtCompanyOwner.Text = row.Cells[4].Text;
            txtPassword.Text = string.Empty; // Clear password field for security
        }

        protected void gvPharmacists_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int pharmacyId = Convert.ToInt32(gvPharmacists.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Pharmacists WHERE PharmacyID = @PharmacyID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        cmd.Parameters.AddWithValue("@PharmacyID", pharmacyId);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        lblMessage.Text = "Pharmacy deleted successfully!";
                        LoadPharmacists();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error deleting data: " + ex.Message;
                    }
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        private void ClearForm()
        {
            txtPharmacyId.Text = string.Empty;
            txtPharmacyName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtPhoneNumber.Text = string.Empty;
            txtCompanyOwner.Text = string.Empty;
            txtPassword.Text = string.Empty;
            lblMessage.Text = string.Empty;
        }
    }
}