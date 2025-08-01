using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using Business;

namespace SPC_Phamacy
{
    /// <summary>
    /// Summary description for SupplierManagement
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class SupplierManagement : System.Web.Services.WebService
    {

        [WebMethod]

        public int insertSupplier(int supplierID, string companyName, string email, string phone)
        {
            try
            {
                Supplier supplier = new Supplier
                {
                    SupplierID = supplierID,
                    CompanyName = companyName,
                    Email = email,
                    Phone = phone
                };
                return supplier.Insert();
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public Supplier findSupplierByID(int id)
        {
            try
            {
                return Supplier.FindById(id);
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int updateSupplier(int supplierID, string companyName, string email, string phone)
        {
            try
            {
                Supplier supplier = new Supplier
                {
                    SupplierID = supplierID,
                    CompanyName = companyName,
                    Email = email,
                    Phone = phone
                };
                return supplier.Update();
            }
            catch
            {
                throw;
            }
        }

        [WebMethod]
        public int deleteSupplier(int id)
        {
            try
            {
                Supplier supplier = new Supplier
                {
                    SupplierID = id
                };
                return supplier.Delete();
            }
            catch
            {
                throw;
            }
        }

    }
}
