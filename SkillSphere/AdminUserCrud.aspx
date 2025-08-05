<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminUserCrud.aspx.cs" Inherits="SkillSphere.AdminUserCrud" %>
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
<!-- Modal for Add/Edit User -->
<div class="modal fade" id="mymodal" tabindex="-1" aria-labelledby="addUserModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg"> <!-- Increased width -->
        <div class="modal-content">
            <!-- Modal Header -->
            <div class="modal-header">
                <h5 class="modal-title" id="addUserModalLabel">Add/Edit User</h5>
                <asp:Label ID="lblmsg" runat="server" Text="" CssClass="text-success"></asp:Label>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Modal Body with Form -->
            <div class="modal-body">
                <div class="row">
                    <div class="col-md-6 ">
                        <label for="first_name" class="form-label">First Name</label>
                        <asp:TextBox ID="txtfirstName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtfirstName" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-md-6 ">
                        <label for="last_name" class="form-label">Last Name</label>
                        <asp:TextBox ID="txtlastName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtlastName" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 ">
                        <label for="birth_date" class="form-label">Date of Birth</label>
                        <asp:TextBox ID="txtbirthDate" runat="server" CssClass="form-control" required="required" TextMode="Date"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtbirthDate" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-md-6 ">
                        <label for="gender" class="form-label">Gender</label>
                        <asp:DropDownList ID="txtgender" runat="server" CssClass="form-select" required="required">
                            <asp:ListItem Text="Select Gender" Value="" Enabled="false" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                            <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                            <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtgender" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                </div>
                <div class="row">
                    <div class="col-12 ">
                        <label for="email" class="form-label">Email</label>
                        <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" required="required" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtemail" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                  
                    <div class="col-12 ">
                        <label for="phone" class="form-label">Phone Number</label>
                        <asp:TextBox ID="txtphone" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtphone" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-12 ">
                        <label for="address" class="form-label">Address</label>
                        <asp:TextBox ID="txtaddress" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtaddress" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                    <div class="col-12 ">
                        <label for="user_type" class="form-label">User Type</label>
                        <asp:DropDownList ID="txtuserType" runat="server" CssClass="form-select" required="required">
                            <asp:ListItem Text="Select User Type" Value="" Enabled="false" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="admin"></asp:ListItem>
                            <asp:ListItem Text="User" Value="user"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txtuserType" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
                    </div>
                      <div class="col-12 ">
      <label for="password" class="form-label">Password</label>
      <asp:TextBox ID="txtpassword" runat="server" CssClass="form-control" TextMode="Password" required="required"></asp:TextBox>
      <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtpassword" ErrorMessage="*" CssClass="text-danger"></asp:RequiredFieldValidator>
  </div>
                </div>
                <asp:HiddenField ID="hdid" runat="server" />
            </div>

            <!-- Modal Footer -->
            <div class="modal-footer">
                <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Close</button>
                <asp:Button ID="btnSaveUser" runat="server" CssClass="btn btn-primary" Text="Save User" OnClick="btnsave_Click" />
            </div>
        </div>
    </div>
</div>


<!-- Section to Display Users -->
<section id="section">
    <div class="row match-height">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <asp:Button ID="Modal" runat="server" Text="Add User" CssClass="btn btn-primary" OnClientClick="$('#mymodal').modal('show'); return true;" />
                </div>
                <div class="card-content">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-12 col-12">
                                <table id="myTable" class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>User Name</th>
                                            <th>First Name</th>
                                            <th>Last Name</th>
                                            <th>Email</th>
                                            <th>Phone</th>
                                            <th>User Type</th>
                                            <th>Created Date</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptr1" DataSourceID="ds1" runat="server">
                                            <ItemTemplate>
                                                <tr>
                                                    <td><%# Eval("user_id") %></td>
                                                    <td><%# Eval("first_name") %></td>
                                                    <td><%# Eval("last_name") %></td>
                                                    <td><%# Eval("email") %></td>
                                                    <td><%# Eval("phone") %></td>
                                                    <td><%# Eval("address") %></td>
                                                    <td><%# Eval("user_type") %></td>
                                                    <td><%# Eval("created_date") %></td>
                                                    <td>
                                                        <asp:LinkButton ID="btnupdate" CommandName="Update" OnCommand="btnupdate_Command" CommandArgument='<%#Eval("user_id") %>' CssClass="btn btn-sm btn-primary" runat="server"><i class="bi bi-pencil"></i></asp:LinkButton>
                                                        <asp:LinkButton CommandName="Delete" ID="btndlt" CommandArgument='<%#Eval("user_id") %>' OnClientClick="return confirm('Are you sure you want to delete this?');" OnCommand="btndlt_Command" CssClass="btn btn-sm btn-danger" runat="server"><i class="bi bi-trash"></i></asp:LinkButton>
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

<!-- SQL Data Source -->
<asp:SqlDataSource ID="ds1"
    ConnectionString="<%$ ConnectionStrings:LMSConnectionString %>"
    runat="server"
    SelectCommand="SELECT * FROM Users">
</asp:SqlDataSource>
</asp:Content>
