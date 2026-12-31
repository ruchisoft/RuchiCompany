<%@ Page Language="C#" MasterPageFile="~/MasterPageChild.master" AutoEventWireup="true" CodeFile="ContactUs.aspx.cs" Inherits="ContactUs" Title="Untitled Page" %>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <section id="kds-slider">
</section>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
<head>
  <title>RuchiSoft –  IT Solutions Design & Delivery  | IT Enabled Services | ITES | Expert in IT Consulting| Website Request Proposal </title>
<meta name="description" content="RuchiSoft is a offshore software development  firm specialized in application development and migration using microsoft .net technologies" />
<meta name="keywords" content="software development,offshore software development,website development, MVC tier architecture , Webservice , WCF , WPF , Silverlight Ajax JQuery"  />
                 
<meta name="copyright" content="RuchiSoft Consulting" />
<meta name="classification" content="Software Development Company,Outsourcing India, Development Company india, Software Development india, Offshore Outsourcing india, Offshore Software Website Development india" />

</head>
<section id="contact" class="contact">
      <div class="container">
        <div class="section-title">
          <span>Contact Us</span>
          <h2>Contact Us</h2>
          <p class="text-justify">Kindly complete the form given below and an RuchiSoft Consulting representative will get in touch with you within the next 48 hours with all Outsourcing services solutions.</p>
        </div>
      </div>
      <div class="container">
        	<div class="row">
            <div class="col-lg-7"> 
          <div class="row kds-s">
            <div class="col-lg-6  info-wrap">
              <h5>Services Related Queries</h4>
              <p>
Please direct questions or comments about this site to :
<a href="mailto:services@ruchisoft.com" target="_blank">services@ruchisoft.com</a></p>
            </div>
            <div class="col-lg-6  info-wrap">
              <h5>General Enquiries</h5>
              <p>
We will be pleased to answer your common queries here :
  <a href="mailto:info@ruchisoft.com" target="_blank">info@ruchisoft.com</a></p>
            </div>
			
			<div class="col-lg-6  info-wrap">
              <h5>Technical Queries</h5>
              <p>Our technical support team is available here :
              <a href="mailto:techsupport@ruchisoft.com" target="_blank">techsupport@ruchisoft.com</a></p>
            </div>
			<div class="col-lg-6  info-wrap">
              <h5>Marketing / Communications</h5>
              <p>Please direct sponsorship requests to :
              <a href="mailto:sponsorships@ruchisoft.com" target="_blank">sponsorships@ruchisoft.com</a></p>
            </div>
			
			
			<div class="col-lg-6  info-wrap">
              <h5>Career Opportunities</h5>
              <p>To explore job opportunities at RuchiSoft Consulting, please see our careers section. For all other inquiries :
              <a href="mailto:jobs@ruchisoft.com" target="_blank">jobs@ruchisoft.com</a></p>
            </div>			
			<div class="col-lg-6  info-wrap">
              <h5>Partnerships - Alliances</h5>
              <p>We lookout for Domestic/International Alliances and Partnerships. For info on partnership or alliance opportunities write us to :
              <a href="mailto:alliances@ruchisoft.com" target="_blank">alliances@ruchisoft.com</a></p>
            </div>
			
          </div>
        
		
		</div>
		
		

<div class="col-lg-5"> 
        <div class="php-email-form">
          <div class="row">
            <div class="col-md-12 form-group">
			  <input name="txtName" type="text" id="txtName" runat="server" class="form-control" placeholder="Your Name">
                <span id="ctl00_ContentPlaceHolder2_RequiredFieldValidator1" style="color:Red;display:none;"></span>
            </div>
            <div class="col-md-12 form-group mt-3">
			  <input name="txtEmail" type="text" id="txtEmail" class="form-control" runat="server" placeholder="Your Email" />
                <span id="ctl00_ContentPlaceHolder2_RequiredFieldValidator2" style="color:Red;display:none;"></span>
            </div>
          </div>
          <div class="col-md-12 form-group mt-3">
            <input name="txtPhone" type="text" id="txtPhone" class="form-control" placeholder="Your Contact No." runat="server" />
          </div>
		  <div class="form-group mt-3">
		  <select name="ctl00$ContentPlaceHolder2$ddlQuote" id="ctl00_ContentPlaceHolder2_ddlQuote" class="form-control">
	<option value="1">IT Consultancy</option>
	<option value="2">Software Development</option>
	<option value="3">Web Designing &amp; Animation</option>
	<option value="4">Search Engine Optimization</option>
	<option value="5">Internet Marketing &amp; Research</option>
	<option value="6">Network &amp; Hardware</option>
	<option value="7">Development Outsourcing</option>
	<option value="7">Others</option>

</select>
		  </div>
          <div class="col-md-12 form-group mt-3">
			<textarea name="ctl00$ContentPlaceHolder2$txtSugg" rows="2" cols="20" id="ctl00_ContentPlaceHolder2_txtSugg" class="form-control" placeholder="Brief of Your Requirment" style="height:78px;"></textarea>
          </div>
          <!-- <div class="my-3"> -->
            <!-- <div class="loading">Loading</div> -->
            <!-- <div class="error-message"></div> -->
            <!-- <div class="sent-message">Your message has been sent. Thank you!</div> -->
          <!-- </div> -->
          <div class="col-md-12 text-center">
		      <asp:Button ID="btnEmail" runat="server" Text="Submit" 
                  onclick="btnEmail_Click" />
		
          <input type="submit" name="ctl00$ContentPlaceHolder2$btnCancel" value="Cancel" id="ctl00_ContentPlaceHolder2_btnCancel" />
                <br>
                <span id="ctl00_ContentPlaceHolder2_lblErrorMsg" style="color:Red;"></span>
                <div id="ctl00_ContentPlaceHolder2_ValidationSummary1" style="color:Red;display:none;">

</div>
                <span id="ctl00_ContentPlaceHolder2_RegularExpressionValidator1" style="color:Red;display:none;"></span>
		  </div>
        </div>
</div>


</div>
      </div>
    </section>
</asp:Content>



