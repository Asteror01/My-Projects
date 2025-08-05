<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminViewEnrollment.aspx.cs" Inherits="SkillSphere.AdminViewEnrollment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style>
     /* Center the table and limit its width */
#myTable_wrapper {
    width: 90%; /* Adjust the width as needed */
    margin: 0 auto; /* Center the table horizontally */
}

/* Style for the table headers */
#myTable thead th {
    background-color: #007bff;
    color: white;
    text-align: center;
    padding: 10px;
}

/* Style for the table rows */
#myTable tbody tr {
    background-color: #f8f9fa;
    text-align: center;
}

/* Zebra striping for rows */
#myTable tbody tr:nth-child(even) {
    background-color: #e9ecef;
}

/* Styling the Action buttons */
.btn {
    padding: 5px 10px;
    border-radius: 5px;
}

.btn-primary {
    background-color: #007bff;
    color: white;
}

.btn-danger {
    background-color: #dc3545;
    color: white;
}


    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Section to Display enrollment Details -->
    <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
    <section id="section">
        <div class="row match-height">
            <div class="col-12">
                <div class="card-content">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-12 col-12">
                                <table id="myTable" class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>Enrollment ID</th>
                                            <th>User Name</th>
                                            <th>User Email</th>
                                            <th>Course Name</th>
                                            <th>Enrollment Date</th>
                                             <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptr1" DataSourceID="ds1" runat="server">
                                            <ItemTemplate>
                                                <tr>
                                                    <td><%# Eval("enrollment_id") %></td>
                                                    <td><%# Eval("first_name") %></td>
                                                    <td><%# Eval("email") %></td>
                                                    <td><%# Eval("courseName") %></td>
                                                    <td><%# Eval("enrollmentDate", "{0:MM/dd/yyyy}") %></td>
                                                    <td>
                                                        <asp:LinkButton CommandName="Delete" ID="btndlt" CommandArgument='<%#Eval("enrollment_id") %>'
                                                            OnClientClick="return confirm('Are you sure you want to delete this?');"
                                                            OnCommand="btndlt_Command" CssClass="btn btn-sm btn-danger" runat="server"><i class="bi bi-trash"></i></asp:LinkButton>
                                                    </td>
                                                </tr>

                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SQL Data Source -->
    <asp:SqlDataSource ID="ds1"
    ConnectionString="<%$ ConnectionStrings:LMSConnectionString %>"
    runat="server"
    SelectCommand="SELECT u.first_name, u.email, c.courseName, e.enrollmentDate
                    FROM Enrollment e
                    JOIN Users u ON e.user_id = u.user_id
                    JOIN Courses c ON e.course_id = c.course_id">
</asp:SqlDataSource>
</asp:Content>
