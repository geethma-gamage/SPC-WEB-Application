using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.Services;
using Business;

namespace SPC_Phamacy
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    public class DrugManagement : System.Web.Services.WebService
    {
        localhost1.DrugManagement drug = new localhost1.DrugManagement();
        private string connectionString;
        private int id;

        [WebMethod]
        public int insertDrug(string drugName, decimal price, string manufactureCompany, DateTime manufactureDate, DateTime expiryDate)
        {
            try
            {
                Drug drug = new Drug
                {
                    DrugName = drugName,
                    Price = price,
                    ManufactureCompany = manufactureCompany,
                    ManufactureDate = manufactureDate,
                    ExpiryDate = expiryDate
                };
                return drug.Insert();
            }
            catch (Exception ex)
            {
                throw new Exception("Error inserting drug: " + ex.Message);
            }
        }

        [WebMethod]
        public List<string> findDrugByID(int drugID)
        {
            try
            {
                Drug drug = new Drug();
                return drug.findDrugByID(drugID);
            }
            catch (Exception ex)
            {
                throw new Exception("Error finding drug: " + ex.Message);
            }
        }
        [WebMethod]
        public int updateDrug(int drugID, string drugName, decimal price, string manufactureCompany, DateTime manufactureDate, DateTime expiryDate)
        {
            try
            {
                Drug drug = new Drug
                {
                    DrugID = drugID,
                    DrugName = drugName,
                    Price = price,
                    ManufactureCompany = manufactureCompany,
                    ManufactureDate = manufactureDate,
                    ExpiryDate = expiryDate
                };
                return drug.Update();
            }
            catch (Exception ex)
            {
                throw new Exception("Error updating drug: " + ex.Message);
            }
        }

        [WebMethod]
        public int deleteDrug(int id)
        {
            try
            {
                Drug drug = new Drug
                {
                    DrugID = id
                };
                return drug.Delete();
            }
            catch (Exception ex)
            {
                throw new Exception("Error deleting drug: " + ex.Message);
            }
        }

        
        }
    }
