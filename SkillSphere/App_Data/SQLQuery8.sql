select * from Users
CREATE TABLE Courses (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    courseName NVARCHAR(255) NOT NULL,
    courseDescription NVARCHAR(MAX),
    courseCategory NVARCHAR(100),
    skillLevel NVARCHAR(50),
    videoLink NVARCHAR(500),
    courseImage NVARCHAR(500),
    createdAt DATETIME DEFAULT GETDATE(),
    updatedAt DATETIME NULL
);
drop TABLE Courses

select * from Courses