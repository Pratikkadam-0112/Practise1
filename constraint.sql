create database classcons ;
use  classcons ;
-- not null
create table student1 (ID int, Last_name text not null, First_name text not null, city varchar(30));
desc student1 ;
insert into student1 value(1, "kadam", "Pratik", "satara");
insert into student1 (ID, First_name, city) value(2, "Reshma", "Pune"); -- gafter table name given value in bracket called mapping
insert into student1 (Last_name, First_name, city) value("M","Reshma", "Pune");
select * from student1 ;

-- unique key
create table shirtbrand (Id int, Brand_name varchar(30) unique, size varchar(30));
insert into shirtbrand value(1, "Allen_soly", 38),
(2,"Peter_England",40),
(3, "Allen_soly134", 32);
select * from shirtbrand ;

-- check constraint
create table person(Id int not null, `name` varchar(20) not null, age int check(age>=18));
insert into person value(1,'pratik',20);
insert into person value(2,'reshma',25);
insert into person value(3,'sachin',15);
insert into person value(4,'balaji',null);
select * from person ;

-- Defalult constraint
create table person1 (ID int not null, `Name` varchar(20) not null, age int, city varchar(20) default 'New york') ;
insert into person1 value (1,'pratik',25,'florida');
insert into person1 value(2,'Rohit',30, null);
insert into person1 (ID, `name`, age) value(3,'Sam',25); -- Here we can see default constraint how it work even we have not given city val
select * from person1 ;

-- Autoincrement constraint whenever we use autoconstraint we have to use primary key
create table animal(Id int auto_increment primary key, `name` varchar(20));
insert into animal(`name`) value ('Tiger'),('Dog'),('Monkey');


-- Enum constraint
create table shirt (Id int auto_increment primary key, `Name` varchar(20), size enum('small', 'medium', 'large', 'x-large'));
insert into shirt (Id, `Name`, size) value (11, 't-shirt', 'medium'),
(12, 'causal-shirt', 'small'),
(13, 'formal-shirt', 'large'),
(14, 'formal-shirt', 'x-large'),
(15, 'formal-shirt', null);
select * from shirt ;

-- all constraint in one table
create table employee(
id int auto_increment primary key,
`name` varchar(20) not null,
email varchar(30) not null unique,
dob int check(dob>2000) not null,
address varchar(30) not null default 'pune',
department enum('admin', 'account', 'enum', 'sales') not null default 'sales');
desc employee ;
insert into employee (id,`name`, email, dob, address, department) value (1, 'pratik','pratik@gmail.com', 2001,'satara', 'admin');
alter table employee modify column email varchar (35);
insert into employee value (2,'reshma','reshma@gmail.com', 2002,'pune', 'admin');
insert into employee value ('3','kkk','kkk@gmail.com','2003',null,'sales');
insert into employee value ('3','kkk','kkk@gmail.com','2003','sales');
insert into employee value ('3','kkk','kkk@gmail.com','2003','mumbai','sales');
select * from employee ;