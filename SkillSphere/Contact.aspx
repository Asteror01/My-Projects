<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="SkillSphere.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

   <style>
      
   </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container">
          <h1 class="text-center mt-5 mb-5" style="color: #2c3e50;">Get in Touch</h1>
    <p class="text-center lead" style="color: #7f8c8d;">We'd love to hear from you! Whether you have a question, feedback, or just want to say hello, feel free to reach out to us.</p>
    <div class="row mt-5">
        <div class="col-md-6">
            <h2 style="color: #2980b9;">Contact Information</h2>
            <ul class="list-group">
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-map-marker-alt"></i> <strong>Address:</strong> 123 Main St, Anytown, USA 12345</li>
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-phone-alt"></i> <strong>Phone:</strong> 555-555-5555</li>
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-envelope"></i> <strong>Email:</strong> <a href="mailto:info@example.com" style="color: #e74c3c;">info@example.com</a></li>
            </ul>
            <h2 class="mt-4" style="color: #2980b9;">Office Hours</h2>
            <ul class="list-group">
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-clock"></i> <strong>Monday - Friday:</strong> 9:00 AM - 5:00 PM</li>
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-clock"></i> <strong>Saturday:</strong> 10:00 AM - 2:00 PM</li>
                <li class="list-group-item" style="background-color: #ecf0f1; color: #34495e;"><i class="fas fa-clock"></i> <strong>Sunday:</strong> Closed</li>
            </ul>
        </div>
        <div class="col-md-6">
            <h2 style="color: #2980b9;">Follow Us</h2>
            <p style="color: #7f8c8d;">Stay connected with us through social media!</p>
            <ul class="list-inline">
                <li class="list-inline-item"><a href="#" target="_blank" class="text-primary"> <i class="fa-brands fa-facebook-f" style="color: #3b5998;"></i></a></li>
                <li class="list-inline-item"><a href="#" target="_blank" class="text-info"><i class="fa-brands fa-twitter" style="color: #1da1f2;"></i></a></li>
                <li class="list-inline-item"><a href="#" target="_blank" class="text-danger"><i class="fa-brands fa-linkedin" style="color: #0077b5;"></i></a></li>
                <li class="list-inline-item"><a href="#" target="_blank" class="text-primary"><i class="fa-brands fa-github" style="color: #333;"></i></a></li>
            </ul>
            <h2 class="mt-4" style="color: #2980b9;">Send Us a Message</h2>

            <form>
                <div class="form-group">
                    <label for="name" style="color: #34495e;">Name:</label>
                    <input type="text" class="form-control" id="name" placeholder="Your Name" style="border-color: #2980b9;">
                </div>
                <div class="form-group mt-2">
                    <label for="email" style="color: #34495e;">Email:</label>
                    <input type="email" class="form-control" id="email" placeholder="Your Email" style="border-color: #2980b9;">
                </div>
                <div class="form-group mt-2">
                    <label for="message" style="color: #34495e;">Message:</label>
                    <textarea class="form-control" id="message" rows="4" placeholder="Your Message" style="border-color: #2980b9;"></textarea>
                </div>
                <button type="submit" class="btn btn-primary mt-3" style="background-color: #2980b9; border-color: #2980b9;">Send Message</button>
            </form>
        </div>
    </div>
    <div class="row mt-5">
        <div class="col-md-12">
            <h2 style="color: #2980b9;">Find Us on the Map</h2>
            <p style="color: #7f8c8d;">We're located in the heart of Anytown. Come visit us!</p>
            <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3164.289185044615!2d-122.084051!3d37.385348!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x808fba02425ca5bf%3A0x6e3785b441f1701!2sGoogleplex%2C+Mountain+View%2C+CA!5e0!3m2!1sen!2sus!4v1643723428171!5m2!1sen!2sus" width="100%" height="400" frameborder="0" style="border: 0;" allowfullscreen=""></iframe>
        </div>
    </div>
</div>

     </div>


</asp:Content>









