using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace SkillSphere.Controller
{
    public class NotificationController
    {
        private readonly SqlConnection con;
        public NotificationController()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LMSConnectionString"].ConnectionString;
            con = new SqlConnection(connectionString);
        }


        public int AddNotification(int user_id, string message)
        {
            con.Open();

            string insertQuery = "INSERT INTO Notifications (user_id, message, send_date, mark_read) VALUES (@UserId, @Message, @SendDate, @MarkRead); SELECT SCOPE_IDENTITY();";

            // Create the insert command and add parameters
            SqlCommand insertCommand = new SqlCommand(insertQuery, con);
            insertCommand.Parameters.AddWithValue("@UserId", user_id);
            insertCommand.Parameters.AddWithValue("@Message", message);
            insertCommand.Parameters.AddWithValue("@SendDate", DateTime.Now);
            insertCommand.Parameters.AddWithValue("@MarkRead", false);

            // Execute the insert command and retrieve the ID of the newly inserted row
            int NewNotificationId = Convert.ToInt32(insertCommand.ExecuteScalar());

            con.Close();
            return NewNotificationId;
        }
    }
}