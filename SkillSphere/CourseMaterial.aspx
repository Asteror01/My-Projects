<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="CourseMaterial.aspx.cs" Inherits="SkillSphere.CourseMaterial" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


    
    <style>
 .modal-lg-custom {
    width: 90%; /* Set the desired width */
    max-width: 95%; /* Optional: set a max-width to prevent the modal from getting too wide */
    height: 80vh; /* Set the desired height */
    overflow-y: auto; /* Add scrollbar if content exceeds height */
}
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


      <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="uploads/Python.svg.png" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">Python Learning Materials</h5>
                            <p class="card-text">Python is a versatile, high-level programming language known for its readability and simplicity, making it ideal for beginners. It's widely used in web development, data science, artificial intelligence, and automation. To start with Python, download the latest version from python.org and follow the installation instructions specific to your operating system. Verify the installation by running python --version in your terminal or command prompt. Write your first Python program by opening a text editor and typing: print("Hello, World!"). Save the file with a .py extension and run it from your terminal using python filename.py.
</p>
                            <asp:Button ID="Modal" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#contentModal').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="contentModal" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                                       <h3>Python Learning Materials</h3>
                        <p>
Python is a versatile, high-level programming language known for its readability and simplicity, making it ideal for beginners. It's widely used in web development, data science, artificial intelligence, and automation. To start with Python, download the latest version from python.org and follow the installation instructions specific to your operating system. Verify the installation by running python --version in your terminal or command prompt. Write your first Python program by opening a text editor and typing: print("Hello, World!"). Save the file with a .py extension and run it from your terminal using python filename.py.

<h4>Core Concepts</h4>
Understanding the core concepts of Python is crucial. Learn about different data types such as integers, floats, strings, lists, tuples, and dictionaries, and understand how to declare and use variables. Master control flow with conditional statements (if, elif, else) and loops (for, while) to control the execution of your programs. Write reusable code blocks by defining functions using the def keyword, and understand how to pass arguments and return values.

Advanced Topics
Once you're comfortable with the basics, dive into advanced topics. Object-Oriented Programming (OOP) allows you to structure your code in a modular way with classes and objects, inheritance, polymorphism, encapsulation, and abstraction. File handling involves reading from and writing to files using Python's built-in functions, and working with various file formats like CSV and JSON. Leverage popular libraries such as NumPy for numerical operations, Pandas for data manipulation, and Matplotlib for data visualization. Explore web development frameworks like Django and Flask to build robust web applications.

<h4>Project-Based Learning</h4>
Applying your knowledge through hands-on projects is an effective way to learn. Examples of projects include building a simple web application using Flask, performing data analysis on a dataset using Pandas, or creating an automation script to simplify repetitive tasks.
<h4>
Resources</h4>
To support your learning journey, use valuable resources like the official Python Documentation at docs.python.org and interactive tutorials on Codecademy and Real Python. Join Python communities such as Stack Overflow and Reddit to ask questions and share knowledge. Participate in coding challenges on platforms like HackerRank and LeetCode to sharpen your skills.

<h4>
Resources</h4>
Python is a powerful language that opens up many opportunities in various fields. Continuous practice and exploration of advanced topics will significantly enhance your skills and knowledge. Happy coding!</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>




          <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="uploads/" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">Java Learning Materials</h5>
                            <p class="card-text">Java is a robust, object-oriented programming language widely used for building enterprise-level applications, Android apps, and web applications. To get started, download and install the Java Development Kit (JDK) from oracle.com and set up your development environment.</p>
                            <asp:Button ID="Button1" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#JavaModal').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="JavaModal" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                                     <h3> Java Learning Materials</h3>
Java is a robust, object-oriented programming language widely used for building enterprise-level applications, Android apps, and web applications. To get started, download and install the Java Development Kit (JDK) from oracle.com and set up your development environment.

<h4>Core Concepts</h4>
Learn about basic data types such as int, float, char, and boolean, and understand how to declare and use variables. Master control flow with conditional statements (if, else if, else) and loops (for, while, do-while). Write reusable code by defining methods using the public static void keyword, and understand how to pass arguments and return values.

<h4>Advanced Topics</h4>
Object-Oriented Programming (OOP) is a fundamental concept in Java. Learn about classes and objects, inheritance, polymorphism, encapsulation, and abstraction. Understand exception handling using try-catch blocks, and explore file handling using Java’s I/O classes. Leverage powerful libraries and frameworks such as Spring for building enterprise applications, Hibernate for ORM, and Android SDK for mobile development.

<h4>Project-Based Learning</h4>
Apply your knowledge through hands-on projects like building a simple Java web application using Spring Boot, developing an Android app, or creating a desktop application with JavaFX.

<h4>Resources</h4>
Use resources like the official Java Documentation, tutorials on Codecademy and Oracle's Java Tutorials, and communities such as Stack Overflow and Reddit. Participate in coding challenges on platforms like HackerRank and LeetCode.
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>





          <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="uploads/R.png" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">R Learning Materials</h5>
                            <p class="card-text">R is a programming language and software environment used for statistical computing and graphics. It's widely used among statisticians and data miners for data analysis and developing statistical software. Download and install R from cran.r-project.org, and consider using RStudio, an integrated development environment (IDE) for R.</p>
                            <asp:Button ID="Button2" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#RModal').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="RModal" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                                     <h3>     R Learning Materials</h3>
R is a programming language and software environment used for statistical computing and graphics. It's widely used among statisticians and data miners for data analysis and developing statistical software. Download and install R from cran.r-project.org, and consider using RStudio, an integrated development environment (IDE) for R.

<h4>Core Concepts</h4>
Learn about data types such as vectors, matrices, lists, and data frames. Understand how to perform basic operations and statistical analysis using R functions. Master control flow with if-else statements and loops (for, while). Write reusable code with functions using the function keyword, and understand how to pass arguments and return values.

<h4>Advanced Topics</h4>
Dive into advanced statistical modeling and machine learning techniques using R packages such as caret, randomForest, and e1071. Explore data visualization using ggplot2, and understand how to manipulate data with dplyr and tidyr. Learn about reproducible research with RMarkdown and Shiny for building interactive web applications.

<h4>Project-Based Learning</h4>
Apply your knowledge through hands-on projects like performing data analysis on a dataset, creating visualizations with ggplot2, or building a Shiny web app.
<h4>Resources</h4>
Use resources like the official R Documentation, tutorials on DataCamp and Coursera, and communities such as Stack Overflow and Reddit. Participate in coding challenges on platforms like Kaggle.           </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>




          <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="uploads/download.jpeg" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">C# Learning Materials</h5>
                            <p class="card-text">C# is a modern, object-oriented programming language developed by Microsoft, widely used for developing Windows applications, web services, and games using the Unity game engine. Download and install Visual Studio, the IDE for C# development, from visualstudio.microsoft.com.</p>
                            <asp:Button ID="Button3" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#CSharp').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="CSharp" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                           <h3>C# Learning Materials</h3>
C# is a modern, object-oriented programming language developed by Microsoft, widely used for developing Windows applications, web services, and games using the Unity game engine. Download and install Visual Studio, the IDE for C# development, from visualstudio.microsoft.com.

<h4>Core Concepts</h4>
Learn about basic data types such as int, float, string, and bool, and understand how to declare and use variables. Master control flow with conditional statements (if, else if, else) and loops (for, while). Write reusable code blocks by defining methods using the public static void keyword, and understand how to pass arguments and return values.

<h4>Advanced Topics</h4>
Object-Oriented Programming (OOP) is a key concept in C#. Learn about classes and objects, inheritance, polymorphism, encapsulation, and abstraction. Understand exception handling using try-catch blocks, and explore file handling with C#'s I/O classes. Leverage powerful libraries and frameworks such as ASP.NET for web development, Entity Framework for ORM, and Unity for game development.

<h4>Project-Based Learning</h4>
Apply your knowledge through hands-on projects like building a simple web application using ASP.NET, developing a Windows desktop application, or creating a game with Unity.

<h4>Resources</h4>
Use resources like the official C# Documentation, tutorials on Microsoft Learn and Codecademy, and communities such as Stack Overflow and Reddit. Participate in coding challenges on platforms like HackerRank and LeetCode.          
                </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
   





              <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="uploads/ruby.png" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">Ruby Learning Materials</h5>
                            <p class="card-text">
                                Ruby is a dynamic, open-source programming language with a focus on simplicity and productivity. It is best known for its use in web development, particularly with the Ruby on Rails framework. Download and install Ruby from ruby-lang.org.
                            </p>
                            <asp:Button ID="Button4" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#RubyModal').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="RubyModal" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                           <h3>Ruby Learning Materials</h3>
Ruby is a dynamic, open-source programming language with a focus on simplicity and productivity. It is best known for its use in web development, particularly with the Ruby on Rails framework. Download and install Ruby from ruby-lang.org.

<h4>Core Concepts</h4>
Learn about basic data types such as integers, floats, strings, arrays, and hashes, and understand how to declare and use variables. Master control flow with conditional statements (if, elsif, else) and loops (for, while, until). Write reusable code blocks by defining methods using the def keyword, and understand how to pass arguments and return values.

<h4>Advanced Topics</h4>
Object-Oriented Programming (OOP) is a fundamental concept in Ruby. Learn about classes and objects, inheritance, polymorphism, encapsulation, and abstraction. Understand exception handling using begin-rescue blocks, and explore file handling with Ruby’s I/O methods. Leverage powerful libraries and frameworks such as Ruby on Rails for web development, and Sinatra for lightweight web applications.

<h4>Project-Based Learning</h4>
Apply your knowledge through hands-on projects like building a simple web application using Ruby on Rails, creating a command-line tool, or developing a RESTful API.

<h4>Resources</h4>
Use resources like the official Ruby Documentation, tutorials on Codecademy and The Odin Project, and communities such as Stack Overflow and Reddit. Participate in coding challenges on platforms like HackerRank and Codewars.             </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>


              <div class="container mt-5">
            <div class="card mb-3" style="max-width: 100%;">
                <div class="row g-0">
                    <div class="col-md-4">
                        <img src="path/to/your-image.jpg" class="img-fluid rounded-start" alt="Course Image">
                    </div>
                    <div class="col-md-8">
                        <div class="card-body">
                            <h5 class="card-title">C++ Learning Materials</h5>
                            <p class="card-text">
                                C++ is a powerful, high-performance programming language widely used for system/software development, game development, and performance-critical applications. Download and install a C++ compiler like GCC, and consider using an IDE such as Visual Studio or Code::Blocks.


                            </p>
                            <asp:Button ID="Button5" runat="server" Text="View Content" CssClass="btn btn-primary"
                                OnClientClick="$('#CPlus').modal('show'); return false;" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <!-- Modal -->
<div class="modal fade" id="CPlus" tabindex="-1" aria-labelledby="contentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-scrollable modal-lg-custom">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="contentModalLabel">Course Content</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                         <h3> C++ Learning Materials</h3>
C++ is a powerful, high-performance programming language widely used for system/software development, game development, and performance-critical applications. Download and install a C++ compiler like GCC, and consider using an IDE such as Visual Studio or Code::Blocks.

<h4>Core Concepts</h4>
Learn about basic data types such as int, float, char, and bool, and understand how to declare and use variables. Master control flow with conditional statements (if, else if, else) and loops (for, while, do-while). Write reusable code blocks by defining functions using the void keyword, and understand how to pass arguments and return values.

<h4>Advanced Topics</h4>
Object-Oriented Programming (OOP) is a key concept in C++. Learn about classes and objects, inheritance, polymorphism, encapsulation, and abstraction. Understand pointers and memory management, exception handling using try-catch blocks, and explore file handling with C++’s I/O classes. Leverage powerful libraries such as the Standard Template Library (STL) for data structures and algorithms.

<h4>Project-Based Learning</h4>
Apply your knowledge through hands-on projects like building a simple game, developing a system application, or creating a library for data processing.

<h4>Resources</h4>
Use resources like the official C++ Documentation, tutorials on Codecademy and LearnCpp, and communities such as Stack Overflow and Reddit. Participate in coding challenges on platforms like HackerRank and LeetCode.


                </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

</asp:Content>
