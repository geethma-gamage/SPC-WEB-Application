using System;

namespace SPC_Pharmacy
{
    public partial class PharmacyServices : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlServiceDetails.Visible = false;
            }
        }

        protected void btnPrescription_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Prescription Services", @"Our prescription services include:
                • Professional medication dispensing
                • Prescription verification and safety checks
                • Drug interaction monitoring
                • Insurance processing
                • Refill management
                • Electronic prescription handling
                • Medication synchronization
                • Home delivery options");
        }

        protected void btnMedReview_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Medication Review", @"Our medication review service provides:
                • Comprehensive medication assessment
                • One-on-one consultation with pharmacist
                • Drug interaction check
                • Side effect management advice
                • Medication optimization recommendations
                • Written medication action plan
                • Follow-up consultations
                • Documentation for healthcare providers");
        }

        protected void btnScreening_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Health Screening Services", @"Available health screening services:
                • Blood pressure monitoring
                • Blood glucose testing
                • Cholesterol screening
                • Body mass index (BMI) assessment
                • Bone density screening
                • A1C testing for diabetes
                • Cardiovascular risk assessment
                • Health status reports");
        }

        protected void btnVaccination_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Vaccination Services", @"We offer various vaccination services:
                • Seasonal flu shots
                • Travel vaccines
                • Routine immunizations
                • COVID-19 vaccines
                • Pneumonia vaccines
                • Shingles vaccines
                • Vaccine documentation
                • Vaccination certificates");
        }

        protected void btnSupplies_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Medical Supplies", @"Our medical supplies include:
                • Mobility aids
                • Wound care supplies
                • Diabetes care products
                • Blood pressure monitors
                • Compression stockings
                • First aid supplies
                • Home medical equipment
                • Personal protective equipment");
        }

        protected void btnAdvice_Click(object sender, EventArgs e)
        {
            ShowServiceDetails("Health Advice", @"Our health advice services include:
                • Medication counseling
                • Lifestyle recommendations
                • Disease management advice
                • Nutrition guidance
                • Weight management support
                • Smoking cessation support
                • Mental health resources
                • Wellness programs");
        }

        private void ShowServiceDetails(string title, string details)
        {
            lblServiceTitle.Text = title;
            lblServiceDetails.Text = details;
            pnlServiceDetails.Visible = true;
        }
    }
}