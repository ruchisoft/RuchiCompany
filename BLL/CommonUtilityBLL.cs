using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;
using DAL;

namespace BLL
{
    public class CommonUtilityBLL
    {
        CommonUtilityDAL objCommonUtilityDAL = new CommonUtilityDAL();
        //------------------For Insert Operation Procedure 
        public void InsertDataProc(string ProcName, SqlParameter[] spar, ref string errorMsg)
        {
            objCommonUtilityDAL.InsertDataProc(ProcName, spar, ref errorMsg);
        }

        //------------------For Insert Operation strSql
        public void InsertDataStrSql(string ProcName, ref string errorMsg)
        {
            objCommonUtilityDAL.InsertDataStrSql(ProcName, ref errorMsg);
        }

        //------------------For Select Operation Procedure
        public DataTable GetDataStrProc(string ProcName, SqlParameter[] spar, ref string errorMsg)
        {
           return objCommonUtilityDAL.GetDataProc(ProcName, spar, ref errorMsg);
        }

        //------------------For Select Operation strSql
        public DataSet getDataSet(string strsql)
        {
            return objCommonUtilityDAL.getDataSet(strsql);
        }
        

        public int ExecuteScalerSp(string ProcName,SqlParameter[] Spar,ref string errMsg)
        {

            return objCommonUtilityDAL.ExecuteScalerSp(ProcName, Spar, ref errMsg);
        }

        public int ExecuteScaler(string StrSql, ref string errMsg)
        {
            return objCommonUtilityDAL.ExecuteScaler(StrSql, ref errMsg);

        }
    }
}
