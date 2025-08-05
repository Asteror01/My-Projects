<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="coursesPage.aspx.cs" Inherits="SkillSphere.coursesPage" %>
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
    
    
    <div class="modal fade" id="mymodal" tabindex="-1" aria-labelledby="addCourseModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
     
                    <!-- Modal Header -->
                    <div class="modal-header">
                        <h5 class="modal-title" id="addCourseModalLabel">Add Course</h5>
                           <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    
                    <!-- Modal Body with Form -->
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="courseName" class="form-label">Course Name</label>
                            <asp:TextBox ID="txtcourseName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtcourseName" ErrorMessage="*"></asp:RequiredFieldValidator>
                        </div>
                        <div class="mb-3">
                            <label for="courseDescription" class="form-label">Course Description</label>
                            <asp:TextBox ID="txtcourseDescription" runat="server" TextMode="MultiLine" CssClass="form-control" Rows="3" required="required"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtcourseDescription" ErrorMessage="*"></asp:RequiredFieldValidator>
                        </div>
                        <div class="mb-3">
                            <label for="courseCategory" class="form-label">Course Category</label>
                            <asp:TextBox ID="txtcourseCategory" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtcourseCategory" ErrorMessage="*"></asp:RequiredFieldValidator>
                        </div>
                        <div class="mb-3">
                            <label for="skillLevel" class="form-label">Skill Level</label>
                            <asp:DropDownList ID="txtskillLevel" runat="server" CssClass="form-select" required="required">
                                <asp:ListItem Text="Select skill level" Value="" Enabled="false" Selected="True"></asp:ListItem>
                                <asp:ListItem Text="Beginner" Value="Beginner">Beginner</asp:ListItem>
                                <asp:ListItem Text="Intermediate" Value="Intermediate">Intermediate</asp:ListItem>
                                <asp:ListItem Text="Advanced" Value="Advanced">Advanced</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="mb-3">
                            <label for="videoLink" class="form-label">Video Link</label>
                            <asp:TextBox ID="txtvideoLink" runat="server" CssClass="form-control" TextMode="Url" required="required"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtvideoLink" ErrorMessage="*"></asp:RequiredFieldValidator>
                        </div>


                      <div class="mb-3">
                    <label for="courseImage" class="form-label">Course Image</label>
                    <asp:FileUpload ID="fileCourseImage" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="fileCourseImage" ErrorMessage="*" InitialValue=""></asp:RequiredFieldValidator>
                     </div>


                        <asp:HiddenField  ID="hdid"  runat="server"/>
                    </div>
                    
                    <!-- Modal Footer -->
                    <div class="modal-footer">
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Close</button>
                        <asp:Button ID="btnSaveCourse" runat="server" CssClass="btn btn-primary" Text="Save Course" OnClick="btnsave_Click" />
                    </div>
                </div>
            </div>
        </div>
   
    



    






<section Id="section">
<div class="row match-height">
<div class="col-12">
<div class="card">
<div class="card-header">
<asp:Button ID="Modal" runat="server" Text="Add Course" CssClass="btn btn-primary" OnClientClick="$('#mymodal').modal('show'); return true;" />

</div>
<div class="card-content">
<div class="card-body">
<div class="row">
<div class="col-md-12 col-12">




        <table id="myTable">
    <thead>
        <tr>
            <th>ID</th>
            <th>Course Name</th>
            <th>Course Category</th>
            <th>Course Skill</th>
            <th>Course Videolink</th>
            <th>Created Date</th>
            <th>Action</th>
        </tr>
    </thead>
    <tbody>
        <asp:Repeater ID="rptr1" DataSourceID="ds1" runat="server">
            <ItemTemplate>
                <tr class="separator">
                    <td> <%# Eval("course_id") %></td>
                    <td> <%# Eval("courseName") %></td>
                    <td> <%# Eval("courseCategory") %></td>
                    <td> <%# Eval("skillLevel") %></td>
                    <td> <%# Eval("videoLink") %></td>
                    <td> <%# Eval("createdAt") %></td>
                    <td>
                <asp:LinkButton ID="btnupdate" CommandName="Update" OnCommand="btnupdate_Command" CommandArgument='<%#Eval("course_id") %>' CssClass="btn btn-sm btn-primary"  runat="server"  ><i  class="bi bi-pencil"></i></asp:LinkButton>
            <%--            <asp:Button ID="btnupdate" CommandName="Update" OnCommand="btnupdate_Command" CommandArgument='<%#Eval("course_id") %>' CssClass="btn btn-sm brn-primary"  runat="server"  Text="Edit"></asp:Button>--%>
                       <asp:LinkButton CommandName="Delete" ID="btndlt" CommandArgument='<%#Eval("course_id") %>'
                        OnClientClick="return confirm('Are you sure you want to delete this !');"
    OnCommand="btndlt_Command" CssClass="btn btn-sm btn-danger" runat="server">
    <i class="bi bi-trash"></i>
</asp:LinkButton>

                 
                    
                    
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
    </div>


    </section>

<asp:SqlDataSource ID="ds1"
ConnectionString="<%$ConnectionStrings:LMSConnectionString %>" runat="server"
SelectCommand="select * from Courses"
/>
    

</asp:Content>


