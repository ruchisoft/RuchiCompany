using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Web.Mail;
using System.Text;
using System.IO;
using SendMailPlugin;

public partial class User_Control_WebMeet : System.Web.UI.UserControl
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            tblMail.Visible = false;
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //lblErrorMsg.Text = "Thanks , Your Suggestion has been sent. Please check your email for acknowledgement.";
        //lblErrorMsg.ForeColor = System.Drawing.Color.Green;
        btnSubmit.Enabled = false;
        SendMail();
    }


    private string GetWebPageContent()
    {
        StreamReader objStreamReader = new StreamReader(Server.MapPath("~/TemplateMeet.htm"));
        //read html template file
        string bodyMsg = objStreamReader.ReadToEnd();
        //replace the dynamic string at run-time
        bodyMsg = bodyMsg.Replace("##Name##", txtName.Text);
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
        objSMMailData.MailTo = txtEmail.Text ;
        //objSMMailData.Mail = ConfigurationManager.AppSettings["EmailCc"];
        objSMMailData.MailSubject = "RuchiSoft - Thanks For Web Meeting Request ";
        //objSMMailData.MailContent = "Test body";
        objSMMailData.MailFrom = "contact@ruchisoft.com";
        objSMMailData.MailContent = GetWebPageContent();  //"Test Mail Content";
        try
        {
            string msg = System.DateTime.Now.ToString("dd-MMM-yyyy hh:mm:ss") + "|" + txtName.Text + "|" + txtEmail.Text + "|" + txtPhone.Text;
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
