create database CS420LabAssignment4;

use CS420LabAssignment4;

create table STUDENT(StudentID INT PRIMARY KEY, StudentName VARCHAR(50), StudentEmail VARCHAR(50), Major VARCHAR(20));
create table TUTOR(TutorID INT PRIMARY KEY, TutorName VARCHAR(50), TutorEmail VARCHAR(50)); 
create table COURSE(CourseID INT PRIMARY KEY, CourseTitle VARCHAR(50), Department VARCHAR(50));
create table ROOM(RoomID INT PRIMARY KEY, RoomBuilding VARCHAR(50), RoomCapacity INT);
create table TUTORINGSESSION(SessionID INT PRIMARY KEY, StudentID INT,TutorID INT, CourseID INT, RoomID INT, FOREIGN KEY (StudentID) REFERENCES STUDENT(StudentID),FOREIGN KEY (TutorID) REFERENCES TUTOR(TutorID),
FOREIGN KEY (CourseID) REFERENCES COURSE(CourseID),FOREIGN KEY (RoomID) REFERENCES ROOM(RoomID), SessionDate DATE, SessionTime TIME, SessionType VARCHAR(50), HourlyRate INT, DurationMinutes INT);

insert into STUDENT values(1,'Jimpe Foil','Foil@gmail.com','Crawling');
insert into STUDENT values(2,'Smift Bump','Bump@gmail.com','Walking backwards');
insert into STUDENT values(3,'Sleepy Rule','Rule@gmail.com','Staying awake');
insert into STUDENT values(4,'Grumpy Smith','Smith@gmail.com','Paper creating');
insert into STUDENT values(5,'Left Right','Right@gmail.com','Turning');

insert into TUTOR values(10,'Alvin Cerial','Cerial@gmail.com');
insert into TUTOR values(20,'Frank NotFrank','NotFrank@gmail.com');
insert into TUTOR values(30,'Drimp Blimp','Blimp@gmail.com');
insert into TUTOR values(40,'Blackberry Lemonade','Lemonade@gmail.com');
insert into TUTOR values(50,'Fril Mctom','Mctom@gmail.com');

insert into COURSE values(100,'Walking 101','Forward Backward Department');
insert into COURSE values(200,'Tree cutting 205','Paper Mill Department');
insert into COURSE values(300,'Turning left 315','Spin Department');
insert into COURSE values(400,'How To Coffee 420','Staying Awake Department');
insert into COURSE values(500,'Crawling For Freshmen 103','Crawling Department');

insert into ROOM values(1000,'Hallway 12', 8);
insert into ROOM values(2000,'Library second floor', 234);
insert into ROOM values(3000,'Student Lab space', 1);
insert into ROOM values(4000,'Collaboration Room 5', 23);
insert into ROOM values(5000,'Basement', 88);

insert into TUTORINGSESSION values(10000, 1, 10, 100, 1000,'2017-08-13','16:40:01','Study for Midterm', 15, 100);
insert into TUTORINGSESSION values(20000, 2, 20, 200, 2000,'2021-11-17','17:20:22','Study for final', 11, 30);
insert into TUTORINGSESSION values(30000, 3, 30, 300, 3000,'2019-12-18','14:35:15','Help with Lab', 16, 205);
insert into TUTORINGSESSION values(40000, 4, 40, 400, 4000,'2022-11-09','15:45:10','Help with concepts', 18, 134);
insert into TUTORINGSESSION values(50000, 5, 50, 500, 5000,'2026-03-22','13:41:11','Help with design', 21, 470);

select  x.RoomID, y.StudentName, z.TutorName, u.CourseTitle from TUTORINGSESSION x
join STUDENT y on x.StudentID = y.StudentId
join TUTOR z on x.TutorID = z.TutorID
join COURSE u on x.CourseID = u.CourseID;

select x.SessionID, x.SessionDate, x.SessionTime, x.RoomID, y.StudentName, z.TutorName, u.CourseTitle 
from TUTORINGSESSION x
join STUDENT y on x.StudentID = y.StudentId
join TUTOR z on x.TutorID = z.TutorID
join COURSE u on x.CourseID = u.CourseID
where y.StudentID = 2;

select x.SessionID, x.SessionDate, x.SessionTime, x.RoomID, y.StudentName, z.TutorName, u.CourseTitle 
from TUTORINGSESSION x
join STUDENT y on x.StudentID = y.StudentId
join TUTOR z on x.TutorID = z.TutorID
join COURSE u on x.CourseID = u.CourseID
where z.TutorID = 40;

select u.CourseTitle, u.CourseID
from COURSE u
left join TUTORINGSESSION x on u.CourseID = x.CourseID
group by u.CourseTitle, u.CourseID;


