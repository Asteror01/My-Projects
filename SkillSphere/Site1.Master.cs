using SkillSphere.Controller;
using SkillSphere.Models;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SkillSphere
{
    public partial class Site1 : System.Web.UI.MasterPage
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ManageNavigationItems();
            }
        }

        private void ManageNavigationItems()   
        {
            // Check if the user is logged in
            if (Session["ActiveUser"] != null)
            {
                Users loggedInUser = (Users)Session["ActiveUser"];
             
                bool isAdmin = Session["IsAdmin"] != null && (bool)Session["IsAdmin"];

                // Display the logged-in user navigation items
                UserProfileLink.Visible = true;
                UserProfileLink.Text = "Hello, " + loggedInUser.first_name;
                UserProfileLink.NavigateUrl = "UserProfilePage.aspx";
                LogoutLink.Visible = true;

                if (isAdmin)
                {

                    UserProfileLink.Visible = true;
                    UserProfileLink.Text = "Hello,Admin " + loggedInUser.first_name + "!";
                    // Display admin specific navigation items
                    ManageUsersLink.Visible = true;
                    ManageCoursesLink.Visible = true;
                    ManageEnrollmentsLink.Visible = true;
                }
                else
                {
                    // Hide admin specific navigation items
                    ManageUsersLink.Visible = false;
                    ManageCoursesLink.Visible = false;
                    ManageEnrollmentsLink.Visible = false;
                }
            }
            else
            {
                // Display the login and register links for unregistered users
                login.Visible = true;
                Register.Visible = true;

                // Hide the logged-in user and admin specific navigation items
                UserProfileLink.Visible = false;
                LogoutLink.Visible = false;
                ManageUsersLink.Visible = false;
                ManageCoursesLink.Visible = false;
                ManageEnrollmentsLink.Visible = false;
            }
        }


        protected void LogoutLink_Click(object sender, EventArgs e)
        {
            Session["ActiveUser"] = null;
            Session["IsAdmin"] = null;
            Session["ReturnUrl"] = null;
            Response.Redirect("default.aspx");
        }


    }
}


