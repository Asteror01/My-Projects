using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SkillSphere
{
    public partial class ourCourses : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCourses();
            }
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
    }
}