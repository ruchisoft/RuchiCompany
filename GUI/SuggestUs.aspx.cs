using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Mail;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Text;
using System.IO;

public partial class SuggestUs : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            tblMail.Visible = false;
        }

    }
    public void mail()
    {
        try
        {

            lblName.Text = txtName.Text;
            tblMail.Visible = true;
            StringBuilder sB = new StringBuilder();
            StringWriter sW = new StringWriter(sB);
            Html32TextWriter htmlTW = new Html32TextWriter(sW);
            tblMail.RenderControl(htmlTW);
            tblMail.Visible = false;
            // DataSet dsAddress = MailSendForApproval();
            MailMessage msg = new MailMessage();

            msg.To = txtEmail.Text;
            msg.Cc = ConfigurationSettings.AppSettings["EmailCc"].ToString();

           
            msg.Subject = "RuchiSoft - Thanks For Your Kind Suggestion ";

            msg.From = "suggest@RuchiSoft.co.in";

            msg.Body = sB.ToString();
            msg.BodyFormat = MailFormat.Html;

            SmtpMail.SmtpServer = ConfigurationSettings.AppSettings["SmtpSever"].ToString();
            SmtpMail.Send(msg);
        }
        catch (Exception ex)
        {
            lblErrorMsg.Text = ex.Message;


        }
    }

    public void mail1()
    {
        try
        {

            //lblName.Text = txtName.Text;
            //tblMail.Visible = true;
           // StringBuilder sB = new StringBuilder();
            //StringWriter sW = new StringWriter(sB);
            //Html32TextWriter htmlTW = new Html32TextWriter(sW);
          //  tblMail.RenderControl(htmlTW);
          //  tblMail.Visible = false;
            // DataSet dsAddress = MailSendForApproval();
            MailMessage msg = new MailMessage();

            msg.To = "suggest@RuchiSoft.co.in";
            //msg.Cc = "info@RuchiSoft.co.in"; //ConfigurationSettings.AppSettings["EmailCc"].ToString();


            msg.Subject = "RuchiSoft - Suggestion From "+txtName.Text + "("+ txtEmail.Text +")";

            msg.From = "suggest@RuchiSoft.co.in";

            msg.Body = txtSugg.Text;
            msg.BodyFormat = MailFormat.Html;

            SmtpMail.SmtpServer = ConfigurationSettings.AppSettings["SmtpSever"].ToString();
            SmtpMail.Send(msg);
        }
        catch (Exception ex)
        {
            lblErrorMsg.ForeColor = System.Drawing.Color.Red;
            lblErrorMsg.Text = ex.Message;
        }
    }

    protected void btnSendMail_Click(object sender, EventArgs e)
    {
        lblErrorMsg.Text = "Thanks , Your Suggestion has been sent. Please check your email for acknowledgement.";
        lblErrorMsg.ForeColor = System.Drawing.Color.Green;
        btnSendMail.Enabled = false;
        mail();
        mail1();
       

    }
    protected void btnCancel_Click(object sender, EventArgs e)
    {
        Response.Redirect("Index.aspx");
    }
}
