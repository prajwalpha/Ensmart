using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Smartfi
{
    public class DataLine
    {
        public int no { get; set; }
        public string Line { get; set; }
    }
    public partial class datatracker : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {                
                foreach (var folder in Directory.GetDirectories(@"C:\inetpub\wwwroot\Parser\bin\YMANPARSERLOGS"))
                {

                    ddllistofdevices.Items.Add(new ListItem(folder.ToString().Replace(@"C:\inetpub\wwwroot\Parser\bin\YMANPARSERLOGS\", ""), folder.ToString()+"\\"+ String.Format("{0:dd-MM-yyyy}", DateTime.Now) + ".txt"));
                    
                }
                DataLoad(ddllistofdevices.SelectedValue);
            }
        }
      
        protected void Timer1_Tick(object sender, EventArgs e)
        {
          
            DataLoad(ddllistofdevices.SelectedValue);
            Label2.Text = DateTime.Now.ToString();
            
        }

        protected void ddllistofdevices_SelectedIndexChanged(object sender, EventArgs e)
        {
            Timer1.Enabled = false;
            Label3.Text = "";
            DataLoad(ddllistofdevices.SelectedValue);
            Timer1.Enabled = true;
        }
        public void DataLoad(string selection)
        {
            try
            {              
                
                CultureInfo provider = CultureInfo.InvariantCulture;
                string fileLocCopy = @"";
                fileLocCopy = selection.Replace(String.Format("{0:dd-MM-yyyy}", DateTime.Now), "Load_"+String.Format("{0:dd-MM-yyyy}", DateTime.Now));
                if (File.Exists(selection))
                {
                    // If file already exists in destination, delete it.
                    if (File.Exists(fileLocCopy))
                        File.Delete(fileLocCopy);
                    File.Copy(selection, fileLocCopy);
                }

                if (File.Exists(fileLocCopy))
                {

                    var sr = new StreamReader(fileLocCopy);

                    string content = sr.ReadToEnd();

                    //System.IO.StreamReader file =new System.IO.StreamReader(fileLocCopy);
                    //int counter = 0;
                    //string line;
                    //var data = new List<DataLine>();

                    //while ((line = file.ReadLine()) != null)
                    //{
                    //    System.Console.WriteLine(line);
                    //    counter++;
                    //    var lineObj = new DataLine();
                    //    lineObj.no = counter;
                    //    lineObj.Line = line;
                    //    data.Add(lineObj);
                    //}

                    //file.Close();

                    ////LogErrorIntoTextFile("Exist3", "TrackerData :");
                    ////// sort the lines by date
                    //List<DataLine> sortedData = data.OrderBy(x => x.no).ToList();
                    Label3.Text = "";
                    Label3.Text = content;
                    //foreach (DataLine v in sortedData)
                    //{
                    //    Label3.Text += v.Line;
                    //}
                    LogErrorIntoTextFile("Exist4", "TrackerData :");
                }
            }
            catch (ThreadAbortException ex)
            {
                // IGNORE: this is normal behavior for Redirect method
                LogErrorIntoTextFile(ex.ToString(), "TrackerData");
            }
            catch (Exception ex)
            {
                LogErrorIntoTextFile(ex.ToString(), "TrackerData");
            }

            }

        public void LogErrorIntoTextFile(string ex, string method)
        {
            string filePath = HttpContext.Current.Server.MapPath("_ErrorLog.txt");
            if (!File.Exists(filePath))
            {
                using (StreamWriter sw = File.CreateText(filePath))
                {
                    sw.WriteLine("WelCome !");
                    string logMessage = "Error time: " + DateTime.Now.ToString() + "\n";
                    logMessage += "Error Page: " + HttpContext.Current.Request.Url.ToString() + "\n";
                    logMessage += "Error method: " + method + "\n";
                    logMessage += "Error Message: " + ex.ToString() + "\n";
                    sw.WriteLine(logMessage);
                    sw.Flush();
                    sw.Close();
                }
            }
            else if (File.Exists(filePath))
            {
                StreamWriter writer = new StreamWriter(filePath, true);
                string logMessage = "Error time: " + DateTime.Now.ToString() + "\n";
                logMessage += "Error Page: " + HttpContext.Current.Request.Url.ToString() + "\n";
                logMessage += "Error method: " + method + "\n";
                logMessage += "Error Message: " + ex.ToString() + "\n";
                writer.WriteLine(logMessage);
                writer.Flush();
                writer.Close();
            }

        }
    }
    
}