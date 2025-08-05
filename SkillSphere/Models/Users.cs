using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SkillSphere.Models
{
    public class Users
    {
        public int user_id { get; set; }
        public String user_name { get; set; }
        public String first_name { get; set; }
        public String last_name { get; set; }
        public DateTime birth_date { get; set; }
        public String email { get; set; }
        public String password { get; set; }
        public String phone { get; set; }
        public String address { get; set; }
        public String user_type { get; set; }
        public String gender { get; set; }
        public DateTime created_date { get; set; }
    }
}