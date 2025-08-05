using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SkillSphere
{
    public partial class DetailCourse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is logged in
                if (Session["ActiveUser"] == null)
                {
                    // User is not logged in, redirect to login page
                    string returnUrl = Request.Url.AbsoluteUri; // Get the current URL
                    Response.Redirect("loginPage.aspx?returnUrl=" + returnUrl, true); // Redirect to login page with return URL
                }
                else
                {
                    // User is logged in, load course details
                    string courseId = Request.QueryString["course_id"];
                    if (!string.IsNullOrEmpty(courseId))
                    {
                        LoadCourseDetails(courseId);
                        int CourseId = Convert.ToInt32(Request.QueryString["course_id"]);
                        int userId = ((SkillSphere.Models.Users)Session["ActiveUser"]).user_id;
                        SaveEnrollment(CourseId, userId);
                    }
                    else
                    {
                        // Handle case where course_id is not provided
                        lblErrorMessage.Text = "Invalid course ID.";
                    }
                }
            }
        }

        private void LoadCourseDetails(string courseId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Courses WHERE course_id = @courseId", conn);
                cmd.Parameters.AddWithValue("@courseId", courseId);
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblCourseName.InnerText = reader["courseName"].ToString();
                    lblCourseDescription.InnerText = reader["courseDescription"].ToString();
                    lblSkillLevel.InnerText = reader["skillLevel"].ToString();
                    lblCategory.InnerText = reader["courseCategory"].ToString();

                    try
                    {
                        // Get the YouTube video link from the database
                        int videoLinkOrdinal = reader.GetOrdinal("videoLink");
                        if (videoLinkOrdinal != -1)
                        {
                            string videoLink = reader[videoLinkOrdinal].ToString();

                            // Create the iframe to embed the YouTube video
                            string youtubeIframe = $@"
                <iframe width=""640"" height=""360"" src=""{videoLink}"" frameborder=""0"" allowfullscreen>
                </iframe>
            ";

                            // Set the iframe as the InnerHtml of the videoCourse control
                            videoCourse.InnerHtml = youtubeIframe;
                        }
                        else
                        {
                            // Handle the case where the videoLink column doesn't exist
                            videoCourse.InnerHtml = "No YouTube video available for this course.";
                        }
                    }
                    catch (IndexOutOfRangeException ex)
                    {
                        // Handle the case where the videoLink column doesn't exist
                        videoCourse.InnerHtml = "No YouTube video available for this course.";
                    }
                }
                else
                {
                    lblErrorMessage.Text = "Course not found.";
                }
                reader.Close();
            }
        }
        private void SaveEnrollment(int courseId, int userId)
        {
            if (IsUserEnrolled(courseId, userId))
            {
                
                return;
            }


            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Enrollment (course_id, user_id, enrollmentDate) VALUES (@CourseId, @UserId, @EnrollmentDate)";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@CourseId", courseId);
                    command.Parameters.AddWithValue("@UserId", userId);
                    command.Parameters.AddWithValue("@EnrollmentDate", DateTime.Now);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }


        private bool IsUserEnrolled(int courseId, int userId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Enrollment WHERE course_id = @CourseId AND user_id = @UserId";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@CourseId", courseId);
                    command.Parameters.AddWithValue("@UserId", userId);

                    connection.Open();
                    int count = (int)command.ExecuteScalar();

                    return count > 0;
                }
            }
        }

        protected void coursebtnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("ourCourses.aspx");
        }
    }
}