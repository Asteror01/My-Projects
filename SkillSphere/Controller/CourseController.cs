using SkillSphere.Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace SkillSphere.Controller
{
    public class CourseController
    {

        private readonly SqlConnection con;
        public CourseController()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            con = new SqlConnection(connectionString);
        }
        public int InsertCourse(Courses course)
        {
            string query = @"INSERT INTO Course (courseName, courseDescription, courseCategory, skillLevel,videoLink, createdDate) 
                             VALUES (@Name, @Description, @Category, @SkillLevel,@VideoLink, @CreatedDate); 
                             SELECT SCOPE_IDENTITY();";

            SqlCommand command = new SqlCommand(query, con);
            command.Parameters.AddWithValue("@Name", course.courseName);
            command.Parameters.AddWithValue("@Description", course.courseDescription);
            command.Parameters.AddWithValue("@Category", course.courseCategory);
            command.Parameters.AddWithValue("@SkillLevel", course.skillLevel);
            command.Parameters.AddWithValue("@VideoLink", course.videoLink);
            command.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

            con.Open();
            object result = command.ExecuteScalar();
            con.Close();

            if (result != DBNull.Value)
            {
                int newCourseId = Convert.ToInt32(result);
                return newCourseId;
            }
            else
            {
                // Handle the case where no identity value was returned
                return -1; // or any other error handling mechanism
            }
        }

        public void UpdateCourse(int courseId, string name, string description, string category, string skillLevel, string videoLink)
        {
            string query = @"UPDATE Courses 
                             SET courseName = @Name, 
                                 courseDescription = @Description, 
                                 courseCategory = @Category, 
                                 skillLevel = @SkillLevel ,
                                 videoLink = @VideoLink
                             WHERE course_id = @CourseId";

            SqlCommand command = new SqlCommand(query, con);
            command.Parameters.AddWithValue("@Name", name);
            command.Parameters.AddWithValue("@Description", description);
            command.Parameters.AddWithValue("@Category", category);
            command.Parameters.AddWithValue("@SkillLevel", skillLevel);
            command.Parameters.AddWithValue("@VideoLink", videoLink);
            command.Parameters.AddWithValue("@CourseId", courseId);

            con.Open();
            command.ExecuteNonQuery();
            con.Close();
        }

        public void DeleteCourse(int courseId)
        {
            string query = "DELETE FROM Courses WHERE course_id = @CourseId";

            SqlCommand command = new SqlCommand(query, con);
            command.Parameters.AddWithValue("@CourseId", courseId);

            con.Open();
            command.ExecuteNonQuery();
            con.Close();
        }

        //public List<Course> GetAllCourses()
        //{
        //    List<Course> courses = new List<Course>();
        //    string query = "SELECT * FROM Courses";

        //    SqlCommand command = new SqlCommand(query, con);
        //    con.Open();

        //    using (SqlDataReader reader = command.ExecuteReader())
        //    {
        //        while (reader.Read())
        //        {
        //            Course course = new Course
        //            {
        //                course_id = Convert.ToInt32(reader["course_id"]),
        //                courseName = reader["courseName"].ToString(),
        //                courseDescription = reader["courseDescription"].ToString(),
        //                courseCategory = reader["courseCategory"].ToString(),
        //                skillLevel = reader["skillLevel"].ToString(),
        //                videoLink = reader["videoLink"].ToString(),
        //                createdDate = Convert.ToDateTime(reader["createdDate"])
        //            };
        //            courses.Add(course);
        //        }
        //    }
        //    con.Close();
        //    return courses;
        //}

        public DataTable GetAllCourses()
        {
            DataTable dt = new DataTable();
            string query = "SELECT * FROM Courses";

            SqlCommand command = new SqlCommand(query, con);
            SqlDataAdapter adapter = new SqlDataAdapter(command);
            try
            {
                con.Open();
                adapter.Fill(dt);
            }
            catch (SqlException ex)
            {
                // Log and handle exception
                // For example, log the exception message and stack trace
                Console.WriteLine(ex.Message);
            }
            finally
            {
                con.Close();
            }
            return dt;
        }

        public Courses GetCourseById(int courseId)
        {
            Courses course = null;
            string query = "SELECT * FROM Courses WHERE course_id = @CourseId";

            SqlCommand command = new SqlCommand(query, con);
            command.Parameters.AddWithValue("@CourseId", courseId);

            con.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                if (reader.Read())
                {
                    course = new Courses
                    {
                        course_id = Convert.ToInt32(reader["course_id"]),
                        courseName = reader["courseName"].ToString(),
                        courseDescription = reader["courseDescription"].ToString(),
                        courseCategory = reader["courseCategory"].ToString(),
                        skillLevel = reader["skillLevel"].ToString(),
                        videoLink = reader["videoLink"].ToString(),
                        createdDate = Convert.ToDateTime(reader["createdDate"])
                    };
                }
            }
            con.Close();
            return course;
        }

    }
}
 