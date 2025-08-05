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
    public partial class AdminUpdateUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                string userId = Request.QueryString["user_id"];
                if (!string.IsNullOrEmpty(userId))
                {
                    LoadUserData(userId);
                }
            }
        }

        private void LoadUserData(string userId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM Users WHERE user_id = @id", conn);
                cmd.Parameters.AddWithValue("@id", userId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtfirstName.Text = reader["first_name"].ToString();
                    txtlastName.Text = reader["last_name"].ToString();
                    txtbirthDate.Text = Convert.ToDateTime(reader["birth_date"]).ToString("yyyy-MM-dd");
                    txtemail.Text = reader["email"].ToString();
                    txtpassword.Text = reader["password"].ToString();
                    txtphone.Text = reader["phone"].ToString();
                    txtaddress.Text = reader["address"].ToString();
                    txtuserType.SelectedValue = reader["user_type"].ToString();
                    txtgender.SelectedValue = reader["gender"].ToString();
                    hdid.Value = userId;
                }
                reader.Close();
                conn.Close();
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("UPDATE Users SET user_name = @user_name, first_name = @first_name, last_name = @last_name, birth_date = @birth_date, email = @email, password = @password, phone = @phone, address = @address, user_type = @user_type, gender = @gender WHERE user_id = @user_id", conn);

                // Ensure user_name is the same as first_name
                string firstName = txtfirstName.Text.Trim();

                cmd.Parameters.AddWithValue("@user_name", firstName); // Set username to first name
                cmd.Parameters.AddWithValue("@first_name", firstName);
                cmd.Parameters.AddWithValue("@last_name", txtlastName.Text.Trim());
                cmd.Parameters.AddWithValue("@birth_date", Convert.ToDateTime(txtbirthDate.Text));
                cmd.Parameters.AddWithValue("@email", txtemail.Text.Trim());
                cmd.Parameters.AddWithValue("@password", txtpassword.Text.Trim());
                cmd.Parameters.AddWithValue("@phone", txtphone.Text.Trim());
                cmd.Parameters.AddWithValue("@address", txtaddress.Text.Trim());
                cmd.Parameters.AddWithValue("@user_type", txtuserType.SelectedValue);
                cmd.Parameters.AddWithValue("@gender", txtgender.SelectedValue);
                cmd.Parameters.AddWithValue("@user_id", hdid.Value);

                int rowsAffected = cmd.ExecuteNonQuery();
                conn.Close();

                if (rowsAffected > 0)
                {
                    lblmsg.Text = "User updated successfully.";
                    lblmsg.CssClass = "text-success";
                }
                else
                {
                    lblmsg.Text = "Failed to update user.";
                    lblmsg.CssClass = "text-danger";
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            // Redirect to the main admin page or list page
            Response.Redirect("AdminUserCrud.aspx");
        }
    }
}