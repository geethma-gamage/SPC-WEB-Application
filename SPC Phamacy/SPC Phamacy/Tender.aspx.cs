using System;
using System.Web.UI;
using System.Configuration;
using System.IO;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace SPC_Phamacy
{
    public partial class Tender : Page
    {
        private string connectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            if (!IsPostBack)
            {
                LoadTenderData();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    using (SqlConnection conn = new SqlConnection(connectionString))
                    {
                        conn.Open();
                        using (SqlCommand cmd = new SqlCommand(@"
                            INSERT INTO SupplierTenders (
                                SupplierName, TenderNumber, ItemCode, ItemDescription, 
                                Quantity, UnitPrice, DeliveryPeriod, Manufacturer, 
                                CountryOfOrigin, TermsAccepted, SubmissionDate, Status)
                            VALUES (
                                @SupplierName, @TenderNumber, @ItemCode, @ItemDescription,
                                @Quantity, @UnitPrice, @DeliveryPeriod, @Manufacturer,
                                @CountryOfOrigin, @TermsAccepted, GETDATE(), 'Pending')
                            SELECT SCOPE_IDENTITY()", conn))
                        {
                            // Add parameters with validation
                            cmd.Parameters.AddWithValue("@SupplierName", SqlDbType.NVarChar).Value = txtSupplierName.Text.Trim();
                            cmd.Parameters.AddWithValue("@TenderNumber", SqlDbType.NVarChar).Value = txtTenderNo.Text.Trim();
                            cmd.Parameters.AddWithValue("@ItemCode", SqlDbType.NVarChar).Value = txtItemCode.Text.Trim();
                            cmd.Parameters.AddWithValue("@ItemDescription", SqlDbType.NVarChar).Value =
                                string.IsNullOrEmpty(txtDescription.Text) ? DBNull.Value : (object)txtDescription.Text.Trim();
                            cmd.Parameters.AddWithValue("@Quantity", SqlDbType.Int).Value = Convert.ToInt32(txtQuantity.Text);
                            cmd.Parameters.AddWithValue("@UnitPrice", SqlDbType.Decimal).Value = Convert.ToDecimal(txtUnitPrice.Text);
                            cmd.Parameters.AddWithValue("@DeliveryPeriod", SqlDbType.Int).Value = Convert.ToInt32(txtDeliveryPeriod.Text);
                            cmd.Parameters.AddWithValue("@Manufacturer", SqlDbType.NVarChar).Value = txtManufacturer.Text.Trim();
                            cmd.Parameters.AddWithValue("@CountryOfOrigin", SqlDbType.NVarChar).Value = ddlCountryOrigin.SelectedValue;
                            cmd.Parameters.AddWithValue("@TermsAccepted", SqlDbType.Bit).Value = chkTerms.Checked;

                            int newTenderId = Convert.ToInt32(cmd.ExecuteScalar());
                            LogTenderSubmission(newTenderId);
                        }
                    }

                    // Show success message
                    ShowMessage("Tender submitted successfully!", "success");

                    // Reload the GridView to show updated data
                    LoadTenderData();

                    // Reset form after successful submission
                    ResetForm();
                }
                catch (Exception ex)
                {
                    ShowMessage("Error submitting tender: " + ex.Message, "error");
                    LogError(ex);
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ResetForm();
        }


        private void ResetForm()
        {
            txtSupplierName.Text = string.Empty;
            txtTenderNo.Text = string.Empty;
            txtItemCode.Text = string.Empty;
            txtDescription.Text = string.Empty;
            txtQuantity.Text = string.Empty;
            txtUnitPrice.Text = string.Empty;
            txtDeliveryPeriod.Text = string.Empty;
            txtManufacturer.Text = string.Empty;
            ddlCountryOrigin.SelectedIndex = 0;
            chkTerms.Checked = false;
            lblMessage.Text = string.Empty;
        }

        private void LoadTenderData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(@"
                        SELECT TOP (1000) 
                            TenderID, SupplierName, TenderNumber, ItemCode, 
                            ItemDescription, Quantity, UnitPrice, DeliveryPeriod,
                            Manufacturer, CountryOfOrigin, TermsAccepted, 
                            SubmissionDate, Status
                        FROM SupplierTenders 
                        ORDER BY SubmissionDate DESC", conn))
                    {
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        Session["TenderData"] = dt;  // Store in session for sorting

                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading tenders: " + ex.Message, "error");
                LogError(ex);
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = type == "success" ? "success-message" : "error";
        }

        private void LogTenderSubmission(int tenderId)
        {
            try
            {
                string logPath = Server.MapPath("~/App_Data/TenderLogs.txt");
                string logMessage = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss} - Tender ID: {tenderId} - Supplier: {txtSupplierName.Text} - Tender No: {txtTenderNo.Text}\n";
                File.AppendAllText(logPath, logMessage);
            }
            catch (Exception ex)
            {
                // Silently log the error without disturbing the user
                LogError(ex);
            }
        }

        private void LogError(Exception ex)
        {
            try
            {
                string logPath = Server.MapPath("~/App_Data/ErrorLogs.txt");
                string logMessage = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss} - Error: {ex.Message}\nStack Trace: {ex.StackTrace}\n\n";
                File.AppendAllText(logPath, logMessage);
            }
            catch
            {
                // If we can't even log the error, there's not much we can do
            }
        }
    }
}