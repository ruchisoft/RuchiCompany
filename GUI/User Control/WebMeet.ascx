<%@ Control Language="C#" AutoEventWireup="true" CodeFile="WebMeet.ascx.cs" Inherits="User_Control_WebMeet" %>

<div class="form">			
              <asp:TextBox ID="txtName" runat="server" placeholder="Enter Your Name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName"
                    Display="None" ErrorMessage="Please Enter Your Name" SetFocusOnError="True"></asp:RequiredFieldValidator>
			  
			  <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter Your Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail"
                    Display="None" ErrorMessage="Please Enter Your Email Id" 
                SetFocusOnError="True"></asp:RequiredFieldValidator>
			  <asp:TextBox ID="txtPhone" runat="server" placeholder="Enter Your Contact No."></asp:TextBox>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ShowMessageBox="True"
                    ShowSummary="False" />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Invalid Email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="None"></asp:RegularExpressionValidator>
			  
			  <asp:Button ID="btnSubmit" runat="server" 
                Text="Submit" onclick="btnSubmit_Click" />
			
        <table id="tblMail" runat="server" style="width: 100%">
            <tr>
                <td style=" text-align: center">
                    <asp:HyperLink ID="HyperLink1" runat="server" Height="59px" ImageUrl="~/Image/vslogo.png"
                        NavigateUrl="http://www.RuchiSoft.com" Width="108px"></asp:HyperLink></td>
            </tr>
            <tr>
                <td>&nbsp;Dear <asp:Label ID="lblName" runat="server"></asp:Label>,</td>
            </tr>
            <tr>
                <td style=" text-align: justify">
                    &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; Thanks for your web meeting request. Our executive will contact you
                     to take it further.We look forward to have a nice meeting with you.<br />
                    <br />
                </td>
            </tr>
            <tr>
                <td>
                    Thanks &amp; Regards<br />
                    RuchiSoft Project Management Team<br />
                    <a href="mailto:info@RuchiSoft.co.in">info@RuchiSoft.co.in</a></td>
            </tr>
        </table>
    </div>
 
