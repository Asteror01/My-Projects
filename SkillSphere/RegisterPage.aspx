<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="RegisterPage.aspx.cs" Inherits="SkillSphere.RegisterPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="container">
            <div class="row justify-content-center">
                <!-- Left side for the image -->
                <div class="col-md-6 d-none d-md-block">
                    <img src="Media/login.jpeg" alt="Register Image" class="img-fluid" />
                </div>
                <!-- Right side for the registration form -->
                <div class="col-md-6">
                    <h4 class="text-center mb-4">Register to SkillSphere</h4>
                    <div class="row">
                        <div class="col-md-6">
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="First Name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidatorFirstname" runat="server" ControlToValidate="txtFirstName" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-6">
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Last Name"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidatorLastname" runat="server" ControlToValidate="txtLastName" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div><br />
                    <div class="row">
                        <div class="col-md-6">
                            <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control">
                                <asp:ListItem Value="Male">Male</asp:ListItem>
                                <asp:ListItem Value="Female">Female</asp:ListItem>
                                <asp:ListItem Value="Other">Other</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidatorGender" runat="server" ControlToValidate="ddlGender" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                        <div class="col-md-6">
                            <asp:TextBox ID="txtBirthDate" runat="server" CssClass="form-control" placeholder="Date of Birth" TextMode="Date"></asp:TextBox>
                        </div>
                    </div><br />
                    
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Address"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidatorAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator><br />
                   
                    <asp:TextBox ID="txtRegisterEmail" runat="server" CssClass="form-control" placeholder="Email"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidatorEmail" runat="server" ControlToValidate="txtRegisterEmail" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator><br />
                    
                    <asp:RegularExpressionValidator ID="RegularExpressionValidatorEmail" runat="server" ControlToValidate="txtRegisterEmail" ErrorMessage="Email Address Is Invalid" Display="Dynamic" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
                    <asp:CustomValidator ID="CustomValidatorUniqueEmail" runat="server" ControlToValidate="txtRegisterEmail" ErrorMessage="Email already exists" Display="Dynamic" OnServerValidate="CustomValidateIsEmailUnique"></asp:CustomValidator>
                    
                    <asp:TextBox ID="txtRegisterPhone" runat="server" CssClass="form-control" placeholder="Phone Number"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidatorPhone" runat="server" ControlToValidate="txtRegisterPhone" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator><br />
                   
                    <asp:TextBox ID="txtRegisterPassword" runat="server" CssClass="form-control" placeholder="Password" TextMode="Password"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidatorPassword" runat="server" ControlToValidate="txtRegisterPassword" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator><br />
                    
                    <asp:TextBox ID="txtRegisterConfirmPassword" runat="server" CssClass="form-control" placeholder="Confirm Password" TextMode="Password"></asp:TextBox><br />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidatorConfirmPassword" runat="server" ControlToValidate="txtRegisterConfirmPassword" ErrorMessage="*" Display="Dynamic"></asp:RequiredFieldValidator><br />
                    <asp:CompareValidator ID="CompareValidatorConfirmPassword" runat="server" ControlToValidate="txtRegisterConfirmPassword" ControlToCompare="txtRegisterPassword" ErrorMessage="Passwords don't match." Display="Dynamic"></asp:CompareValidator><br />
                    <asp:LinkButton ID="btnRegister" runat="server" CssClass="btn btn-primary w-100" Text="Register" OnClick="btnRegister_Click" /><br />
                    <div class="mt-3 text-center">
                        <span>Already registered?</span>
                        <a href="Login.aspx">Login</a> 
                    </div>
                </div>
            </div>
        </div>
</asp:Content>
