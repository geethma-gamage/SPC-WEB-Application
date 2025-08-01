// Drug.cs
using System;
using System.Collections.Generic;
using System.Data.SqlClient;

namespace Business
{
    public class Drug
    {
        private static readonly string connectionString = @"Server=ROSHANDAMMIKA\SQLEXPRESS;Database=SPC;
            Trusted_Connection=True;TrustServerCertificate=True;";

        public int DrugID { get; set; }
        public string DrugName { get; set; }
        public decimal Price { get; set; }
        public string ManufactureCompany { get; set; } 
        public DateTime ManufactureDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public int Id { get; set; }

        public int Insert()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"INSERT INTO Drugs (DrugName, Price, ManufactureCompany, ManufactureDate, ExpiryDate) 
                               VALUES (@DrugName, @Price, @ManufactureCompany, @ManufactureDate, @ExpiryDate);
                               SELECT SCOPE_IDENTITY();";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DrugName", DrugName);
                    cmd.Parameters.AddWithValue("@Price", Price);
                    cmd.Parameters.AddWithValue("@ManufactureCompany", ManufactureCompany);
                    cmd.Parameters.AddWithValue("@ManufactureDate", ManufactureDate);
                    cmd.Parameters.AddWithValue("@ExpiryDate", ExpiryDate);

                    conn.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
        }

        public int Update()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Drugs 
                               SET DrugName = @DrugName,
                                   Price = @Price,
                                   ManufactureCompany = @ManufactureCompany,
                                   ManufactureDate = @ManufactureDate,
                                   ExpiryDate = @ExpiryDate
                               WHERE DrugID = @DrugID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DrugID", DrugID);
                    cmd.Parameters.AddWithValue("@DrugName", DrugName);
                    cmd.Parameters.AddWithValue("@Price", Price);
                    cmd.Parameters.AddWithValue("@ManufactureCompany", ManufactureCompany);
                    cmd.Parameters.AddWithValue("@ManufactureDate", ManufactureDate);
                    cmd.Parameters.AddWithValue("@ExpiryDate", ExpiryDate);

                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public int Delete()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Drugs WHERE DrugID = @DrugID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DrugID", DrugID);

                    conn.Open();
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public List<string> findDrugByID(int drugID)
        {
            List<string> drugDetails = new List<string>();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT DrugID, DrugName, Price, ManufactureCompany, 
                                ManufactureDate, ExpiryDate 
                                FROM Drugs 
                                WHERE DrugID = @DrugID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DrugID", drugID);

                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                drugDetails.Add(reader["DrugID"].ToString());
                                drugDetails.Add(reader["DrugName"].ToString());
                                drugDetails.Add(reader["Price"].ToString());
                                drugDetails.Add(reader["ManufactureCompany"].ToString());
                                drugDetails.Add(Convert.ToDateTime(reader["ManufactureDate"]).ToString("yyyy-MM-dd"));
                                drugDetails.Add(Convert.ToDateTime(reader["ExpiryDate"]).ToString("yyyy-MM-dd"));
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        throw new Exception($"Error retrieving drug with ID {drugID}: {ex.Message}");
                    }
                }
            }

            return drugDetails;
        }
    }
}

