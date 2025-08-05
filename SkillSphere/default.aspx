<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="default.aspx.cs" Inherits="SkillSphere._default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <section class="bg-primary text-white text-center py-5">
            <div class="container">
                <h1 class="display-4">Welcome to SkillSphere</h1>
                <p class="lead">Your ultimate online learning platform</p>
                <a href="RegisterPage.aspx" class="btn btn-light btn-lg">Get Started</a>
            </div>
        </section>

        <!-- Features Section -->
        <section class="py-5">
            <div class="container">
                <div class="row text-center">
                    <div class="col-md-4 mb-4">
                        <div class="card border-0">
                            <div class="card-body">
                                <i class="bi bi-laptop display-4 text-primary mb-3"></i>
                                <h5 class="card-title">Online Courses</h5>
                                <p class="card-text">Access a variety of courses from anywhere, at any time.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card border-0">
                            <div class="card-body">
                                <i class="bi bi-people display-4 text-primary mb-3"></i>
                                <h5 class="card-title">Expert Instructors</h5>
                                <p class="card-text">Learn from industry experts and experienced educators.</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card border-0">
                            <div class="card-body">
                                <i class="bi bi-journal-bookmark display-4 text-primary mb-3"></i>
                                <h5 class="card-title">Certifications</h5>
                                <p class="card-text">Earn certificates to showcase your skills and knowledge.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Courses Section -->
        <section class="bg-light py-5">
            <div class="container">
                <div class="text-center mb-5">
                    <h2>Popular Courses</h2>
                    <p class="lead">Explore our most popular courses and start learning today</p>
                </div>
                <div class="row">
                    <div class="col-md-4 mb-4">
                        <div class="card">
                            <img src="Media/course1.jpg" class="card-img-top" alt="Course 1">

                            <div class="card-body">
                                <h5 class="card-title">Web Development</h5>
                                <p class="card-text">Learn to build websites and web applications from scratch.</p>
                                <a href="ourCourses.aspx" class="btn btn-primary">Enroll Now</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card">
                            <img src="Media/course1.jpg" class="card-img-top" alt="Course 2">
                            <div class="card-body">
                                <h5 class="card-title">Data Science</h5>
                                <p class="card-text">Master data analysis, visualization, and machine learning.</p>
                                <a href="ourCourses.aspx" class="btn btn-primary">Enroll Now</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card">
                            <img src="Media/course1.jpg" class="card-img-top" alt="Course 3">
                            <div class="card-body">
                                <h5 class="card-title">Digital Marketing</h5>
                                <p class="card-text">Learn the strategies and tools for successful digital marketing.</p>
                                <a href="ourCourses.aspx" class="btn btn-primary">Enroll Now</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials Section -->
        <section class="py-5">
            <div class="container">
                <div class="text-center mb-5">
                    <h2>What Our Students Say</h2>
                    <p class="lead">Hear from our students about their learning experiences</p>
                </div>
                <div class="row">
                    <div class="col-md-4 mb-4">
                        <div class="card border-0 shadow">
                            <div class="card-body">
                                <p class="card-text">"SkillSphere has completely transformed the way I learn. The courses are well-structured and the instructors are amazing."</p>
                                <h5 class="card-title">John Doe</h5>
                                <p class="card-text"><small class="text-muted">Web Development Student</small></p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card border-0 shadow">
                            <div class="card-body">
                                <p class="card-text">"The data science course helped me land my dream job. The practical projects and hands-on approach were incredibly valuable."</p>
                                <h5 class="card-title">Jane Smith</h5>
                                <p class="card-text"><small class="text-muted">Data Science Student</small></p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4 mb-4">
                        <div class="card border-0 shadow">
                            <div class="card-body">
                                <p class="card-text">"I love the flexibility of being able to learn at my own pace. The certification helped me advance my career."</p>
                                <h5 class="card-title">Michael Johnson</h5>
                                <p class="card-text"><small class="text-muted">Digital Marketing Student</small></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Call to Action Section -->
        <section class="bg-primary text-white text-center py-5">
            <div class="container">
                <h2>Ready to Start Learning?</h2>
                <p class="lead">Join thousands of learners and start your journey with SkillSphere today!</p>
                <a href="RegisterPage.aspx" class="btn btn-light btn-lg">Sign Up Now</a>
            </div>
        </section>

</asp:Content>
