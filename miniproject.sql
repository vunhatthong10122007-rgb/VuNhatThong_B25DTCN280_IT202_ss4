create database online_learning;
use online_learning;

create table Student(
    stdId int primary key auto_increment,
    fullName varchar(50) not null,
    DOB date not null,
    email varchar(50) not null unique
);

create table Instructor(
    insId int primary key auto_increment,
    fullName varchar(50) not null,
    email varchar(50) not null unique
);

create table Course(
    courseID int primary key auto_increment,
    courseName varchar(50) not null,
    `description` varchar(100) not null,
    lessons int not null,
    insId int,
    foreign key(insId) references Instructor(insId)
);

create table Enrollment(
    courseID int,
    stdId int,
    enrollDate date default (current_date),
    primary key(courseID, stdId),
    foreign key(courseID) references Course(courseID),
    foreign key(stdId) references Student(stdId)
);

create table Result(
    courseID int,
    stdId int,
    midScore float check(midScore between 0 and 10),
    finalScore float check(finalScore between 0 and 10),
    primary key(courseID, stdId),
    foreign key(courseID, stdId)
    references Enrollment(courseID, stdId)
);

insert into Student(fullName, DOB, email) 
values
('Nguyen Van A', '2003-05-12', 'a@gmail.com'),
('Tran Thi B', '2002-11-23', 'b@gmail.com'),
('Le Van C', '2004-01-08', 'c@gmail.com'),
('Pham Thi D', '2003-07-19', 'd@gmail.com'),
('Hoang Van E', '2002-03-30', 'e@gmail.com');

insert into Instructor(fullName, email) 
values
('Nguyen Van T1', 't1@gmail.com'),
('Tran Thi T2', 't2@gmail.com'),
('Le Van T3', 't3@gmail.com'),
('Pham Thi T4', 't4@gmail.com'),
('Hoang Van T5', 't5@gmail.com');

insert into Course(courseName, `description`, lessons, insId) 
values
('JavaScript', 'Hoc JS co ban', 20, 1),
('HTML CSS', 'Xay dung giao dien', 15, 2),
('Java Core', 'Nen tang Java', 25, 3),
('SQL', 'Quan ly du lieu', 18, 4),
('Python', 'Nhap mon Python', 22, 5);

insert into Enrollment(courseID, stdId) 
values
(1,1),(2,1),(3,2),(4,3),(5,4);

insert into Result(courseID, stdId, midScore, finalScore) 
values
(1,1,7.5,8.0),
(2,1,6.5,7.0),
(3,2,8.0,9.0),
(4,3,5.5,6.5),
(5,4,9.0,9.5);

update Student
set email = 'newemail@gmail.com'
where stdId = 1;

update Course
set `description` = 'Hoc SQL tu nang cao'
where courseID = 4;

update Result
set finalScore = 10
where stdId = 1 and courseID = 1;

delete from Result
where stdId = 4 and courseID = 5;

delete from Enrollment
where stdId = 4 and courseID = 5;

select * from Student;
select * from Instructor;
select * from Course;
select * from Enrollment;
select * from Result;

-- tam khảo AI 
select s.fullName, c.courseName, r.finalScore
from Result r
join Student s on r.stdId = s.stdId
join Course c on r.courseID = c.courseID;