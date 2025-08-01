using System;
using System.Data;
using System.Web.UI;

namespace SPC_Phamacy
{
    public partial class Product : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProductData();
            }
        }

        private void BindProductData()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("MedicineName");
            dt.Columns.Add("Price");

            dt.Rows.Add("Paracetamol", "50.00");
            dt.Rows.Add("Amoxicillin", "120.00");
            dt.Rows.Add("Vitamin C", "80.00");
            dt.Rows.Add("Aspirin", "100.00");
            dt.Rows.Add("Vitemin E", "1500.00");

            gvProducts.DataSource = dt;
            gvProducts.DataBind();
        }
    }
}
