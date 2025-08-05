<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="SkillSphere.AboutUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


    <!-- FontAwesome for social media icons -->
    <link
        rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
        integrity="sha384-k6RqeWeci5ZR/Lv4MR0sA0FfDOMmT0C65KgfNfZ/ujE5BIR6YEEdz68FRxxnW6r7"
        crossorigin="anonymous"
    />

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #eaf2f8;
            color: #333;
        }

        .about-section {
            background: linear-gradient(rgba(58, 123, 213, 0.7), rgba(58, 123, 213, 0.7)),
                        url('https://source.unsplash.com/1600x400/?education,learning');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 0;
            text-align: center;
        }

        .about-section h1 {
            font-size: 3.5em;
            margin-bottom: 20px;
            font-weight: 700;
            letter-spacing: 2px;
        }

        .about-section p {
            font-size: 1.3em;
            max-width: 800px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .content {
            margin: 50px 0;
        }

        .content h2 {
            text-align: center;
            margin-bottom: 40px;
            color: #3a7bd5;
            font-size: 2.5em;
            font-weight: 600;
        }

        .content p {
            color: #555;
            font-size: 1.1em;
            line-height: 1.8;
        }

        .team-member {
            text-align: center;
            margin-bottom: 40px;
            transition: transform 0.3s ease-in-out;
        }

        .team-member:hover {
            transform: translateY(-10px);
        }

        .team-member img {
            border-radius: 10%;
            width: 150px;
            height: 150px;
            object-fit:cover;
            margin-bottom: 15px;
            box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.2);
        }

        .team-member h4 {
            margin-bottom: 10px;
            color: #3a7bd5;
            font-size: 1.5em;
        }

        .team-member p {
            font-size: 1.1em;
            color: #777;
        }

        .social-media-icons a {
            margin: 0 10px;
            text-decoration: none;
            font-size: 24px;
            color: #3a7bd5;
            transition: color 0.3s ease;
        }

        .social-media-icons a:hover {
            color: #ff7675;
        }

        .testimonial-card {
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            margin-bottom: 30px;
            transition: transform 0.3s ease;
        }

        .testimonial-card:hover {
            transform: translateY(-5px);
        }

        .testimonial-card p {
            font-style: italic;
            color: #666;
            font-size: 1.1em;
        }

        .testimonial-card h5 {
            margin-top: 15px;
            font-weight: bold;
            color: #3a7bd5;
        }

        .testimonial-card img {
            border-radius: 50%;
            width: 80px;
            height: 80px;
            object-fit:cover;
            margin-top: -40px;
            margin-bottom: 10px;
            border: 5px solid #fff;
            box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.2);
        }

        /* Responsive cards */
        .testimonial-row {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
        }

        .testimonial-col {
            flex: 0 1 calc(33.333% - 20px);
            margin: 10px;
        }

        @media (max-width: 768px) {
            .testimonial-col {
                flex: 0 1 calc(50% - 20px);
            }
        }

        @media (max-width: 576px) {
            .testimonial-col {
                flex: 0 1 100%;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

      <div class="about-section">
        <h1>About SkillSphere</h1>
        <p>
            Empowering learners around the globe with innovative educational resources that inspire, motivate, and drive success.
        </p>
    </div>

    <div class="container content">
        <!-- Our Mission and Vision -->
        <div class="row">
            <div class="col-md-6">
                <h2>Our Mission</h2>
                <p>
                    At SkillSphere, our mission is to provide a comprehensive and engaging learning experience that
                    fosters curiosity, creativity, and a lifelong love for learning. We strive to deliver innovative
                    educational tools and resources that empower individuals to achieve their full potential.
                </p>
            </div>
            <div class="col-md-6">
                <h2>Our Vision</h2>
                <p>
                    Our vision is to revolutionize the education landscape by creating an accessible, inclusive, and
                    adaptive learning environment where every learner can thrive. We aim to be a catalyst for change,
                    inspiring a brighter future through the power of knowledge and education.
                </p>
            </div>
        </div>

        <!-- Our Team -->
        <div class="row">
            <h2>Our Team</h2>

            <!-- Team Member 1 -->
            <div class="col-md-3 team-member">
                <img src="" alt="Team Member">
                <h4>John Doe</h4>
                <p>CEO & Founder</p>
                <div class="social-media-icons">
                    <a href="https://www.linkedin.com/in/johndoe" target="_blank"><i class="fab fa-linkedin"></i></a>
                    <a href="https://twitter.com/johndoe" target="_blank"><i class="fab fa-twitter"></i></a>
                </div>
            </div>

            <!-- Team Member 2 -->
            <div class="col-md-3 team-member">
                <img src="" alt="Team Member">
                <h4>Jane Smith</h4>
                <p>CTO</p>
                <div class="social-media-icons">
                    <a href="https://www.linkedin.com/in/janesmith" target="_blank"><i class="fab fa-linkedin"></i></a>
                    <a href="https://twitter.com/janesmith" target="_blank"><i class="fab fa-twitter"></i></a>
                </div>
            </div>

            <!-- Team Member 3 -->
            <div class="col-md-3 team-member">
                <img src="https://source.unsplash.com/150x150/?portrait,male" alt="Team Member">
                <h4>Mike Johnson</h4>
                <p>Head of Marketing</p>
                <div class="social-media-icons">
                    <a href="https://www.linkedin.com/in/mikejohnson" target="_blank"><i class="fab fa-linkedin"></i></a>
                    <a href="https://twitter.com/mikejohnson" target="_blank"><i class="fab fa-twitter"></i></a>
                </div>
            </div>

            <!-- Team Member 4 -->
            <div class="col-md-3 team-member">
                <img src="https://source.unsplash.com/150x150/?portrait,man" alt="Team Member">
                <h4>Emily Brown</h4>
                <p>Lead Designer</p>
                <div class="social-media-icons">
                    <a href="https://www.linkedin.com/in/emilybrown" target="_blank"><i class="fab fa-linkedin"></i></a>
                    <a href="https://twitter.com/emilybrown" target="_blank"><i class="fab fa-twitter"></i></a>
                </div>
            </div>
        </div>

        <!-- User Reviews as Cards -->
        <div class="row">
            <h2>User Reviews</h2>
            <div class="testimonial-row">

                <!-- Review Card 1 -->
                <div class="testimonial-col">
                    <div class="testimonial-card">
                        <img src="Uploads/profile1.jpg" alt="User">
                        <p>"SkillSphere has completely transformed the way I approach learning. The content is incredible!"</p>
                        <h5>Sarah Taylor</h5>
                    </div>
                </div>

                <!-- Review Card 2 -->
                <div class="testimonial-col">
                    <div class="testimonial-card">
                        <img src="uploads/profile2.jpg" alt="User">
                        <p>"The courses offered by SkillSphere are both informative and engaging. I've learned so much in a short amount of time!"</p>
                        <h5>Maria Hernandez</h5>
                    </div>
                </div>

                <!-- Review Card 3 -->
                <div class="testimonial-col">
                    <div class="testimonial-card">
                        <img src="uploads/profile3.jpg" alt="User">
                        <p>"A fantastic platform for anyone looking to enhance their skills. Highly recommend it to all learners!"</p>
                        <h5>James White</h5>
                    </div>
                </div>

            </div>
        </div>
    </div>


</asp:Content>
