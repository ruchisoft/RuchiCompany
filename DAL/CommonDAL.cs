using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;


namespace DAL
{
    public class CommonDAL
    {        
        SqlTransaction sTran = null;
        SqlConnection sCon = null;
        public SqlDataReader getDataReader(String strSql, ref string strErrorMsg)
        {
            SqlDataReader dr = null;


            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                dr = SqlHelper.ExecuteReader(sCon, CommandType.Text, strSql);

            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message.ToString();
            }
            finally
            {
                //if (sCon.State == ConnectionState.Open)
                //{
                //    sCon.Close();
                //}
            }
            return dr;
        }
        public int ExecuteScaler(string strSql, ref string strErrorMsg)
        {
            int intStatus = 0;
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intStatus = (int)SqlHelper.ExecuteScalar(sCon, CommandType.Text, strSql);
            }
            catch (SqlException ex)
            {
                string str = ex.Message;
                strErrorMsg = ex.Message; ;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intStatus;
        }


        //----------    ADDED BY VINAY KUMAR SINGH-----------

        public int ExecuteScalerSp(string strSql,SqlParameter[] spar, ref string strErrorMsg)
        {
            int intStatus = 0;
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
               object Status = SqlHelper.ExecuteScalar(sCon,CommandType.StoredProcedure, strSql, spar);
            }
            catch (SqlException ex)
            {
               strErrorMsg = ex.Message;

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intStatus;
        }

        public DataSet getDataSetSpar(string strSql, SqlParameter[] spar)
        {
            DataSet ds = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                ds = SqlHelper.ExecuteDataset(sTran, CommandType.StoredProcedure, strSql, spar);
                sTran.Commit();
            }
            catch (SqlException ex)
            {
                string str = ex.Message;
                sTran.Rollback();
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return ds;
        }
        //----------------------END ------------------------

        //-ADDED BY VINAY KUMAR SINGH ON 31 JAN TO GET DATATABLE BY PASSING SP

        public DataTable getDataTableSPNOSPAR(string strSqlPC)
        {
            DataSet ds = null;
            DataTable dt = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                ds = SqlHelper.ExecuteDataset(sCon, CommandType.StoredProcedure, strSqlPC);
                if (ds.Tables.Count > 0)
                {
                    dt = ds.Tables[0];
                }

            }
            catch (SqlException ex)
            {
                string str = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return dt;
        }
        //-----------------------------VINAY'S  END HERE------


        //-by vinay----------
        public void ExcuteSqlSp(string strSql,SqlParameter[] spar, ref string strErrorMsg )
        {
            
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                SqlHelper.ExecuteNonQuery(sCon,strSql,spar);


            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message;
                
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
        }
        //---------end---------------


        public int InsertForSQL(string strSql, ref string strErrorMsg)
        {
            int intResult = 0;
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intResult = SqlHelper.ExecuteNonQuery(sCon, CommandType.Text, strSql);

            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intResult;
        }


        //------added by vinay on 18 may 07

        public int ExecuteNonQueryStr(string strSql, ref string strErrorMsg)
        {
            int intResult = 0;
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intResult = SqlHelper.ExecuteNonQuery(sCon, CommandType.Text, strSql);
            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intResult;
        }


        //----ends


        public SqlDataReader getDataReaderSP(String strSqlPC, SqlParameter[] spar)
        {
            SqlDataReader dr = null;
            sCon = GetConnection();

            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                dr = SqlHelper.ExecuteReader(sCon, CommandType.StoredProcedure, strSqlPC, spar);

            }
            catch (SqlException ex)
            {

            }
            finally
            {
                //if (sCon.State == ConnectionState.Open)
                //{
                //    sCon.Close();
                //}
            }
            return dr;
        }

        public bool IsExistDAL(string strSql)
        {
            int intResult = 0;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intResult = (int)SqlHelper.ExecuteScalar(sCon, CommandType.Text, strSql);

            }
            catch (SqlException ex)
            {
            
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                    sCon.Dispose();
                    sCon = null;
                }
            }

            if (intResult > 0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }


        public SqlConnection GetConnection()
        {
            string strConnect = ConfigurationSettings.AppSettings["connectionString"];
            sCon = new SqlConnection(strConnect);
            return sCon;
        }

        public SqlDataAdapter GetAdapter(string str)
        {
            SqlDataAdapter da = new SqlDataAdapter(str, GetConnection());
            return da;
        }

        public SqlCommand GetCommand(string str)
        {
            SqlCommand cmd = new SqlCommand(str, GetConnection());
            cmd.Connection.Open();
            return cmd;
        }

        public DataSet getDataSet(string strSql)
        {
            DataSet ds = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                ds = SqlHelper.ExecuteDataset(sTran, CommandType.Text, strSql);
                sTran.Commit();
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return ds;
        }
        public DataSet getDataSet(string strSql,ref string strErrorMsg)
        {
            DataSet ds = null;
            
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                ds = SqlHelper.ExecuteDataset(sTran, CommandType.Text, strSql);
                sTran.Commit();
            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message;
                sTran.Rollback();

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return ds;
        }
        public DataTable getDataTable(string strSql)
        {
            DataSet ds = null;
            DataTable dt = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                ds = SqlHelper.ExecuteDataset(sTran, CommandType.Text, strSql);
                if (ds.Tables.Count > 0)
                {
                    dt = ds.Tables[0];
                }
                sTran.Commit();
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return dt;
        }
        public DataTable getDataTable(string strSql,ref string strErrorMsg)
        {
            DataSet ds = null;
            DataTable dt = null;
            
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                ds = SqlHelper.ExecuteDataset(sTran, CommandType.Text, strSql);
                if (ds.Tables.Count > 0)
                {
                    dt = ds.Tables[0];
                }
                sTran.Commit();
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
                strErrorMsg = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return dt;
        }
        public DataTable getDataTableSP(string strSqlPC, SqlParameter[] spar)
        {
            DataSet ds = null;
            DataTable dt = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                ds = SqlHelper.ExecuteDataset(sCon, CommandType.StoredProcedure, strSqlPC, spar);
                if (ds.Tables.Count > 0)
                {
                    dt = ds.Tables[0];
                }

            }
            catch (SqlException ex)
            {

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return dt;
        }

        //----------------------added by vinay to get data table , show error msg

        public DataTable getDataTableSP(string strSqlPC, SqlParameter[] spar, ref string errorMsg)
        {
            DataSet ds = null;
            DataTable dt = null;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                ds = SqlHelper.ExecuteDataset(sCon, CommandType.StoredProcedure, strSqlPC, spar);
                if (ds.Tables.Count > 0)
                {
                    dt = ds.Tables[0];
                }

            }
            catch (Exception ex)
            {
                errorMsg = "Error : " + ex.Message;

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return dt;
        }


        //------------------------------------------------------------------------

        public int UpdateTable(string strProcName, SqlParameter[] spar,  ref string strMsg ,ref int intReturn )
        {
            int intResult = 0;
            SqlTransaction sTran = null;
            string strError = null;
            sCon = GetConnection();

            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                intResult = SqlHelper.ExecuteNonQuery(sTran, CommandType.StoredProcedure, strProcName, spar);
                
                if (intResult == 0)
                {
                    intReturn = -1;
                    sTran.Rollback();
                    
                }
                else
                {
                    sTran.Commit();
                    intReturn = 1;
                }
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
                intReturn = 0;
                strMsg = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sTran.Dispose();
                    sCon.Close();
                    sCon.Dispose();
                }
            }

            return intResult;
        }

        public int UpdateTable(string strProcName, SqlParameter[] spar)
        {
            int intResult = 0;
            SqlTransaction sTran = null;
            string strError = null;
            sCon = GetConnection();

            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                intResult = SqlHelper.ExecuteNonQuery(sTran, CommandType.StoredProcedure, strProcName, spar);

                if (intResult == 0)
                {
                    sTran.Rollback();
                }
                else
                {
                    sTran.Commit();
                }
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
                strError = ex.Message;

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                    sCon.Dispose();
                    sCon = null;
                }
            }
            return intResult;
        }
        public int UpdateTable(string strProcName, SqlParameter[] spar,ref string strErrorMsg)
        {
            int intResult = 0;
            SqlTransaction sTran = null;
            string strError = null;
            

            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                sTran = sCon.BeginTransaction(IsolationLevel.Serializable);
                intResult = SqlHelper.ExecuteNonQuery(sTran, CommandType.StoredProcedure, strProcName, spar);

                if (intResult == 0)
                {
                    sTran.Rollback();
                }
                else
                {
                    sTran.Commit();
                }
            }
            catch (SqlException ex)
            {
                sTran.Rollback();
                strErrorMsg = ex.Message;

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                    sCon.Dispose();
                    sCon = null;
                }
            }
            return intResult;
        }

        public int InsertForSP(string strSqlPC, SqlParameter[] spar)
        {
            int intResult=0;
            sCon = GetConnection();
            try
            {
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intResult = SqlHelper.ExecuteNonQuery(sCon, CommandType.StoredProcedure, strSqlPC, spar);
      
            }
            catch (SqlException ex)
            {

            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intResult;
        }
        public int InsertForSP(string strSqlPC, SqlParameter[] spar,ref string strErrorMsg)
        {
            int intResult = 0;
            
            try
            {
                sCon = GetConnection();
                if (sCon.State != ConnectionState.Open)
                {
                    sCon.Open();
                }
                intResult = SqlHelper.ExecuteNonQuery(sCon, CommandType.StoredProcedure, strSqlPC, spar);

            }
            catch (SqlException ex)
            {
                strErrorMsg = ex.Message;
            }
            finally
            {
                if (sCon.State == ConnectionState.Open)
                {
                    sCon.Close();
                }
            }
            return intResult;
        }
        
        SqlConnection mCon=null;
        SqlDataAdapter mDa;
        SqlCommand mCom;
        private void CloseConnection()
        {
            if (mCon.State == ConnectionState.Open)
            {
                mCon.Close();
            }
        }
        private void OpenConnection()
        {
            if (mCon.State == ConnectionState.Closed)
            {
                mCon.Open();
            }
        }

        private void DisposeConnection()
        {
            if (mCon != null)
            {
                mCon.Dispose();
                mCon = null;
            }
        }

        public bool IsExist(string strSql)
        {
            OpenConnection();
            mCom.CommandText = strSql;
            mCom.CommandType = CommandType.Text;
            int intResult = (int)mCom.ExecuteScalar();
            CloseConnection();
            DisposeConnection();
            if (intResult > 0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        public int ExecuteSql(string strSql, ref string strError)
        {
            int intResult;
            OpenConnection();
            mCom.CommandText = strSql;
            mCom.CommandType = CommandType.Text;
            intResult = mCom.ExecuteNonQuery();
            CloseConnection();
            DisposeConnection();
            return intResult;
        }


        /*	
        string strCon="";

        public DataUtility()
        {
            strCon=ConfigurationSettings.AppSettings["connectionString"];
        }

        public SqlConnection GetConnection()
        {
            SqlConnection con=new SqlConnection(strCon);
            con.Open();
            return con;
        }
		
        public SqlDataAdapter GetAdapter(string str)
        {
            SqlDataAdapter da=new SqlDataAdapter(str,GetConnection());
            return da;
        }
		
        public SqlCommand GetCommand(string str)
        {
            SqlCommand da=new SqlCommand(str,GetConnection());
            return da;
        }
		
        private void CloseConnection()
        {
            if(mCon.State==ConnectionState.Open)
            {
                mCon.Close();
            }
        }
		
        private void DisposeConnection()
        {
            if(mCon!=null)
            {
                mCon.Dispose();
                mCon=null;
            }		
        }
		
        public bool IsExist( string strSql )
        {
            OpenConnection();
            mCom.CommandText=strSql;
            mCom.CommandType=CommandType.Text;
            int intResult=(int)mCom.ExecuteScalar();
            CloseConnection();
            DisposeConnection();		
            if(intResult>0)
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        public int ExecuteSql(string strSql)
        {
            int intResult;
            OpenConnection();
            mCom.CommandText=strSql;
            mCom.CommandType=CommandType.Text;
            intResult=mCom.ExecuteNonQuery();			
            CloseConnection();
            DisposeConnection();
            return intResult;
        }

        public DataTable GetDataTable(string strSql)
        {
            OpenConnection();
            DataTable dt=new DataTable();
            mDa=new SqlDataAdapter(strSql,mCon);
            mDa.Fill(dt);							
            CloseConnection();
            DisposeConnection();
            return dt;		
        }

        public int ExecuteSP(string strSp,SqlParameter[] arSpPar)
        {
            int intResult;
            OpenConnection();
            mCom.CommandType=CommandType.StoredProcedure;
            mCom.CommandText=strSp;
            foreach(SqlParameter spr in arSpPar)
            {
                mCom.Parameters.Add(spr);
            }
            intResult=mCom.ExecuteNonQuery();
            CloseConnection();
            DisposeConnection();
            return intResult;
        }

        public DataTable GetDataTableSP(string strSp)
        {
            OpenConnection();
            DataTable dt=new DataTable();
            mCom.CommandText=strSp;
            mCom.CommandType=CommandType.StoredProcedure;
            mDa=new SqlDataAdapter(strSp,mCon);
            mDa.Fill(dt);							
            CloseConnection();
            DisposeConnection();
            return dt;		
        }
		
        public DataTable GetDataTableSPPar(string strSp,string par)
        {
            OpenConnection();
            DataTable dt=new DataTable();
            mCom.CommandText=strSp;
            mCom.CommandType=CommandType.StoredProcedure;
            SqlParameter pGroup=new SqlParameter("@groupname",par.ToString());
            mCom.Parameters.Add(pGroup);
            mCom.Connection=mCon;
            mDa=new SqlDataAdapter(mCom);
            mDa.Fill(dt);							
            CloseConnection();
            DisposeConnection();
            return dt;		
        }
		
        public object ReturnOneObject(string str)
        {
            OpenConnection();
            DataTable dt=new DataTable();
            mCom.CommandText=str;
            mCom.CommandType=CommandType.Text;
            object str1=mCom.ExecuteScalar();				
            CloseConnection();
            DisposeConnection();
            return str1;
        }

            public SqlDataReader getDataReaderSP( String strSqlPC , SqlParameter [] spar )
        {
            SqlDataReader dr = null;
            sCon = GetConnection();
            
            try
            {
                if ( sCon.State != ConnectionState.Open )
                {
                    sCon.Open();
                }
                dr = SqlHelper.ExecuteReader(sCon, CommandType.StoredProcedure, strSqlPC, spar);                

            }
            catch (SqlException ex)
            {

            }
            finally
            {
                //if (sCon.State == ConnectionState.Open)
                //{
                //    sCon.Close();
                //}
            }
            return dr;
        }


         
         
         */
    }

}
