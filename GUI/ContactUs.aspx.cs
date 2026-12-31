using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using SendMailPlugin;
using System.IO;

public partial class ContactUs : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnEmail_Click(object sender, EventArgs e)
    {
        SendMail();
    }


    private string GetWebPageContent()
    {
        StreamReader objStreamReader = new StreamReader(Server.MapPath("~/TemplateContact.htm"));
        //read html template file
        string bodyMsg = objStreamReader.ReadToEnd();
        //replace the dynamic string at run-time
        bodyMsg = bodyMsg.Replace("##Name##", txtName.Value);
        //bodyMsg = bodyMsg.Replace("##Date##", txtApmntDate.Text);
        //bodyMsg = bodyMsg.Replace("##PSK##", lblPskRegion.Text);
        //bodyMsg = bodyMsg.Replace("##Location##", lblPskLoc.Text);

        //bodyMsg = bodyMsg.Replace("##somecustommessage##", customMsg);
        return bodyMsg;
    }

    public void SendMail()
    {

        SMMailData objSMMailData = new SMMailData();
        SmplData objSmplData = new SmplData();
        objSMMailData.MailTo = txtEmail.Value;
        //objSMMailData.Mail = ConfigurationManager.AppSettings["EmailCc"];
        objSMMailData.MailSubject = "RuchiSoft - Thanks For Web Meeting Request ";
        //objSMMailData.MailContent = "Test body";
        objSMMailData.MailFrom = "contact@ruchisoft.com";
        objSMMailData.MailContent = GetWebPageContent();  //"Test Mail Content";
        try
        {
            string msg = System.DateTime.Now.ToString("dd-MMM-yyyy hh:mm:ss") + "|" + txtName.Value + "|" + txtEmail.Value + "|" + txtPhone.Value;
            File.AppendAllText(Server.MapPath("Log") + "\\Email.txt", msg + Environment.NewLine);
            objSmplData.SendMail(objSMMailData);

            // lblMsg.Text = "";
        }
        catch (Exception ex)
        {
            //lblMsg.Text = ex.Message;
            //lblMsg.ForeColor = System.Drawing.Color.Red;

        }


    }
    
}
