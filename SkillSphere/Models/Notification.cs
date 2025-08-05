using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace 
   SkillSphere .Models
{
    public class Notification
    {
        public int notification_id { get; set; }
        public int user_id { get; set; }
        public string message { get; set; }
        public DateTime send_date { get; set; }
        public bool mark_read { get; set; }
    }
}