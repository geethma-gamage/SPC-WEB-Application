using System.Data.SqlClient;
using System.Data;
using Business;
using System;

public class Supplier
{
    public string SupplierId { get; set; }
    public string CompanyName { get; set; }
    public string Email { get; set; }
    public string Phone { get; set; }
    public int SupplierID { get; set; }

    private readonly string connectionString = @"Server=ROSHANDAMMIKA\SQLEXPRESS;Database=SPC;Trusted_Connection=True;TrustServerCertificate=True;";

    public int Insert()
    {
        string sql = "INSERT INTO Suppliers (SupplierId, CompanyName, Email, Phone) VALUES (@SupplierId, @CompanyName, @Email, @Phone)";
        SqlParameter[] parameters = {
            new SqlParameter("@SupplierId", SupplierId),
            new SqlParameter("@CompanyName", CompanyName),
            new SqlParameter("@Email", Email),
            new SqlParameter("@Phone", Phone)
        };
        return new DBOperation().ExecuteQuery(sql, parameters);
    }

    public int Update()
    {
        string sql = "UPDATE Suppliers SET CompanyName = @CompanyName, Email = @Email, Phone = @Phone WHERE SupplierId = @SupplierId";
        SqlParameter[] parameters = {
            new SqlParameter("@SupplierId", SupplierId),
            new SqlParameter("@CompanyName", CompanyName),
            new SqlParameter("@Email", Email),
            new SqlParameter("@Phone", Phone)
        };
        return new DBOperation().ExecuteQuery(sql, parameters);
    }

    public int Delete()
    {
        string sql = "DELETE FROM Suppliers WHERE SupplierId = @SupplierId";
        SqlParameter[] parameters = {
            new SqlParameter("@SupplierId", SupplierId)
        };
        return new DBOperation().ExecuteQuery(sql, parameters);
    }

    public static Supplier FindById(string id)
    {
        string sql = "SELECT * FROM Suppliers WHERE SupplierId = @SupplierId";
        SqlParameter[] parameters = {
            new SqlParameter("@SupplierId", id)
        };

        DataTable dt = new DBOperation().GetDataTable(sql, parameters);

        if (dt.Rows.Count > 0)
        {
            DataRow row = dt.Rows[0];
            return new Supplier
            {
                SupplierId = row["SupplierId"].ToString(),
                CompanyName = row["CompanyName"].ToString(),
                Email = row["Email"].ToString(),
                Phone = row["Phone"].ToString()
            };
        }
        return null;
    }

    public static Supplier FindById(int id)
    {
        throw new NotImplementedException();
    }
}