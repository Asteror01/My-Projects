<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserProfilePage.aspx.cs" Inherits="SkillSphere.UserProfilePage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <style>
        .card {
            border: 1px solid #e0e0e0;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }

        .card:hover {
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.2);
        }

        .card img {
            border-top-left-radius: 5px;
            border-top-right-radius: 5px;
            height: 200px;
            object-fit: cover;
        }

        .card-title {
            font-size: 1.25rem;
        }

        .card-text {
            font-size: 0.9rem;
        }

        .user-details {
            border: 1px solid #e0e0e0;
            border-radius: 5px;
            padding: 20px;
            background-color: #f9f9f9;
            margin-bottom: 20px;
        }

        .user-details h3 {
            margin-top: 0;
        }

        .btn-primary {
            background-color: #007bff;
            border-color: #007bff;
        }

        .btn-primary:hover {
            background-color: #0056b3;
            border-color: #004085;
        }

        .search-container {
            margin-top: 20px;
            margin-bottom: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div class="container mt-5">
        <!-- User Details Section -->
        <div class="user-details">
            <h3>User Profile</h3>
            <p><strong>First Name:</strong> <asp:Label ID="lblFirstName" runat="server"></asp:Label></p>
            <p><strong>Last Name:</strong> <asp:Label ID="lblLastName" runat="server"></asp:Label></p>
            <p><strong>Email:</strong> <asp:Label ID="lblEmail" runat="server"></asp:Label></p>
            <p><strong>Address:</strong> <asp:Label ID="lblAddress" runat="server"></asp:Label></p>
        </div>

        <!-- Enrolled Courses Section -->
        <div class="row my-3">
            <div class="col-md-12">
                <h4>Enrolled Courses</h4>
                <div class="row">
                    <asp:Repeater ID="rptrEnrolledCourses" runat="server">
                        <ItemTemplate>
                            <div class="col-md-3 col-sm-6 mb-4">
                                <div class="card h-100">
                                    <img class="card-img-top" src='<%# ResolveUrl(Eval("courseImage").ToString()) %>' alt="Course Image" />
                                    <div class="card-body">
                                        <h5 class="card-title"><%# Eval("courseName") %></h5>
                                        <p class="card-text">Skill Level: <%# Eval("skillLevel") %></p>
                                        <p class="card-text">Enrolled Date: <%# Convert.ToDateTime(Eval("enrollmentDate")).ToShortDateString() %></p>
                                        <a href="DetailCourse.aspx?course_id=<%# Eval("course_id") %>" class="btn btn-primary">Continue</a>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>

        <!-- Preferred Courses Section -->
        <div class="search-container">
            <h4>Preferred Courses</h4>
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
                                    <a href="DetailCourse.aspx?course_id=<%# Eval("course_id") %>" class="btn btn-primary">Enroll Course</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>