create schema university;

create table university.students(
	student_id serial not null primary key,
	first_name varchar(50) not null,
	last_name varchar(50)not null,
	birth_date date,
	email varchar(20) not null unique
);

create table university.courses(
	course_id serial not null primary key,
	course_name varchar(100) not null,
	credit bigint
);

create table university.enrollments(
	enrollment_id serial not null primary key,
	student_id int not null references university.students(student_id) on delete cascade,
	course_id int not null references university.courses(course_id) on delete cascade,
	enroll_date date 
);

-- danh sach database
SELECT datname from pg_database;
-- danh sach schema
SELECT schema_name FROM information_schema.schemata;
-- cau truc bang Students
select column_name, data_type, is_nullable
from information_schema.columns
where table_name = 'students';
-- cau truc bang Courses
select column_name , data_type, is_nullable
from information_schema.columns
where table_name = 'courses';
-- cau truc bang enrollment
select column_name, data_type, is_nullable
from information_schema.columns
where table_name = 'enrollments'
