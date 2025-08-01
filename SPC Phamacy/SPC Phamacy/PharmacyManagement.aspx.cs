using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PharmacySystem
{
    public partial class PharmacyManagement : System.Web.UI.Page
    {
        private const string connectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";


        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                LoadDrugs();
                LoadDrugDropdown();
                // Show the Add Order panel by default
                pnlAddOrder.Visible = true;
            }
        }

        private void LoadDrugDropdown()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT DrugID, DrugName FROM Drugs";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        ddlDrugID.Items.Clear();
                        ddlDrugID.Items.Add(new ListItem("-- Select Drug --", "0"));

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string drugID = reader["DrugID"].ToString();
                                string drugName = reader["DrugName"].ToString();
                                ddlDrugID.Items.Add(new ListItem($"{drugName}", drugID));
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowErrorMessage("Error loading drugs: " + ex.Message);
                    }
                }
            }
        }

        protected void ddlDrugID_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Add any specific logic you need when a drug is selected
        }

        protected void btnAddOrder_Click(object sender, EventArgs e)
        {
            pnlAddOrder.Visible = true;
            pnlViewDrugs.Visible = false;
            pnlViewOrders.Visible = false;
        }

        protected void btnViewDrugs_Click(object sender, EventArgs e)
        {
            pnlAddOrder.Visible = false;
            pnlViewDrugs.Visible = true;
            pnlViewOrders.Visible = false;

            // Check if there's search text entered
            string searchTerm = txtDrugSearch.Text.Trim();
            if (!string.IsNullOrEmpty(searchTerm))
            {
                // Search for the specific drug
                SearchDrugs(searchTerm);
            }
            else
            {
                // Just load all drugs if no search term
                LoadDrugs();
            }
        }

        protected void btnViewOrders_Click(object sender, EventArgs e)
        {
            pnlAddOrder.Visible = false;
            pnlViewDrugs.Visible = false;
            pnlViewOrders.Visible = true;
            LoadOrders();
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Redirect to login page after confirmation (confirmation handled by client-side JavaScript)
            Response.Redirect("Login.aspx");
        }

        protected void btnSearchDrugs_Click(object sender, EventArgs e)
        {
            string searchTerm = txtDrugSearch.Text.Trim();

            if (string.IsNullOrEmpty(searchTerm))
            {
                ShowInfoMessage("Please enter a drug name to search.");
                return;
            }

            SearchDrugs(searchTerm);
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtDrugSearch.Text = string.Empty;
            LoadDrugs(); // Reload all drugs
        }

        

        private void LoadDrugs()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Drugs ORDER BY DrugName";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            gvDrugs.DataSource = dt;
                            gvDrugs.DataBind();
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowErrorMessage("Error loading drug inventory: " + ex.Message);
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
    
        private void LoadOrders()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT o.OrderID, d.DrugName, o.Quantity, o.PharmacyName, o.OrderDate 
                    FROM Orders o 
                    INNER JOIN Drugs d ON o.DrugID = d.DrugID 
                    ORDER BY o.OrderDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    try
                    {
                        conn.Open();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            gvOrders.DataSource = dt;
                            gvOrders.DataBind();
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowErrorMessage("Error loading orders: " + ex.Message);
                    }
                }
            }
        }

        protected void btnSubmitOrder_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int pharmacyID;
                int drugID;
                int quantity;

                // Validate Inputs
                if (!int.TryParse(txtPharmacyID.Text, out pharmacyID))
                {
                    ShowErrorMessage("Invalid Pharmacy ID.");
                    return;
                }
                if (!int.TryParse(ddlDrugID.SelectedValue, out drugID) || drugID == 0)
                {
                    ShowErrorMessage("Please select a valid drug.");
                    return;
                }
                if (!int.TryParse(txtQuantity.Text, out quantity) || quantity <= 0)
                {
                    ShowErrorMessage("Invalid Quantity.");
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string insertQuery = @"
                        INSERT INTO Orders (PharmacyID, PharmacyName, DrugID, Quantity, OrderDate) 
                        VALUES (@PharmacyID, @PharmacyName, @DrugID, @Quantity, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                    {
                        try
                        {
                            cmd.Parameters.AddWithValue("@PharmacyID", pharmacyID);
                            cmd.Parameters.AddWithValue("@PharmacyName", txtPharmacyName.Text.Trim());
                            cmd.Parameters.AddWithValue("@DrugID", drugID);
                            cmd.Parameters.AddWithValue("@Quantity", quantity);

                            conn.Open();
                            cmd.ExecuteNonQuery();

                            ClearForm();
                            ShowSuccessMessage("Order submitted successfully!");
                            LoadOrders();
                        }
                        catch (Exception ex)
                        {
                            ShowErrorMessage("Error submitting order: " + ex.Message);
                        }
                    }
                }
            }
        }

        private void ClearForm()
        {
            txtPharmacyID.Text = string.Empty;
            txtPharmacyName.Text = string.Empty;
            ddlDrugID.SelectedIndex = 0;
            txtQuantity.Text = string.Empty;
        }

        private void ShowSuccessMessage(string message)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "SuccessMessage",
                $"alert('{message}');", true);
        }

        private void ShowErrorMessage(string message)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "ErrorMessage",
                $"alert('{message}');", true);
        }

        private void ShowInfoMessage(string message)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "InfoMessage",
                $"alert('{message}');", true);
        }
    }
}