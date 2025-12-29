create database btth_ss03;
use btth_ss03;

create table student (
	student_id int primary key auto_increment,
    full_name varchar(100) not null,
    email varchar(100) unique,
    gender enum('male','female','other') default('other'),
    date_of_birth date,
    class_name varchar(20) not null
);

create table subjects (
	subject_id int primary key auto_increment,
    subject_name varchar(250),
    credit_hours int check(credit_hours>0)
);

create table enrollment (
	subject_id int,
    student_id int,
    semester varchar(20),
    regist_date datetime default current_timestamp,
    foreign key (subject_id) references subjects(subject_id),
    foreign key (studet_id) references student(student_id)
);

insert into student (full_name,email,gender,date_of_birth,class_name) 
values ('nguyễn hoàng nhật','nhat@gmail.com','male','2004-07-01','cntt3'),
		('nguyễn minh duy','duy@gmail.com','male','2004-07-01','cntt3'),
		('trịnh khắc hưng','hung@gmail.com','male','2004-07-01','cntt3'),
		('lê thành long','long@gmail.com','male','2004-07-01','cntt3'),
		('hà quang huy','huy@gmail.com','male','2004-07-01','cntt3'),
		('hoang thiên sơn','son@gmail.com','male','2004-07-01','cntt3');

insert into subjects (subject_name,credit_hours) 
values ('c++','3'),
		('frontend','3'),
		('backend','3'),
		('java','3'),
		('csdl','3');
        
insert into enrollment (subject_id,student_id,semester) 
values ('1','1','học kỳ I_2024'),
		('2','2','học kỳ II_2024'),
        ('3','3','học kỳ I_2025'),
        ('4','4','học kỳ II_2025'),
        ('5','5','học kỳ I_2026');
        
update student 
set full_name='nguyễn hoàng nhật giỏi'
where student_id = 1;

update subjects
set subject_name='môn học lập trình c++'
where subject_id = 1;

delete from subjects
where subject_id = 2;

delete from subjects
where subject_id = 3;

insert into enrollment (subject_id,student_id,semester) 
values ('1','2','học kỳ I_2024');

delete from  enrollment
where studet_id = 2 and subject_id = 1;