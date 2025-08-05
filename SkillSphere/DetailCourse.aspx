<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DetailCourse.aspx.cs" Inherits="SkillSphere.DetailCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="https://cdnjs.cloudflare.com/ajax/libs/video.js/7.14.3/video-js.min.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <div class="container mt-5">
        <div class="row">
            <div class="col-md-8 offset-md-2">
                <h2 id="lblCourseName" runat="server"></h2>
                <div class="mb-4">
                 <%--   <video id="videoCourse" runat="server" class="video-js vjs-default-skin" controls preload="auto" width="640" height="264">
                        <source src="" runat="server" type="video/mp4">
                        Your browser does not support the video tag.
                    </video>--%>
                      <div id="videoCourse" runat="server"></div>
                </div>
                <div class="mb-4">
                    <p><strong>Description:</strong> <span id="lblCourseDescription" runat="server"></span></p>
                    <p><strong>Skill Level:</strong> <span id="lblSkillLevel" runat="server"></span></p>
                    <p><strong>Category:</strong> <span id="lblCategory" runat="server"></span></p>
                </div>
                <asp:Label ID="lblErrorMessage" runat="server" CssClass="text-danger"></asp:Label>
            </div>
            <div class="form-group mt-3">
 
    <asp:Button ID="coursebtnBack" runat="server" CssClass="btn btn-secondary" Text="Back" OnClick="coursebtnBack_Click" />
</div>
        </div>
    </div>
</asp:Content>
