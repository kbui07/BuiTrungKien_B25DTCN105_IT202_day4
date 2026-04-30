create database edu_pro;
use edu_pro;

create table teachers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(12,2) check (salary >= 0)
);

create table courses (
    id int primary key auto_increment,
    course_name varchar(100) not null,
    teacher_id int,
    credits int check (credits > 0),
    tuition_fee decimal(10,2) check (tuition_fee >= 0),
    foreign key (teacher_id) references teachers(id)
);

create table students (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date,
    gender varchar(10)
);

create table enrollments (
    id int primary key auto_increment,
    student_id int,
    course_id int,
    date date,
    score decimal(5,2),
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

insert into teachers (full_name, salary) values
('nguyen van a - it',15000000),
('tran thi b - business',12000000),
('le van c - it',18000000);

insert into courses (course_name, teacher_id, credits, tuition_fee) values
('lap trinh c',1,3,2000000),
('co so du lieu',1,3,2500000),
('marketing can ban',2,2,1800000),
('quan tri kinh doanh',2,3,2200000),
('tri tue nhan tao',3,4,3000000),
('ky nang mem',null,2,1500000);

insert into students (full_name, date_of_birth, gender) values
('nguyen an','2005-01-01','male'),
('tran binh','2005-02-02','female'),
('le cuong','2004-03-03','male'),
('pham dung','2005-04-04','male'),
('vo ha','2004-05-05','female'),
('do lan','2005-06-06','female'),
('hoang minh','2004-07-07','male'),
('ngo nam','2005-08-08','male'),
('bui oanh','2004-09-09','female'),
('dang phuc','2005-10-10','male');

insert into enrollments (student_id, course_id, date, score) values
(1,1,'2025-01-10',8.5),
(2,1,'2025-01-11',7.0),
(3,2,'2025-01-12',6.5),
(4,2,'2025-01-13',9.0),
(5,3,'2025-01-14',8.0),
(6,3,'2025-01-15',7.5),
(7,4,'2025-01-16',6.0),
(8,4,'2025-01-17',7.8),
(9,5,'2025-01-18',8.9),
(10,5,'2025-01-19',9.2),
(1,6,'2025-01-20',null),
(2,6,'2025-01-21',null),
(3,1,'2025-01-22',7.5),
(4,3,'2025-01-23',8.2),
(5,2,'2025-01-24',6.8);

update teachers
set salary = salary * 1.1
where full_name like '%it%';