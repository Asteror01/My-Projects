<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminUpdateUser.aspx.cs" Inherits="SkillSphere.AdminUpdateUser" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">



</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <h2 class="text-center my-4">Update User Information</h2>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <asp:Label ID="lblmsg" runat="server" CssClass="text-success"></asp:Label>

            <!-- First Name and Last Name in the same row -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label for="txtfirstName" class="form-label">First Name</label>
                    <asp:TextBox ID="txtfirstName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-md-6">
                    <label for="txtlastName" class="form-label">Last Name</label>
                    <asp:TextBox ID="txtlastName" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>

            <!-- Date of Birth and Gender in the same row -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <label for="txtbirthDate" class="form-label">Date of Birth</label>
                    <asp:TextBox ID="txtbirthDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
                <div class="col-md-6">
                    <label for="txtgender" class="form-label">Gender</label>
                    <asp:DropDownList ID="txtgender" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Select Gender" Value="" Enabled="false" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Male" Value="Male">Male</asp:ListItem>
                        <asp:ListItem Text="Female" Value="Female">Female</asp:ListItem>
                        <asp:ListItem Text="Other" Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <!-- Other fields take the whole row -->
            <div class="mb-3">
                <label for="txtemail" class="form-label">Email</label>
                <asp:TextBox ID="txtemail" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtphone" class="form-label">Phone Number</label>
                <asp:TextBox ID="txtphone" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtaddress" class="form-label">Address</label>
                <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="mb-3">
                <label for="txtuserType" class="form-label">User Type</label>
                <asp:DropDownList ID="txtuserType" runat="server" CssClass="form-select">
                    <asp:ListItem Text="Select User Type" Value="" Enabled="false" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Admin" Value="admin">Admin</asp:ListItem>
                    <asp:ListItem Text="User" Value="user">User</asp:ListItem>
                </asp:DropDownList>
            </div>
             <div class="mb-3">
     <label for="txtpassword" class="form-label">Password</label>
     <asp:TextBox ID="txtpassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
 </div>

            <asp:HiddenField ID="hdid" runat="server" />

            <div class="d-flex justify-content-between">
                <asp:Button ID="btnUpdateUser" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdateUser_Click" />
                <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-secondary" Text="Back" OnClick="btnCancel_Click" />
            </div>
        </div>
    </div>
</div>


</asp:Content>
