// DrugsAdd.aspx.cs
using System;
using System.Collections.Generic;
using System.Web.Services;
using Business;
using SPC_Phamacy;

namespace SPC
{
    public partial class DrugsAdd : System.Web.UI.Page
    {
        private readonly DrugManagement drugService = new DrugManagement();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ClearForm();
            }
        }

        protected void btnAddDrug_Click(object sender, EventArgs e)
        {
            try
            {
                int result = drugService.insertDrug(
                    txtDrugName.Text.Trim(),
                    decimal.Parse(txtPrice.Text),
                    txtManufacturer.Text.Trim(),
                    DateTime.Parse(txtManufactureDate.Text),
                    DateTime.Parse(txtExpiryDate.Text)
                );

                if (result > 0)
                {
                    ShowMessage("Drug added successfully!", true);
                    ClearForm();
                }
                else
                {
                    ShowMessage("Failed to add drug.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Add All Details", false);
            }
        }

        protected void btnUpdateDrug_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtDrugID.Text))
            {
                ShowMessage("Please enter a Drug ID to update.", false);
                return;
            }

            try
            {
                int result = drugService.updateDrug(
                    int.Parse(txtDrugID.Text),
                    txtDrugName.Text.Trim(),
                    decimal.Parse(txtPrice.Text),
                    txtManufacturer.Text.Trim(),
                    DateTime.Parse(txtManufactureDate.Text),
                    DateTime.Parse(txtExpiryDate.Text)
                );

                if (result > 0)
                {
                    ShowMessage("Drug updated successfully!", true);
                    ClearForm();
                }
                else
                {
                    ShowMessage("Drug not found.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error updating drug: " + ex.Message, false);
            }
        }

        protected void btnDeleteDrug_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtDrugID.Text))
            {
                ShowMessage("Please enter a Drug ID to delete.", false);
                return;
            }

            try
            {
                int result = drugService.deleteDrug(int.Parse(txtDrugID.Text));

                if (result > 0)
                {
                    ShowMessage("Drug deleted successfully!", true);
                    ClearForm();
                }
                else
                {
                    ShowMessage("Drug not found.", false);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error deleting drug: " + ex.Message, false);
            }
        }

        protected void btnFindDrug_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtDrugID.Text))
            {
                ShowMessage("Please enter a Drug ID to search.", false);
                return;
            }

            try
            {
                int drugId = Convert.ToInt32(txtDrugID.Text);
                List<string> drugDetails = drugService.findDrugByID(drugId);

                if (drugDetails != null && drugDetails.Count > 0)
                {
                    // Populate the form fields with the found drug details
                    txtDrugName.Text = drugDetails[1];
                    txtPrice.Text = drugDetails[2];
                    txtManufacturer.Text = drugDetails[3];
                    txtManufactureDate.Text = DateTime.Parse(drugDetails[4]).ToString("yyyy-MM-dd");
                    txtExpiryDate.Text = DateTime.Parse(drugDetails[5]).ToString("yyyy-MM-dd");

                    ShowMessage("Drug found successfully!", true);
                }
                else
                {
                    ShowMessage("Drug not found.", false);
                    ClearForm();
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error finding drug: " + ex.Message, false);
            }
        }

        private void ShowMessage(string message, bool isSuccess)
        {
            lblMessage.Text = message;
            lblMessage.Visible = isSuccess;
            lblError.Text = message;
            lblError.Visible = !isSuccess;
        }

        private void ClearForm()
        {
            txtDrugID.Text = string.Empty;
            txtDrugName.Text = string.Empty;
            txtPrice.Text = string.Empty;
            txtManufacturer.Text = string.Empty;
            txtManufactureDate.Text = string.Empty;
            txtExpiryDate.Text = string.Empty;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtDrugID.Text = "";
            txtDrugName.Text = "";
            txtExpiryDate.Text = "";
            txtManufactureDate.Text = "";
            txtManufacturer.Text = "";
            txtPrice.Text = "";
            lblMessage.Text = "";
            txtDrugID.Focus();

        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("StaffPanel.aspx");

        }
    }
}


    
