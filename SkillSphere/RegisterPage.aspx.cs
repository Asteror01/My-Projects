using SkillSphere.Controller;
using SkillSphere.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SkillSphere
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(Request.QueryString["returnUrl"]))
            {
                Session["ReturnUrl"] = Request.QueryString["returnUrl"];
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                Users newuser = fetchFormData();
                if (newuser == null)
                {
                    return;
                }
                UsersController userController = new UsersController();
      
                int returned_user_id = userController.addUser(newuser);
                if (returned_user_id == -1)
                {
                    return;
                }
                newuser.user_id = returned_user_id;
                Session["ActiveUser"] = userController.GetUserById(newuser.user_id);



                //Response.Redirect("default.aspx");

                // Redirect to the return URL if available
                if (Session["ReturnUrl"] != null)
                {
                    string returnUrl = Session["ReturnUrl"].ToString();
                    Response.Redirect(returnUrl, true);
                }
                else
                {
                    Response.Redirect("default.aspx", true);
                }
            }
        }

            protected void CustomValidateIsEmailUnique(object sender, System.Web.UI.WebControls.ServerValidateEventArgs args)
            {
                String email = args.Value.ToString();
                UsersController usersController = new UsersController();

                // Check if the phone number is unique using the StudentManager
                args.IsValid = !usersController.IsUserEmailExists(email);
            }


            private Users fetchFormData()
            {
                Users newUser = null;
                if (Page.IsValid)
                {
                    String username = txtFirstName.Text;
                    String firstname = txtFirstName.Text;
                    String lastname = txtLastName.Text;
                    String gender = ddlGender.SelectedValue;
                    DateTime dateofbirth = Convert.ToDateTime(txtBirthDate.Text);
                    String address = txtAddress.Text;
                    String phone = txtRegisterPhone.Text;
                    String email = txtRegisterEmail.Text;
                    String user_type = "user";
                    String password = txtRegisterPassword.Text;
                    DateTime created_date = DateTime.Now;


                    newUser = new Users
                    {

                        user_name = username,
                        first_name = firstname,
                        last_name = lastname,
                        birth_date = dateofbirth,
                        email = email,
                        password = password,
                        phone = phone,
                        address = address,
                        user_type = user_type,
                        gender = gender,
                        created_date = created_date
                    };
                }
                return newUser;
            }

        }
    }
