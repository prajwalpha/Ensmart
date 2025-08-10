using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;

namespace Smartfi
{
    public class DatabaseConnection
    {
        public static string GetSmartfiCloudConnection()
        {

            return System.Configuration.ConfigurationManager.ConnectionStrings["GIGADB1"].ConnectionString;
        }

        public static string GetLocalConnectionString()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["MEGADB"].ConnectionString;
        }

        //---Temp
        public static string GetLocalConnectionStringSMS()
        {
            return System.Configuration.ConfigurationManager.ConnectionStrings["TempSMS"].ConnectionString;
        }

        public static string ReportConnection(string database)
        {
             
            string strConnection = System.Configuration.ConfigurationManager.ConnectionStrings["GIGADB1"].ConnectionString;
            string pattern = "GIGADB1";
            Regex regex = new Regex(pattern);
            var replace = database;
            var outputStr = regex.Replace(strConnection, replace);
            return strConnection = outputStr;

        }

    }
}