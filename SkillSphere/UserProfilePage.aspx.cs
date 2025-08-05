using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using SkillSphere.Controller;
using SkillSphere.Models;

namespace SkillSphere
{
    public partial class UserProfilePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserProfile();
                BindEnrolledCourses();
                BindCourses();
            }
        }

        private void BindEnrolledCourses()
        {
            int userId = GetUserId();
          

            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(@"
                SELECT c.course_id, c.courseName, c.courseImage, c.skillLevel, e.enrollmentDate
                FROM Enrollment e
                INNER JOIN Courses c ON e.course_id = c.course_id
                WHERE e.user_id = @userId", conn);

                    cmd.Parameters.AddWithValue("@userId", userId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count == 0)
                    {
                        Response.Write("No enrolled courses found.");
                        return;
                    }

                    rptrEnrolledCourses.DataSource = dt;
                    rptrEnrolledCourses.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("An error occurred: " + ex.Message);
            }
        }

        //private string GetUserId()
        //{
        //    // Retrieve user ID from session
        //    return Session["ActiveUser"] != null ? Session["ActiveUser"].ToString() : string.Empty;
        //}
        private int GetUserId()
        {
            object user = Session["ActiveUser"];
            if (user == null)
            {
                throw new Exception("User data is not available in the session.");
            }

            // Assuming that the user data is stored as a custom User class
            var userData = (Users)user;
            return userData.user_id;
        }



        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindCourses(txtSearch.Text);
        }

        private void BindCourses(string searchQuery = "")
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT course_id, courseName, courseCategory, skillLevel, videoLink, courseImage FROM Courses";

                if (!string.IsNullOrEmpty(searchQuery))
                {
                    query += " WHERE courseName LIKE @searchQuery OR courseCategory LIKE @searchQuery OR skillLevel LIKE @searchQuery";
                }

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (!string.IsNullOrEmpty(searchQuery))
                    {
                        cmd.Parameters.AddWithValue("@searchQuery", "%" + searchQuery + "%");
                    }

                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);
                        rptrCourses.DataSource = dt;
                        rptrCourses.DataBind();
                    }
                }
            }


        }
        private void LoadUserProfile()
        {
            int userId = GetUserId();
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand(@"
                SELECT first_Name, last_Name, email, address
                FROM Users
                WHERE user_id = @userId", conn);

                    cmd.Parameters.AddWithValue("@userId", userId);
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        lblFirstName.Text = reader["first_Name"].ToString();
                        lblLastName.Text = reader["last_Name"].ToString();
                        lblEmail.Text = reader["email"].ToString();
                        lblAddress.Text = reader["address"].ToString();
                    }
                    else
                    {
                        Response.Write("User details not found.");
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("An error occurred: " + ex.Message);
            }
        }


    }
}