<%@ Page Language="C#" MasterPageFile="~/MasterPageChild.master" AutoEventWireup="true" CodeFile="SuggestUs.aspx.cs" Inherits="SuggestUs" Title="Untitled Page" %>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
    
   <title>Request for Software Development Proposal | Website Development | Application | SEO</title>
<meta name="description" content="RuchiSoft is a offshore software development  firm specialized in application development and migration using microsoft .net technologies" />
<meta name="keywords" content="software development,offshore software development,website development, MVC tier architecture , Webservice , WCF , WPF , Silverlight Ajax JQuery"  />
                 
<meta name="copyright" content="RuchiSoft Consulting" />
<meta name="classification" content="Software Development Company,Outsourcing India, Development Company india, Software Development india, Offshore Outsourcing india, Offshore Software Website Development india" />

</head>
    
    <table style="width: 100%; border-collapse: collapse;" border="0">
      <tr>
            <td  class="Vhead"  height="30" >
                &nbsp; RuchiSoft Consulting :: Suggest Us</td>
        </tr>
        <tr>
        <td><p align="center">
        <table style="width: 75%; border-collapse: collapse;" border="0">
       <%-- <tr>
            <td class="Vhead" colspan="2">
                &nbsp;Suggest Us
                </td>
        </tr>--%>
        <tr>
            <td >
                <strong>
                &nbsp;Your Name</strong></td>
            <td >
                <b>&nbsp;: </b>
                <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName"
                    Display="None" ErrorMessage="Please Enter Your Name" SetFocusOnError="True"></asp:RequiredFieldValidator></td>
        </tr>
        <tr>
            <td  >
                <strong>
                &nbsp;Your Email Id</strong></td>
            <td  >
                <b>&nbsp;: </b>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail"
                    Display="None" ErrorMessage="Please Enter Your Email Id" 
                    SetFocusOnError="True"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <strong>
                &nbsp;Suggestion :</strong></td>
        </tr>
        <tr>
            <td colspan="2" id="txtSugg" align="left">
              
                &nbsp;<asp:TextBox ID="txtSugg" runat="server" Height="109px" TextMode="MultiLine" 
                    Width="421px"></asp:TextBox>
              
            </td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center">
                &nbsp;&nbsp;<asp:Button ID="btnSendMail" runat="server" BackColor="#294c72" ForeColor="White"
                    Text="Submit" OnClick="btnSendMail_Click" />
                    <asp:Button ID="btnCancel" runat="server" BackColor="#294c72" ForeColor="White"
                    Text="Cancel" OnClick="btnCancel_Click" CausesValidation="False" 
                    Height="26px" />
                <br />
                <asp:Label ID="lblErrorMsg" runat="server" ForeColor="Red"></asp:Label>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                    ShowSummary="False" />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Invalid Email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="None"></asp:RegularExpressionValidator>
                </td>
        </tr>
    </table></p>
        </td>
        </tr>
    </table>
    
    <p>
        <table id="tblMail" runat="server" style="width: 100%">
            <tr>
                <td style=" text-align: center">
                    <asp:HyperLink ID="HyperLink1" runat="server" Height="59px" ImageUrl="~/Image/vslogo.png"
                        NavigateUrl="http://www.RuchiSoft Consulting" Width="108px"></asp:HyperLink></td>
            </tr>
            <tr>
                <td >
                    &nbsp;Dear                     <asp:Label ID="lblName" runat="server"></asp:Label>
                    ,</td>
            </tr>
            <tr>
                <td style=" text-align: justify">
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Thanks for your suggestions. We will try to implement your 
                    suggestions in the next release.We look forward to get more suggestions from you 
                    to make our services more beneficial.<br />
                    <br />
                </td>
            </tr>
            <tr>
                <td >
                    Thanks &amp; Regards<br />
                    RuchiSoft Support Team<br />
                    <a href="mailto:suggest@RuchiSoft.co.in">suggest@RuchiSoft.co.in</a></td>
            </tr>
        </table>
    </p>
</asp:Content>



