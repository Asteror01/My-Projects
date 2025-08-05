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

    public partial class loginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(Request.QueryString["returnUrl"]))
            {
                Session["ReturnUrl"] = Request.QueryString["returnUrl"];
            }

        }




        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtLoginEmail.Text.Trim();
            string password = txtLoginPassword.Text.Trim();

            // Input validation
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                Response.Write("<script>alert('Please enter both email and password');</script>");
                return;
            }

            UsersController userController = new UsersController();
            Users user = userController.Login(email, password);

            if (user != null)
            {
                Session["ActiveUser"] = user;
                Session["IsAdmin"] = user.user_type == "admin"; // Assuming the user_type is either "admin" or "user"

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
            else
            {
                Response.Write("<script>alert('Invalid email or password');</script>");
            }
        }


        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Register logic here...

            if (Session["ReturnUrl"] != null)
            {
                string returnUrl = Session["ReturnUrl"].ToString();
                Response.Redirect(returnUrl, true);
            }
            else
            {
                Response.Redirect("Index.aspx", true);
            }

        }
    }
}