<%@ Page Language="C#" MasterPageFile="~/MasterPageChild.master" AutoEventWireup="true" CodeFile="Quote.aspx.cs" Inherits="Quote" Title="Untitled Page" %>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<section id="kds-slider">
</section>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
    <head>

  <title>Request for Software Development Proposal | Website Development | Application | SEO</title>
<meta name="description" content="RuchiSoft is a offshore software development  firm specialized in application development and migration using microsoft .net technologies" />
<meta name="keywords" content="software development,offshore software development,website development, MVC tier architecture , Webservice , WCF , WPF , Silverlight Ajax JQuery"  />
                 
<meta name="copyright" content="RuchiSoft Consulting" />
<meta name="classification" content="Software Development Company,Outsourcing India, Development Company india, Software Development india, Offshore Outsourcing india, Offshore Software Website Development india" />

</head>

  <section id="contact" class="contact">
      <div class="container">
	  <div class="section-title">
          <span>Quote Request</span>
          <h2>Quote Request</h2>
        </div>
        <div class="row gy-4">
		<div class="col-lg-6" id="">
		<img src="assets/img/Quote.jpg" alt="" class="img-fluid"> 
		</div>
          <div class="col-lg-6" id="ChildPage">		  
		  <div class="php-email-form">
          <div class="row">
            <div class="col-md-12 form-group">
			  <asp:TextBox ID="txtName" runat="server" cssclass="form-control" placeholder="Your Name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName"
                    Display="None" ErrorMessage="Please Enter Your Name" SetFocusOnError="True"></asp:RequiredFieldValidator>
            </div>
            <div class="col-md-12 form-group mt-3">
			  <asp:TextBox ID="txtEmail" runat="server" cssclass="form-control" placeholder="Your Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail"
                    Display="None" ErrorMessage="Please Enter Your Email Id"></asp:RequiredFieldValidator>
            </div>
          </div>
          <div class="col-md-12 form-group mt-3">
            <asp:TextBox ID="txtPhone" runat="server" cssclass="form-control" placeholder="Your Contact No."></asp:TextBox>
          </div>
		  <div class="form-group mt-3">
		  <asp:DropDownList ID="ddlQuote" runat="server" cssclass="form-control">
                    <asp:ListItem Value="1">IT Consultancy</asp:ListItem>
                    <asp:ListItem Value="2">Software Development</asp:ListItem>
                    <asp:ListItem Value="3">Web Designing &amp; Animation</asp:ListItem>
                    <asp:ListItem Value="4">Search Engine Optimization</asp:ListItem>
                    <asp:ListItem Value="5">Internet Marketing &amp; Research</asp:ListItem>
                    <asp:ListItem Value="6">Network &amp; Hardware</asp:ListItem>
                    <asp:ListItem Value="7">Development Outsourcing</asp:ListItem>
                    <asp:ListItem Value="7">Others</asp:ListItem>
                </asp:DropDownList>
		  </div>
          <div class="col-md-12 form-group mt-3">
			<asp:TextBox ID="txtSugg" runat="server" Height="109px" cssclass="form-control" TextMode="MultiLine"  placeholder="Brief of Your Requirment"
                    ></asp:TextBox>
          </div>
          <!-- <div class="my-3"> -->
            <!-- <div class="loading">Loading</div> -->
            <!-- <div class="error-message"></div> -->
            <!-- <div class="sent-message">Your message has been sent. Thank you!</div> -->
          <!-- </div> -->
          <div class="col-md-12 text-center">
		  <asp:Button ID="btnSendMail" runat="server" Text="Submit" OnClick="btnSendMail_Click" />
          <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CausesValidation="False" />
                <br />
                <asp:Label ID="lblErrorMsg" runat="server" ForeColor="Red"></asp:Label>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True" ShowSummary="False" />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Invalid Email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="None"></asp:RegularExpressionValidator>
		  </div>
        </div>

		  <table id="tblMail" runat="server" style="width: 100%">
            <tr>
                <td style=" text-align: center">
                    <asp:HyperLink ID="HyperLink1" runat="server" Height="59px" ImageUrl="~/Image/vslogo.png"
                        NavigateUrl="http://www.RuchiSoft.com" Width="108px"></asp:HyperLink></td>
            </tr>
            <tr>
                <td >
                    &nbsp;Dear <asp:Label ID="lblName" runat="server"></asp:Label>,</td>
            </tr>
            <tr>
                <td style=" text-align: justify">
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Thanks for showing your interest in RuchiSoft. Our team will review your
                    requirment and provide suitable solution and quote for it.<br />
                    <br />
                </td>
            </tr>
            <tr>
                <td >
                    Thanks &amp; Regards<br />
                    RuchiSoft Support Team<br />
                    <a href="mailto:info@RuchiSoft.co.in">info@RuchiSoft.co.in</a></td>
            </tr>
        </table>
		  
	
	</div>          
		  </div>
		  </div>
		  </section>
</asp:Content>



