using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SPC_Phamacy
{
    public partial class supplierpanel_aspx : System.Web.UI.Page
    {
        private string connectionString = @"Data Source=ROSHANDAMMIKA\SQLEXPRESS;Initial Catalog=SPC;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDrugs();
                LoadOrders();
                LoadTenders();
            }
        }

        private void ShowErrorMessage(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "ErrorMessage",
                "alert('" + message + "');", true);
        }

        private void ShowSuccessMessage(string message)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage",
                "alert('" + message + "');", true);
        }


        protected void lnkTenders_Click(object sender, EventArgs e)
        {
            pnlTenders.Visible = true;
            pnlDrugs.Visible = false;

            LoadTenders();
        }

        protected void lnkAddTender_Click(object sender, EventArgs e)
        {
            // Redirect to the Add Tender page
            Response.Redirect("Tender.aspx");
        }

        protected void lnkDrugs_Click(object sender, EventArgs e)
        {
            pnlTenders.Visible = false;
            pnlDrugs.Visible = true;

            LoadDrugs();
        }

        protected void lnkOrder_Click(object sender, EventArgs e)
        {
            pnlTenders.Visible = false;
            pnlDrugs.Visible = false;

            LoadOrders();
        }

        protected void btnSearchDrug_Click(object sender, EventArgs e)
        {
            string searchTerm = txtDrugSearch.Text.Trim();

            if (string.IsNullOrEmpty(searchTerm))
            {
                ShowErrorMessage("Please enter a drug name to search.");
                return;
            }

            SearchDrugs(searchTerm);
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // The confirmation will be handled client-side with JavaScript
            // If the user clicks OK on the confirmation dialog, redirect to Login.aspx
            Response.Redirect("Login.aspx");
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtDrugSearch.Text = "";  // Clear the search text box
            LoadDrugs(); // Reload the grid with all drugs
        }


        private void LoadTenders()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM SupplierTenders", conn))
                {
                    try
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvTenders.DataSource = dt;
                        gvTenders.DataBind();
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('Error loading tenders: " + ex.Message + "');</script>");
                    }
                }
            }
        }

        private void LoadDrugs()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM Drugs", conn))
                {
                    try
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvDrugs.DataSource = dt;
                        gvDrugs.DataBind();
                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('Error loading drugs: " + ex.Message + "');</script>");
                    }
                }
            }
        }

        private void LoadOrders()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM Orders", conn))
                {
                    try
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                    }
                    catch (Exception ex)
                    {
                        Response.Write("<script>alert('Error loading orders: " + ex.Message + "');</script>");
                    }
                }
            }
        }

        private void SearchDrugs(string searchTerm)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Modify the query to only use columns that exist in your database
                string query = @"
            SELECT * FROM Drugs 
            WHERE DrugName LIKE @SearchTerm 
            OR DrugID LIKE @SearchTerm
            ORDER BY DrugName";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");

                        conn.Open();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            // Update grid view
                            gvDrugs.DataSource = dt;
                            gvDrugs.DataBind();

                            if (dt.Rows.Count == 0)
                            {
                                // No results found
                                ShowErrorMessage($"Drug '{searchTerm}' not found in the database.");
                            }
                            else
                            {
                                // Show success message with count of drugs found
                                ShowSuccessMessage($"Found {dt.Rows.Count} drug(s) matching '{searchTerm}'.");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowErrorMessage("Error searching drugs: " + ex.Message);
                    }
                }
            }
        }

        protected void gvTenders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTenders.PageIndex = e.NewPageIndex;
            LoadTenders();
        }

        protected void gvDrugs_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDrugs.PageIndex = e.NewPageIndex;
            LoadDrugs();
        }
    }
}