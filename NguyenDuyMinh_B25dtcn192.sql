create database schoolmanagement;
use schoolmanagement;

-- bai 1
-- bang lop hoc
create table class (
    class_id int primary key,
    class_name varchar(100) not null,
    school_year varchar(20) not null
);

-- bang sinh vien
create table student (
    student_id int primary key,
    full_name varchar(100) not null,
    birth_date date,
    class_id int,
    
    foreign key (class_id) references class(class_id)
);




-- bai 2
-- bang sinh vien
create table student2 (
    student_id int primary key,
    full_name varchar(100) not null
);

-- bang mon hoc
create table subject (
    subject_id int primary key,
    subject_name varchar(100) unique not null,
    credits int check (credits > 0)
);




-- bai 3
-- bang dang ky mon hoc
create table enrollment (
    student_id int,
    subject_id int,
    enrollment_date date,
    
    primary key (student_id, subject_id),
    
    foreign key (student_id) references student2(student_id),
    foreign key (subject_id) references subject(subject_id)
);