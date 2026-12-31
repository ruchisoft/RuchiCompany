<%@ Page Language="C#" MasterPageFile="~/MasterPageChild.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" Title="Untitled Page" %>

<asp:Content  ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" Runat="Server">
  <title>Software Development Proposal | Website Development | Application | SEO</title>
<meta name="description" content="RuchiSoft is a offshore software development  firm specialized in application development and migration using microsoft .net technologies" />
<meta name="keywords" content="software development,offshore software development,website development, MVC tier architecture , Webservice , WCF , WPF , Silverlight Ajax JQuery"  />
                 
<meta name="copyright" content="RuchiSoft Consulting" />
<meta name="classification" content="Software Development Company,Outsourcing India, Development Company india, Software Development india, Offshore Outsourcing india, Offshore Software Website Development india" />

</head>
    <div style="text-align:center;padding-top:20px;"  align="center">
    <table border="1" style="width: 65%; border-collapse: collapse;">
        <tr>
            <td class="Vhead" colspan="2">
                &nbsp;Login Details
            </td>
        </tr>
        <tr>
            <td>
                <strong>&nbsp;User Id</strong></td>
            <td>
                <strong>&nbsp;:</strong>
                <asp:TextBox ID="txtName" Width="150px" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName"
                    Display="None" ErrorMessage="User Id Can Not Be Blank !!!"></asp:RequiredFieldValidator></td>
        </tr>
        <tr style="font-weight: bold; color: #294c72">
            <td>
                &nbsp;Password</td>
            <td>
                &nbsp;:
                <asp:TextBox ID="txtPwd" Width="150px" runat="server" TextMode="Password"></asp:TextBox>&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtPwd"
                    Display="None" ErrorMessage="Password Can Not Be Blank !!!"></asp:RequiredFieldValidator></td>
        </tr>
        <tr>
            <td colspan="2" style="text-align: center">
                &nbsp;&nbsp;<asp:Button ID="btnSubmit" runat="server" BackColor="#294c72" ForeColor="White"
                    OnClick="btnSubmit_Click" Text="Submit" />
                <asp:Button ID="btnCancel" runat="server" BackColor="#294c72" ForeColor="White" OnClick="btnCancel_Click"
                    Text="Cancel" CausesValidation="False" />
                <br />
                <asp:Label ID="lblErrorMsg" runat="server" ForeColor="Red"></asp:Label><br />
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                    ShowSummary="False" />
            </td>
        </tr>
    </table>
    </div>
</asp:Content>



