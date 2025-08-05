using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using System.Web;

namespace SkillSphere.Models
{
    public class Courses
    {
        public int course_id { get; set; }
        public string courseName { get; set; }
        public string courseDescription { get; set; }
        public string courseCategory { get; set; }
        public string skillLevel { get; set; }
        public DateTime createdDate { get; set; }
        public string courseImage { get; set; }
        public string videoLink { get; set; }




    }
}