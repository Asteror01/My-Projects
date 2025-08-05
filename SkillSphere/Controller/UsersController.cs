using 
   SkillSphere .Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;

namespace SkillSphere.Controller
{
    public class UsersController
    {
        private readonly SqlConnection con;
        public UsersController()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            con = new SqlConnection(connectionString);
        }



        public Users Login(string email, string password)
        {
           

            con.Open();
            string query = "SELECT * FROM Users WHERE email = @Email AND password = @Password";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Email", email);
            cmd.Parameters.AddWithValue("@Password", password);
            SqlDataReader reader = cmd.ExecuteReader();
           
            if (reader.Read())
            {
                Users user = new Users
                {
                    // Populate the user object with data from the database
                    user_id = Convert.ToInt32(reader["user_id"]),
                    user_name = reader["user_name"].ToString(),
                    first_name = reader["first_name"].ToString(),
                    last_name = reader["last_name"].ToString(),
                    birth_date = Convert.ToDateTime(reader["birth_date"]),
                    email = reader["email"].ToString(),
                    password = reader["password"].ToString(),
                    phone = reader["phone"].ToString(),
                    created_date = Convert.ToDateTime(reader["created_date"]),
                    address = reader["address"].ToString(),
                    user_type = reader["user_type"].ToString(),
                    gender = reader["gender"].ToString(),
                };

                return user;
            }
            con.Close();
            return null;
        }



        public int addUser(Users newuser)
        {
            try
            {
                con.Open();

                string insertQuery = @"INSERT INTO Users (user_name, first_name, last_name, birth_date, email, password, phone, address, user_type, gender, created_date)
                               VALUES (@UserName, @FirstName, @LastName, @BirthDate, @Email, @Password, @Phone, @Address, @UserType, @Gender, @CreatedDate);
                               SELECT SCOPE_IDENTITY();";
                // Create the insert command and add parameters
                SqlCommand insertCommand = new SqlCommand(insertQuery, con);
                insertCommand.Parameters.AddWithValue("@UserName", newuser.user_name);
                insertCommand.Parameters.AddWithValue("@FirstName", newuser.first_name);
                insertCommand.Parameters.AddWithValue("@LastName", newuser.last_name);
                insertCommand.Parameters.AddWithValue("@BirthDate", newuser.birth_date);
                insertCommand.Parameters.AddWithValue("@Email", newuser.email);
                insertCommand.Parameters.AddWithValue("@Password", newuser.password);
                insertCommand.Parameters.AddWithValue("@Phone", newuser.phone);
                insertCommand.Parameters.AddWithValue("@Address", newuser.address);

                insertCommand.Parameters.AddWithValue("@UserType", newuser.user_type);
                insertCommand.Parameters.AddWithValue("@Gender", newuser.gender);
                insertCommand.Parameters.AddWithValue("@CreatedDate", newuser.created_date);

                // Execute the insert command and retrieve the ID of the newly inserted row
                int userId = Convert.ToInt32(insertCommand.ExecuteScalar());

                con.Close();
                return userId;
            }
            catch (Exception ex)
            {
                Console.WriteLine("An error occurred: " + ex.Message);
                con.Close();
                return -1;
            }
        }



        public Users GetUserById(int user_id)
        {
            using (SqlCommand cmd = con.CreateCommand())
            {
                cmd.CommandType = CommandType.Text;
                cmd.CommandText = "SELECT * FROM Users WHERE user_id = @UserId ";
                cmd.Parameters.AddWithValue("@UserId", user_id);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    Users user = new Users
                    {
                        // Populate the user object with data from the database
                        user_id = Convert.ToInt32(reader["user_id"]),
                        user_name = reader["user_name"].ToString(),
                        first_name = reader["first_name"].ToString(),
                        last_name = reader["last_name"].ToString(),
                        birth_date = Convert.ToDateTime(reader["birth_date"]),
                        email = reader["email"].ToString(),
                        password = reader["password"].ToString(),
                        phone = reader["phone"].ToString(),
                        created_date = Convert.ToDateTime(reader["created_date"]),
                        address = reader["address"].ToString(),
                      
                        user_type = reader["user_type"].ToString(),
                        gender = reader["gender"].ToString(),
                    };

                    return user;
                }


                con.Close();
            }
            return null;
        }



        public bool IsUserEmailExists(String email)
        {
            using (SqlCommand cmd = con.CreateCommand())
            {

                cmd.CommandType = CommandType.Text;
                cmd.CommandText = "SELECT * FROM Users WHERE email = @Email";
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    con.Close();
                    return true;
                }
                con.Close();
                return false;
            }

        }
    }
}