using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace SkillSphere
{
    public partial class AdminUpdateCourse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string courseId = Request.QueryString["course_id"];
                if (!string.IsNullOrEmpty(courseId))
                {
                    hdCourseId.Value = courseId;
                    LoadCourse(courseId);
                }
                else
                {
                    lblErrorMessage.Text = "Invalid course ID.";
                }
            }
        }

        private void LoadCourse(string courseId)
        {
            string conStr = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(conStr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Courses WHERE course_id = @id", conn);
                cmd.Parameters.AddWithValue("@id", courseId);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    txtCourseName.Text = dr["courseName"].ToString();
                    txtCourseDescription.Text = dr["courseDescription"].ToString();
                    txtCourseCategory.Text = dr["courseCategory"].ToString();
                    ddlSkillLevel.SelectedValue = dr["skillLevel"].ToString();
                    txtVideoLink.Text = dr["videoLink"].ToString();
                    imgCourseImage.ImageUrl = dr["courseImage"].ToString();
                }
                dr.Close();
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string courseId = hdCourseId.Value;
            string conStr = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;

            string courseImage = imgCourseImage.ImageUrl;

            if (fileCourseImage.HasFile)
            {
                try
                {
                    string filename = Path.GetFileName(fileCourseImage.PostedFile.FileName);
                    courseImage = "~/Uploads/" + filename;
                    fileCourseImage.SaveAs(Server.MapPath(courseImage));
                }
                catch (Exception ex)
                {
                    lblErrorMessage.Text = "Image upload failed: " + ex.Message;
                    return;
                }
            }

            using (SqlConnection conn = new SqlConnection(conStr))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"UPDATE Courses 
                    SET courseName=@name, courseDescription=@desc, courseCategory=@cat,
                        skillLevel=@level, videoLink=@video, courseImage=@img, updatedAt=GETDATE()
                    WHERE course_id=@id", conn);

                cmd.Parameters.AddWithValue("@name", txtCourseName.Text);
                cmd.Parameters.AddWithValue("@desc", txtCourseDescription.Text);
                cmd.Parameters.AddWithValue("@cat", txtCourseCategory.Text);
                cmd.Parameters.AddWithValue("@level", ddlSkillLevel.SelectedValue);
                cmd.Parameters.AddWithValue("@video", txtVideoLink.Text);
                cmd.Parameters.AddWithValue("@img", courseImage);
                cmd.Parameters.AddWithValue("@id", courseId);

                int rows = cmd.ExecuteNonQuery();
                if (rows > 0)
                {
                    lblMessage.Text = "Course updated successfully.";
                    lblErrorMessage.Text = "";
                }
                else
                {
                    lblErrorMessage.Text = "Update failed.";
                    lblMessage.Text = "";
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminUserCrud.aspx");
        }
    }
}
