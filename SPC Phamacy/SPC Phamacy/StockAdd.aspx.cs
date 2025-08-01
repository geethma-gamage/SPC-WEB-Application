using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class StockAdd : System.Web.UI.Page
    {
        // Connection string - update with your database details
        private string connectionString = "Server=ROSHANDAMMIKA\\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ClearForm();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("INSERT INTO Stock (ItemName, Quantity, Price, Supplier, ManufactureDate, ExpiryDate) " +
     "VALUES (@ItemName, @Quantity, @Price, @Supplier, @ManufactureDate, @ExpiryDate)", conn))
                    {
                        // Remove StockID
                        cmd.Parameters.AddWithValue("@ItemName", txtItemName.Text);
                        cmd.Parameters.AddWithValue("@Quantity", Convert.ToInt32(txtQuantity.Text));
                        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                        cmd.Parameters.AddWithValue("@Supplier", txtSupplier.Text);
                        cmd.Parameters.AddWithValue("@ManufactureDate", Convert.ToDateTime(txtManufactureDate.Text));
                        cmd.Parameters.AddWithValue("@ExpiryDate", Convert.ToDateTime(txtExpiryDate.Text));

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }

                }
                ShowMessage("Stock added successfully!", true);
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("UPDATE Stock SET ItemName=@ItemName, Quantity=@Quantity, " +
                        "Price=@Price, Supplier=@Supplier, ManufactureDate=@ManufactureDate, ExpiryDate=@ExpiryDate " +
                        "WHERE StockID=@StockID", conn))
                    {
                        cmd.Parameters.AddWithValue("@StockID", txtStockID.Text);
                        cmd.Parameters.AddWithValue("@ItemName", txtItemName.Text);
                        cmd.Parameters.AddWithValue("@Quantity", Convert.ToInt32(txtQuantity.Text));
                        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text));
                        cmd.Parameters.AddWithValue("@Supplier", txtSupplier.Text);
                        cmd.Parameters.AddWithValue("@ManufactureDate", Convert.ToDateTime(txtManufactureDate.Text));
                        cmd.Parameters.AddWithValue("@ExpiryDate", Convert.ToDateTime(txtExpiryDate.Text));

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        if (rowsAffected > 0)
                            ShowMessage("Stock updated successfully!", true);
                        else
                            ShowMessage("Stock ID not found.", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("DELETE FROM Stock WHERE StockID=@StockID", conn))
                    {
                        cmd.Parameters.AddWithValue("@StockID", txtStockID.Text);

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();
                        if (rowsAffected > 0)
                        {
                            ShowMessage("Stock deleted successfully!", true);
                            ClearForm();
                        }
                        else
                            ShowMessage("Stock ID not found.", false);
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        protected void btnFind_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Stock WHERE StockID=@StockID", conn))
                    {
                        cmd.Parameters.AddWithValue("@StockID", txtStockID.Text);

                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtItemName.Text = reader["ItemName"].ToString();
                                txtQuantity.Text = reader["Quantity"].ToString();
                                txtPrice.Text = reader["Price"].ToString();
                                txtSupplier.Text = reader["Supplier"].ToString();
                                txtManufactureDate.Text = Convert.ToDateTime(reader["ManufactureDate"]).ToString("yyyy-MM-dd");
                                txtExpiryDate.Text = Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd");
                                ShowMessage("Stock found!", true);
                            }
                            else
                            {
                                ShowMessage("Stock ID not found.", false);
                                ClearForm();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, false);
            }
        }

        private void ClearForm()
        {
            txtStockID.Text = "";
            txtItemName.Text = "";
            txtQuantity.Text = "";
            txtPrice.Text = "";
            txtSupplier.Text = "";
            txtManufactureDate.Text = "";
            txtExpiryDate.Text = "";
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isSuccess ? "message success" : "message error";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtStockID.ID = "";
            txtQuantity.Text = "";
            txtSupplier.Text = "";
            txtPrice.Text= "";
            txtItemName.Text = "";
            txtManufactureDate.Text= "";
            txtExpiryDate.Text = "";
            lblMessage.Text = "";
            txtStockID.Focus();

        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("StaffPanel.aspx");
        }
    }
}