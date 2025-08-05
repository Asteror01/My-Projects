<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="loginPage.aspx.cs" Inherits="SkillSphere.loginPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container">
            <div class="row justify-content-center">
                <!-- Left side for the image -->
                <div class="col-md-6 d-none d-md-block">
                    <img src="Media/login.jpeg" alt="Login Image" class="img-fluid" />
                </div>
                <!-- Right side for the login form -->
                <div class="col-md-6">
                    <h4 class="text-center mb-4">Login to SkillSphere</h4>

                    <asp:TextBox ID="txtLoginEmail" runat="server" CssClass="form-control" placeholder="Email"></asp:TextBox><br />
                    <asp:TextBox ID="txtLoginPassword" runat="server" CssClass="form-control" placeholder="Password" TextMode="Password"></asp:TextBox><br />
                    <asp:Button ID="btnLogin" runat="server" CssClass="btn btn-primary w-100" Text="Login" OnClick="btnLogin_Click" /><br />
                    <div class="mt-3 text-center">
                        <span>Not registered?</span>
                        <a href="RegisterPage.aspx">Register</a> <!-- Link to the registration page -->
                    </div>
                </div>
            </div>
        </div>
</asp:Content>
