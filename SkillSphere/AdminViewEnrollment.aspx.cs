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
    public partial class AdminViewEnrollment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRepeater();
            }
        }

        private void BindRepeater()
        {
            try
            {
                ds1.SelectCommand = "SELECT e.enrollment_id, u.first_name, u.email, c.courseName, e.enrollmentDate FROM Enrollment e JOIN Users u ON e.user_id = u.user_id JOIN Courses c ON e.course_id = c.course_id";
                rptr1.DataSourceID = "ds1";
                rptr1.DataBind();
            }
            catch (Exception ex)
            {
                // Handle the exception
            }
        }
        protected void btndlt_Command(object sender, CommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlCommand cmd = new SqlCommand("DELETE FROM Enrollment WHERE enrollment_id = @id", conn);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
                BindRepeater();
                lblmsg.Text = "Enrollment deleted successfully.";
            }
            catch (Exception ex)
            {
                // Handle the exception
                lblmsg.Text = "An error occurred while deleting the enrollment.";
            }
        }
    }
}