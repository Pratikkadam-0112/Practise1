create database class ;
use class ;
create table student (id int, `name` varchar(20)); 

insert into student values(1, "pratik");
insert into student values(2, "reshma"),
(3, "sachin"),
(4, "balaji"),
(5, "saurabh"),
(6, "akash");
alter table student add column address varchar(30);
alter table student add column dob varchar(20) after `name`;
alter table student add column course varchar(20) first;
alter table student rename column dob to doj ;
describe student; -- used to describe table
update student set course = "Datascience" ;


select * from student ;
