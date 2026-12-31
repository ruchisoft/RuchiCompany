using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;

namespace DAL
{
    public class CommonUtilityDAL
    {
        CommonDAL objCommonDAL = new CommonDAL();
         //------------------For Insert Operation Procedure 
        public void InsertDataProc(string ProcName, SqlParameter[] spar, ref string errorMsg)
        {
            objCommonDAL.InsertForSP(ProcName, spar, ref errorMsg);
        }

        //------------------For Insert Operation strSql
        public void InsertDataStrSql(string ProcName,  ref string errorMsg)
        {
            objCommonDAL.InsertForSQL(ProcName, ref errorMsg);
        }

        //------------------For Select Operation Procedure
        public DataTable GetDataProc(string ProcName, SqlParameter[] spar, ref string errorMsg)
        {
           return objCommonDAL.getDataTableSP(ProcName,spar, ref errorMsg);
        }

        //------------------For Select Operation strSql
        public DataSet getDataSet(string strsql)
        {
            return objCommonDAL.getDataSet(strsql);
        }

        //-----------------FOr Execute Query---
        public int ExecuteScalerSp(string ProcName,SqlParameter[] Spar, ref string errMsg)
        {
            return objCommonDAL.ExecuteScalerSp(ProcName, Spar, ref errMsg);
        }

        public int ExecuteScaler(string StrSql, ref string errMsg)
        {
            return objCommonDAL.ExecuteScaler(StrSql, ref errMsg);
        }
    }
}
