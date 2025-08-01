using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PharmacySystem
{
    public partial class StaffPanel : System.Web.UI.Page
    {
        private string connectionString = @"Data Source=ROSHANDAMMIKA\SQLEXPRESS;Initial Catalog=SPC;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetActivePanel(pnlWelcome);
            }
        }

        private void LoadPharmacists()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT PharmacyID, PharmacyName, Email, PhoneNumber, CompanyOwner FROM Pharmacists", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvPharmacist.DataSource = dt;
                        gvPharmacist.DataBind();
                    }
                }
                ShowSuccessMessage("Pharmacist details loaded successfully!");
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading pharmacist details: " + ex.Message);
            }
        }

        protected void gvPharmacist_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvPharmacist.PageIndex = e.NewPageIndex;
            LoadPharmacists();
        }

        protected void gvPharmacist_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string email = gvPharmacist.DataKeys[e.RowIndex].Value.ToString();
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Pharmacists WHERE Email = @Email", conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        conn.Open();
                        int result = cmd.ExecuteNonQuery();
                        if (result > 0)
                        {
                            ShowSuccessMessage("Pharmacist deleted successfully!");
                            LoadPharmacists(); // Reload the grid
                        }
                        else
                        {
                            ShowErrorMessage("Failed to delete pharmacist.");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error deleting pharmacist: " + ex.Message);
            }
        }


        // Add new LoadSuppliers method
        private void LoadSuppliers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT Email, SupplierName, Phone, CompanyName FROM tblSuppliers", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvSuppliers.DataSource = dt;
                        gvSuppliers.DataBind();
                    }
                }
                ShowSuccessMessage("Suppliers loaded successfully!");
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading suppliers: " + ex.Message);
            }
        }


        private void LoadTenders()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM SupplierTenders", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvTenders.DataSource = dt;
                        gvTenders.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading tenders: " + ex.Message);
            }
        }




        private void LoadDrugs()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Drugs", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvDrugs.DataSource = dt;
                        gvDrugs.DataBind();
                    }
                }
                ShowSuccessMessage("Drugs loaded successfully!");
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading drugs: " + ex.Message);
            }
        }

        private void LoadOrders()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"SELECT * From Orders", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvOrders.DataSource = dt;
                        gvOrders.DataBind();
                    }
                }
                ShowSuccessMessage("Orders loaded successfully!");
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading orders: " + ex.Message);
            }
        }

        private void LoadStock()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * From Stock", conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        gvStock.DataSource = dt;
                        gvStock.DataBind();
                    }
                }
                ShowSuccessMessage("Stock details loaded successfully!");
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error loading stock details: " + ex.Message);
            }
        }





        // Add these two methods for error handling
        private void ShowSuccessMessage(string message)
        {
            lblSuccess.Text = message;
            lblSuccess.Visible = true;
            lblMessage.Visible = false;
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
            lblSuccess.Visible = false;
        }

        private void SetActivePanel(Panel activePanel)
        {
            pnlWelcome.CssClass = "content-card panel";
            pnlDrugs.CssClass = "content-card panel";
            pnlOrders.CssClass = "content-card panel";
            pnlStock.CssClass = "content-card panel";
            pnlTender.CssClass = "content-card panel";
            pnlSuppliers.CssClass = "content-card panel";
            pnlPharmacist.CssClass = "content-card panel"; // Add this line

            activePanel.CssClass = "content-card panel active";
        }

        protected void gvTenders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTenders.PageIndex = e.NewPageIndex;
            LoadTenders(); // Reload tenders after page index change
        }



        protected void gvDrugs_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDrugs.PageIndex = e.NewPageIndex;
            LoadDrugs();
        }

        protected void gvOrders_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvOrders.PageIndex = e.NewPageIndex;
            LoadOrders();
        }

        protected void gvStock_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvStock.PageIndex = e.NewPageIndex;
            LoadStock();
        }

        protected void btnViewTenders_Click(object sender, EventArgs e)
        {
            LoadTenders(); // Load the tenders from the database
            SetActivePanel(pnlTender); // Make the tenders panel active
        }
        protected void btnSupplierManagement_Click(object sender, EventArgs e)
        {
            LoadSuppliers();
            SetActivePanel(pnlSuppliers);
        }

        protected void gvSuppliers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                string email = gvSuppliers.DataKeys[e.RowIndex].Value.ToString();
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Suppliers WHERE Email = @Email", conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        conn.Open();
                        int result = cmd.ExecuteNonQuery();
                        if (result > 0)
                        {
                            ShowSuccessMessage("Supplier deleted successfully!");
                            LoadSuppliers(); // Reload the grid
                        }
                        else
                        {
                            ShowErrorMessage("Failed to delete supplier.");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage("Error deleting supplier: " + ex.Message);
            }
        }
        protected void btnPharmacistManagement_Click(object sender, EventArgs e)
        {
            LoadPharmacists();
            SetActivePanel(pnlPharmacist);
        }




        protected void btnDrugAdd_Click(object sender, EventArgs e)
        {
            Response.Redirect("DrugsAdd.aspx");
        }
        protected void btnViewSuppliers_Click(object sender, EventArgs e)
        {
            // Redirect to the SupplierManagement.aspx page
            Response.Redirect("SupplierManagement.aspx");
        }



        protected void btnOrderView_Click(object sender, EventArgs e)
        {
            LoadOrders();
            SetActivePanel(pnlOrders);
        }

        protected void btnViewDrugs_Click(object sender, EventArgs e)
        {
            LoadDrugs();
            SetActivePanel(pnlDrugs);
        }

        protected void btnStockManage_Click(object sender, EventArgs e)
        {
            Response.Redirect("StockAdd.aspx");
        }

        protected void btnViewStock_Click(object sender, EventArgs e)
        {
            LoadStock();
            SetActivePanel(pnlStock);
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
        // Add these methods to your StaffPanel.aspx.cs file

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

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtDrugSearch.Text = string.Empty;
            LoadDrugs();
            SetActivePanel(pnlDrugs);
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


    }
}