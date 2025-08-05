<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminUpdateCourse.aspx.cs" Inherits="SkillSphere.AdminUpdateCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="container mt-5">
    <div class="row">
        <div class="col-md-6">
            <h2>Update Course</h2>
            <asp:HiddenField ID="hdCourseId" runat="server" />
            <div class="form-group mb-3">
                <label for="txtCourseName">Course Name</label>
                <asp:TextBox ID="txtCourseName" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group mb-3">
                <label for="txtCourseDescription">Course Description</label>
                <asp:TextBox ID="txtCourseDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
            </div>
            <div class="form-group mb-3">
                <label for="txtCourseCategory">Course Category</label>
                <asp:TextBox ID="txtCourseCategory" runat="server" CssClass="form-control" />
            </div>
            <div class="form-group mb-3">
                <label for="ddlSkillLevel">Skill Level</label>
                <asp:DropDownList ID="ddlSkillLevel" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Select skill level" Value="" />
                    <asp:ListItem Text="Beginner" Value="Beginner" />
                    <asp:ListItem Text="Intermediate" Value="Intermediate" />
                    <asp:ListItem Text="Advanced" Value="Advanced" />
                </asp:DropDownList>
            </div>
            <div class="form-group mb-3">
                <label for="txtVideoLink">Video Link</label>
                <asp:TextBox ID="txtVideoLink" runat="server" CssClass="form-control" TextMode="Url" />
            </div>
            <asp:Label ID="lblMessage" runat="server" CssClass="text-success" />
            <asp:Label ID="lblErrorMessage" runat="server" CssClass="text-danger" />
            <div class="form-group mt-3">
                <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary" Text="Update" OnClick="btnUpdate_Click" />
                <asp:Button ID="btnBack" runat="server" CssClass="btn btn-secondary" Text="Back" OnClick="btnBack_Click" />
            </div>
        </div>
        <div class="col-md-6 d-flex justify-content-center align-items-center">
            <div>
                <label for="fileCourseImage">Course Image</label>
                <asp:FileUpload ID="fileCourseImage" runat="server" CssClass="form-control-file mb-2" />
                <asp:Image ID="imgCourseImage" runat="server" CssClass="img-thumbnail" Width="200" Height="200" />
            </div>
        </div>
    </div>
</div>
</asp:Content>
