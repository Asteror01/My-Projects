<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ourCourses.aspx.cs" Inherits="SkillSphere.ourCourses" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

 
        <div class="container">
            <div class="row my-3">
                <div class="col-md-8 offset-md-2">
                    <div class="input-group">
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search courses..." />
                        <div class="input-group-append">
                            <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearch_Click" />
                        </div>
                    </div>
                </div>
            </div>
            <div class="row">
                <asp:Repeater ID="rptrCourses" runat="server">
                    <ItemTemplate>
                        <div class="col-md-3 col-sm-6 mb-4">
                            <div class="card h-100">
                                <img class="card-img-top" src='<%# ResolveUrl(Eval("courseImage").ToString()) %>' alt="Course Image" style="height: 200px; object-fit: cover;">
                                <div class="card-body">
                                    <h5 class="card-title"><%# Eval("courseName") %></h5>
                                    <p class="card-text">Skill Level: <%# Eval("skillLevel") %></p>
                                    <p class="card-text">Category: <%# Eval("courseCategory") %></p>
                                    <a href="DetailCourse.aspx?course_id=<%# Eval("course_id") %>" OnClick class="btn btn-primary">Enroll Course</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

</asp:Content>
