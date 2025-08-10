using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smartfi
{
    public partial class Smartfi : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                //string cid = Request.Cookies["name"].Value;
                string url = HttpContext.Current.Request.Url.AbsoluteUri;
                string[] tokens = url.Split('=');
                hdnCustomerID.Value = tokens[1];
                
                string base64Content = "SmartFiReports " + String.Format("{0:dd-MM-yyyy}", DateTime.Now) + ".xlsx";


                if(Convert.ToInt32(hdnCustomerID.Value) == 1)
                {
                    string base64Content1 = "CustomizedPediliteReport" + String.Format("{0:dd-MM-yyyy}", DateTime.Now) + ".xlsx";
                    //hdnCustomized.Value = base64Content1;
                }
                else if (Convert.ToInt32(hdnCustomerID.Value) == 10)
                {
                    string base64Content1 = "CustomizedReport" + String.Format("{0:dd-MM-yyyy}", DateTime.Now) + ".xlsx";
                    //hdnCustomized.Value = base64Content1;
                }

                hdnFile.Value = base64Content;
               


            }
        }
        static public string convertFileToBase64(string fullPathToDoc)
        {
            Byte[] bytes = File.ReadAllBytes(fullPathToDoc);
            String base64Encoded = Convert.ToBase64String(bytes);
            return base64Encoded;
        }
    }
}