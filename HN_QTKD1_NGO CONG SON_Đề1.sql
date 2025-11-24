create database StudentScoreManagement;
use StudentScoreManagement;
create table student(
student_id varchar(10) primary key,
full_name varchar(100) not null,
date_of_birth date,
gender enum('nam','nu'),
email varchar(100) unique
);
create table subject(
Subject_id varchar(10) primary key,
Subject_name varchar(100) not null,
credit int not null default(1)
);
create table Result(
student_id varchar(10),
foreign key (student_id) references student(student_id),
Subject_id varchar(10),
foreign key (Subject_id) references subject(Subject_id),
score decimal(4,2),
primary key (student_id,Subject_id)
);
insert into Student(student_id,full_name,date_of_birth,gender,email)
values
('SV001', 'Nguyen Van A', '2000-01-15', 'Nam', 'a.nguyen@email.com'),
('SV002', 'Tran Thi B', '2001-05-20', 'Nu', 'b.tran@email.com'),
('SV003', 'Le Van C', '1999-11-02', 'Nam', 'c.le@email.com'),
('SV004', 'Pham Thi D', '2002-03-10', 'Nu', 'd.pham@email.com'),
('SV005', 'Hoang Van E', '2000-08-25', 'Nam', 'e.hoang@email.com');
insert into subject(Subject_id,Subject_name,credit)
values
('MH01', 'Co So Du Lieu', 3),
('MH02', 'Lap Trinh Java', 4),
('MH03', 'Lap Trinh Web', 3);
insert into Result(student_id,Subject_id,score)
values
('SV001', 'MH01', 8.5),
('SV001', 'MH02', 7.0),
('SV002', 'MH01', 9.0),
('SV002', 'MH02', 6.5),
('SV003', 'MH01', 5.5),
('SV003', 'MH03', 8.0),
('SV004', 'MH02', 4.0);
update subject
set subject_name = 'Co So Du Lieu Nang Cao'
where subject_id = 'MH01';
update result
set score = 5.5
where student_id = 'SV004' and subject_id = 'MH02';
delete from result
where student_id = 'SV001' and subject_id = 'MH02';
