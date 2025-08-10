using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Collections;

using System.Data;
using System.Text;
using Smartfi;

namespace Smartfi
{
    public partial class SmartAuth : System.Web.UI.Page
    {
        string strLoginpassword2 = null;
        //*'*''*'*'*''*'*'*'* password encrypt / decrypt
        string passPhrase = "smartfi";
        string saltValue = "Rajuthelionking@9492740421";
        string hashAlgorithm = "SHA1";
        int passwordIterations = 15;
        string initVector = "@1B2C3D4F5F6g7H8";
        int keySize = 256;
        string strPasswordDB;
        int CustomerID;
        int SmartfiLogin = 0;
        int SmartfiPMSLogin = 0;
        int SmartfiFCMLogin = 0;
        int SmartfiWMSLogin = 0;
        int SmartfiBillingLogin = 0;


        public ArrayList _arrParameterAlias = new ArrayList();
        public ArrayList _arrParameterDecimalPlaces = new ArrayList();
        public ArrayList _arrTrinityFeederDGLG = new ArrayList();
        public Int32 _TotalParameterCount = 0;
        public ArrayList _arrMeterID = new ArrayList();
        public ArrayList _arrMeterName = new ArrayList();
        public ArrayList _arrMeterEnable = new ArrayList();
        public ArrayList _arrParameterName = new ArrayList();
        ArrayList _arrParameterKMGType = new ArrayList();
        public ArrayList _arrReportEnable = new ArrayList();
        ArrayList MeterIDlst = new ArrayList();
        ArrayList MeterNamelst = new ArrayList();
        ArrayList ParamIDLst = new ArrayList();
        ArrayList ParamNameLst = new ArrayList();
        ArrayList TotalMeters = new ArrayList();
        ArrayList Meteridvalues = new ArrayList();
        string totalLongitude = "";
        string totalLattitude = "";
        string customerIDslnked = "";
        int count;
        String[] lista;
        int[] _PFLGLD = new int[1024];
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
            }
        }
        protected void btnClientLogin_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(DatabaseConnection.GetLocalConnectionString());
            con.Open();
            try
            {
                SqlCommand cmdPasswrd = new SqlCommand("select Password,CustomerID from User_Profile where UserName ='" + lblUserNameLogin.Value + "'", con);
                var rdr = cmdPasswrd.ExecuteReader();
               
                if (rdr.HasRows)
                {
                    strPasswordDB = "";
                    while (rdr.Read())
                    {
                        strPasswordDB = rdr[0].ToString();
                        CustomerID = Convert.ToInt32(rdr[1]);
                        strLoginpassword2 = lblUserNamePasswrd.Value;
                        //strLoginpassword2 = Encryption.Decrypt(strPasswordDB, passPhrase, saltValue, hashAlgorithm, passwordIterations, initVector, keySize);
                    }
                    rdr.Close();
                }
                if (strLoginpassword2 == lblUserNamePasswrd.Value)
                {
                    SqlCommand cmdDB = new SqlCommand("select * from SETTINGS_CustomerMaster where CustomerID =" + CustomerID + "", con);
                    SqlDataAdapter _custMastrAdaptr = new SqlDataAdapter(cmdDB);
                    DataTable _custTable = new DataTable();
                    _custMastrAdaptr.Fill(_custTable);
                    if (_custTable.Rows.Count > 0)
                    {
                        DateTime ExpiredDate = Convert.ToDateTime(_custTable.Rows[0][6]);
                        DateTime TodayDate = DateTime.Now;
                        ExpiredDate = new DateTime(ExpiredDate.Year, ExpiredDate.Month, ExpiredDate.Day, 0, 0, 0);
                        TodayDate = new DateTime(TodayDate.Year, TodayDate.Month, TodayDate.Day, 0, 0, 0);
                        
                        int count = 0;
                        SmartfiLogin = Convert.ToInt32(_custTable.Rows[0][22]);
                        if (SmartfiLogin == 1)
                        {
                            count = 1;
                        }
                        SmartfiPMSLogin = Convert.ToInt32(_custTable.Rows[0][23]);
                        if (SmartfiPMSLogin == 1)
                        {
                            count = count + 1;
                        }
                        SmartfiWMSLogin = Convert.ToInt32(_custTable.Rows[0][24]);
                        if (SmartfiWMSLogin == 1)
                        {
                            count = count + 1;
                        }
                        SmartfiBillingLogin = Convert.ToInt32(_custTable.Rows[0][25]);
                        if (SmartfiBillingLogin == 1)
                        {
                            count = count + 1;
                        }
                        SmartfiFCMLogin = Convert.ToInt32(_custTable.Rows[0][26]);
                        if (SmartfiFCMLogin == 1)
                        {
                            count = count + 1;
                        }

                        if (count > 1)
                        {                          
                            return;
                        }
                        else if (ExpiredDate <= TodayDate)
                        {
                            StringBuilder sb = new StringBuilder();
                            sb.Append(@"<script type='text/javascript'>");
                            sb.Append("$(document).ready(function(){ValidateUsername_Expiry();});");
                            sb.Append(@"</script>");
                            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "ValidateExpiry", sb.ToString(), false);
                            return;
                        }
                        else
                        {
                            //lblClientLogin.Visible = false;                           
                            if (SmartfiLogin == 1)
                            {
                                Response.Redirect("Smartfi.aspx?dist=" + CustomerID, false);
                            }
                            else if (SmartfiPMSLogin == 1)
                            {
                                Response.Redirect("SmartfiTemp.aspx?dist=" + CustomerID, false);
                                //LoadTmpMSOthers();
                            }
                            else if (SmartfiWMSLogin == 1)
                            {
                                //LoadWMSOthers();
                            }
                            else if (SmartfiBillingLogin == 1)
                            {
                                //LoadOthers();
                            }
                            else if (SmartfiFCMLogin == 1)
                            {
                                Response.Redirect("SmartfiFCM.aspx?dist=" + CustomerID, false);
                            }                           
                            con.Close();


                        }
                    }
                }
                else
                {
                    StringBuilder sb = new StringBuilder();
                    sb.Append(@"<script type='text/javascript'>");
                    sb.Append("$(document).ready(function(){ValidateUsername_Password();});");
                    sb.Append(@"</script>");
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "ValidatePassword", sb.ToString(), false);
                    return;
                }
            }
            catch (Exception ex)
            {
                Response.Redirect("Warning.aspx", false);
            }
        }
    }
}