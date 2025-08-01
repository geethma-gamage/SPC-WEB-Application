using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SPC_Phamacy
{
    public partial class PharmacistDetails : System.Web.UI.Page
    {
        string connectionString = 
            "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPharmacistData();
            }
        }

        private void LoadPharmacistData()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT PharmacyID, PharmacyName, Email, PhoneNumber, CompanyOwner FROM Pharmacists", con))
                {
                    try
                    {
                        con.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvphamacist.DataSource = dt;
                        gvphamacist.DataBind();
                    }
                    catch (Exception ex)
                    {
                        // Handle any errors appropriately
                        Response.Write("Error: " + ex.Message);
                    }
                }
            }
        }

        protected void gvphamacist_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string email = gvphamacist.DataKeys[e.RowIndex].Value.ToString();
                string query = "DELETE FROM Pharmacists WHERE Email = @Email";

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        con.Open();
                        int result = cmd.ExecuteNonQuery();
                        con.Close();

                        if (result > 0)
                        {
                            // Successful deletion
                            ScriptManager.RegisterStartupScript(this, GetType(),
                                "DeleteSuccess",
                                "alert('Record deleted successfully!');",
                                true);
                        }
                        else
                        {
                            // No record was deleted
                            ScriptManager.RegisterStartupScript(this, GetType(),
                                "DeleteError",
                                "alert('No record found to delete.');",
                                true);
                        }
                    }
                }

                // Reload the GridView after deletion attempt
                LoadPharmacistData();
            }
            catch (Exception ex)
            {
                // Handle any errors
                ScriptManager.RegisterStartupScript(this, GetType(),
                    "DeleteError",
                    $"alert('Error deleting record: {ex.Message}');",
                    true);
            }
        }
    }
}