using System;
using System.Data;
using System.Data.SqlClient;

namespace Business
{
    internal class DBOperation
    {
        public DBOperation()
        {
        }

        internal int ExecuteQuery(string sql, SqlParameter[] parameters)
        {
            throw new NotImplementedException();
        }

        internal DataSet ExecuteSelectCommand(string sql)
        {
            throw new NotImplementedException();
        }

        internal DataTable GetDataTable(string sql, SqlParameter[] parameters)
        {
            throw new NotImplementedException();
        }
    }
}