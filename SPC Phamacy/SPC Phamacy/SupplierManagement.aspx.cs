using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace YourNamespace
{
    public partial class SupplierManagement : System.Web.UI.Page
    {
        string connStr = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSuppliers();
            }
        }

        private void LoadSuppliers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    // Updated query with correct columns
                    SqlDataAdapter da = new SqlDataAdapter("SELECT Email, SupplierName, Phone, CompanyName, Password FROM tblSuppliers", conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    System.Diagnostics.Debug.WriteLine("Rows Loaded: " + dt.Rows.Count);

                    gvSuppliers.DataSource = dt;
                    gvSuppliers.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error: " + ex.Message);
            }
        }

        protected void gvSuppliers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvSuppliers.EditIndex = e.NewEditIndex;
            LoadSuppliers();
        }

        protected void gvSuppliers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                GridViewRow row = gvSuppliers.Rows[e.RowIndex];
                string email = gvSuppliers.DataKeys[e.RowIndex].Value.ToString();
                string supplierName = ((TextBox)row.Cells[1].Controls[0]).Text;
                string phone = ((TextBox)row.Cells[2].Controls[0]).Text;
                string companyName = ((TextBox)row.Cells[3].Controls[0]).Text;
                string password = ((TextBox)row.Cells[4].Controls[0]).Text;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE tblSuppliers SET SupplierName=@Name, Phone=@Phone, CompanyName=@Company, Password=@Password WHERE Email=@Email", conn);
                    cmd.Parameters.AddWithValue("@Name", supplierName);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Company", companyName);
                    cmd.Parameters.AddWithValue("@Password", password);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                gvSuppliers.EditIndex = -1;
                LoadSuppliers();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Update Error: " + ex.Message);
            }
        }

        protected void gvSuppliers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvSuppliers.EditIndex = -1;
            LoadSuppliers();
        }

        protected void gvSuppliers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string email = gvSuppliers.DataKeys[e.RowIndex].Value.ToString();

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM tblSuppliers WHERE Email=@Email", conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadSuppliers();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Delete Error: " + ex.Message);
            }
        }
    }
}
