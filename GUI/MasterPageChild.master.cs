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
using System.Web.Mail;
using System.Text;
using System.IO;

public partial class MasterPageChild : System.Web.UI.MasterPage 
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
//            getImage();
            lblIP.Text = Request.UserHostAddress.ToString();
        }
    }

    //---------------function to get day wise Image

    public void getImage()
    {
        string Day = System.DateTime.Now.DayOfWeek.ToString().Substring(0, 3);
        string DaySide = System.DateTime.Now.DayOfWeek.ToString().Substring(0, 4);
        string DayChat = System.DateTime.Now.DayOfWeek.ToString().Substring(0, 5);
        //ImageHead.ImageUrl = ConfigurationSettings.AppSettings[Day].ToString();
        //ImageSide.ImageUrl = ConfigurationSettings.AppSettings[DaySide].ToString();
        //ImageChat.ImageUrl = ConfigurationSettings.AppSettings[DayChat].ToString();
    }



    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        //lblName.Text = txtName.Text;
        //lblEmail.Text = txtEmail.Text;
        //lblCompany.Text = txtCompany.Text;
        //lblCountry.Text = ddlCountry.SelectedItem.Text;
        
        //lblBody.Text = txtSuggest.Text;
        //MailSend();
    }

    private void MailSend()
    {
        try
        {

          ////  lblUserIdBody.Text = txtUserId.Value;
          // //lblPassword.Text = password;
          //  //tblOne.Visible = true;
          //  StringBuilder sB = new StringBuilder();
          //  StringWriter sW = new StringWriter(sB);
          //  Html32TextWriter htmlTW = new Html32TextWriter(sW);
          //  tblOne.RenderControl(htmlTW);
          //  tblOne.Visible = false;
          //  // DataSet dsAddress = MailSendForApproval();
          //  MailMessage msg = new MailMessage();

          //  msg.To = ConfigurationSettings.AppSettings["EmailTo"].ToString();
          //  msg.Cc = ConfigurationSettings.AppSettings["EmailCc"].ToString();

          //  msg.Bcc = "vinay.singh@bytechindia.com"; //ConfigurationSettings.AppSettings["BccId"].ToString();
          //  msg.Subject = "Bytech New Website - Suggestion By " + txtName.Text;

          //  msg.From = "hplifetrack@bytechindia.com";

          //  msg.Body = sB.ToString();
          //  msg.BodyFormat = MailFormat.Html;

          //  SmtpMail.SmtpServer = "192.1.168.250"; //ConfigurationSettings.AppSettings["SmtpSever"].ToString();
          //  SmtpMail.Send(msg);

           
        }
        catch (Exception ex)
        {

        }
    }
}
