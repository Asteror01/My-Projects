select * from Users
select * from Courses

INSERT INTO Courses (
    courseName,
    courseDescription,
    courseCategory,
    skillLevel,
    videoLink,
    courseImage,
    createdAt
)
VALUES (
    'Intro to HTML',
    'Learn the basics of HTML for web development.',
    'Web Development',
    'Beginner',
    'https://www.youtube.com/embed/dD2EISBDjWM',
    '~/Uploads/html-course.jpg',
    GETDATE()
);

select * from Courses
select * from Users

