using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SkillSphere.Models
{
    public class Enrollment
    {
        public int enrollment_id { get; set; }
        public int course_id { get; set; }
        public int user_id { get; set; }
        public DateTime enrollmentDate { get; set; }
    }
}