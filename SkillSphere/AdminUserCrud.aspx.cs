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
    public partial class AdminUserCrud : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUserRepeater();
            }
        }
        protected void btnsave_Click(object sender, EventArgs e)
        {
    

            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO Users (user_name, first_name, last_name, birth_date, email, password, phone, address, user_type, gender, created_date) " +
                                                "VALUES (@user_name, @first_name, @last_name, @birth_date, @email, @password, @phone, @address, @user_type, @gender, @created_date)", conn);

                // Adding parameters, making user_name the same as first_name
                cmd.Parameters.AddWithValue("@user_name", txtfirstName.Text);
                cmd.Parameters.AddWithValue("@first_name", txtfirstName.Text);
                cmd.Parameters.AddWithValue("@last_name", txtlastName.Text.Trim());
                cmd.Parameters.AddWithValue("@birth_date", Convert.ToDateTime(txtbirthDate.Text));
                cmd.Parameters.AddWithValue("@email", txtemail.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtpassword.Text.Trim());
                cmd.Parameters.AddWithValue("@phone", txtphone.Text.Trim());
                cmd.Parameters.AddWithValue("@address", txtaddress.Text.Trim());
                cmd.Parameters.AddWithValue("@user_type", txtuserType.SelectedValue);
                cmd.Parameters.AddWithValue("@gender", txtgender.SelectedValue);
                cmd.Parameters.AddWithValue("@created_date", DateTime.Now);

                int rowAffected = cmd.ExecuteNonQuery();
                conn.Close();

                if (rowAffected > 0)
                {
                    lblmsg.Text = "User saved successfully.";
                    BindUserRepeater(); // Refresh the repeater to show the newly added user
                }
                else
                {
                    lblmsg.Text = "Failed to save user.";
                }
            }
        }

        protected void btndlt_Command(object sender, CommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE user_id = @id", conn);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
                conn.Close();
            }
            BindUserRepeater();
            lblmsg.Text = "User deleted successfully.";
        }

        protected void btnupdate_Command(object sender, CommandEventArgs e)
        {
            string userId = e.CommandArgument.ToString();
            Response.Redirect($"AdminUpdateUser.aspx?user_id={userId}");
        }

        private void BindUserRepeater()
        {
            rptr1.DataBind();
            ScriptManager.RegisterStartupScript(this, GetType(), "initDataTable", "$(document).ready(function () { $('#myTable').DataTable(); });", true);
        }
    }
}