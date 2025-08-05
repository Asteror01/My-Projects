using SkillSphere.Controller;
using SkillSphere.Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace SkillSphere
{
    public partial class coursesPage : System.Web.UI.Page
    {
        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Bind your data here
                BindRepeater();
            }
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {

           
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;


            string courseImagePath = "";

            if (fileCourseImage.HasFile)
            {
                try
                {
                    // Save the uploaded file to a specified path
                    string fileName = Path.GetFileName(fileCourseImage.PostedFile.FileName);
                    courseImagePath = "~/Uploads/" + fileName;
                    string filePath = Server.MapPath(courseImagePath);
                    fileCourseImage.SaveAs(filePath);
                }
                catch (Exception ex)
                {
                    lblmsg.Text = "File upload failed: " + ex.Message;
                    return;
                }
            }
            else
            {
                lblmsg.Text = "Please upload a course image.";
                return;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO Courses (courseName, courseDescription, courseCategory, skillLevel, videoLink, courseImage, createdDate) VALUES (@courseName, @courseDescription, @courseCategory, @skillLevel, @videoLink, @courseImage, @createdDate)", con);
                cmd.Parameters.AddWithValue("@courseName", txtcourseName.Text);
                cmd.Parameters.AddWithValue("@courseDescription", txtcourseDescription.Text);
                cmd.Parameters.AddWithValue("@courseCategory", txtcourseCategory.Text);
                cmd.Parameters.AddWithValue("@skillLevel", txtskillLevel.SelectedValue);
                cmd.Parameters.AddWithValue("@videoLink", txtvideoLink.Text);
                cmd.Parameters.AddWithValue("@courseImage", courseImagePath);
                cmd.Parameters.AddWithValue("@createdDate", DateTime.Now);

                int rowaffected = cmd.ExecuteNonQuery();
                con.Close();

                if (rowaffected > 0)
                {
                    lblmsg.Text = "Course saved successfully";
                    rptr1.DataBind(); // show newly added course
                }
                else
                {
                    lblmsg.Text = "Failed to save course";
                }
            }

        }
        protected void btndlt_Command(object sender, CommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();
            string connectionstring = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionstring))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("delete from Courses where course_id=@id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
            }
            rptr1.DataBind();
        }


        protected void btnupdate_Command(object sender, CommandEventArgs e)
        {
            //string id = e.CommandArgument.ToString();
            //hdid.Value = id;
            //string connectionstring = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            //using (SqlConnection conn = new SqlConnection(connectionstring))
            //{
            //    conn.Open();
            //    SqlCommand cmd = new SqlCommand("select * from Courses where course_id=@id", conn);
            //    cmd.Parameters.AddWithValue("@id", id);
            //    SqlDataReader dataReader = cmd.ExecuteReader();
            //    if (dataReader.Read())
            //    {
            //        txtcourseName.Text = dataReader["course_id"].ToString();
            //        txtcourseCategory.Text = dataReader["courseCategory"].ToString();
            //        txtskillLevel.Text = dataReader["skillLevel"].ToString();
            //        txtvideoLink.Text = dataReader["videoLink"].ToString();

            //    }
            //    dataReader.Close();
            //}

            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Course updated successfully.');", true);
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "OpenModalScript", "$('#mymodal').modal('show');", true);


            string courseId = e.CommandArgument.ToString();
            Response.Redirect($"AdminUpdateCourse.aspx?course_id={courseId}");
        }

        private void BindRepeater()
        {
            // Your logic to bind data to the repeater
            rptr1.DataBind();

            // Initialize the DataTable (client-side) after the repeater is bound
            ScriptManager.RegisterStartupScript(this, GetType(), "initDataTable", "$(document).ready(function () { $('#myTable').DataTable(); });", true);
          

        }

    }
    
}
