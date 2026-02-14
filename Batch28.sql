create database batch28

create table student
(
  roll int,
  sname varchar(20),
  sadd varchar(20),
  age int
)

create schema us

create table us.student
(
  roll int,
  sname varchar(20),
  sadd varchar(20),
  age int
)

insert into student values(101,'Sam','Mumbai',10)
insert into us.student values(101,'Sam','Mumbai',10)
select * from us.student

--1st Method
insert into student values(101,'Sam','Mumbai',10)

--2nd Method
insert into student(roll,sname,sadd,age) values(102,'Ram','Mumbai',10)

--3rd Method/ Null
insert into student(roll,sname,sadd) values(103,'Ram','Mumbai')

--4th Method/ Blank
insert into student(roll,sname,sadd,age) values(104,'Ram','Mumbai','')
insert into student(roll,sname,sadd,age) values(105,'Ram','',10)

---Update
update student
set sadd = 'Delhi' where roll = 103

---Delete
delete from student where roll = 102
delete from student

---Truncate
Truncate table student

---Drop
drop table student

---Alter
--Add Column
alter table student
add mobile int

--Add Column
alter table student
add email1 varchar(20), email2 varchar(20)

--Drop Existing Column
alter table student
drop column mobile

--Drop Multiple Existing Column
alter table student
drop column email1, email2

--Alter Existing Column
alter table student
alter column sadd varchar(200)

---Rename Column
exec sp_rename 'student.sname','stu_name','column'

---Rename Table
exec sp_rename 'student','student_new'


select * from student
*************************************************************************************

---OR
select * from customers where country = 'USA' OR country = 'UK' OR country = 'Germany' or country = 'Mexico'

---IN
select * from customers where country in ('USA','UK','Germany','Mexico')

---AND
select * from customers where country = 'USA' and city = 'portland'

---Not
select * from customers where not Country = 'USA'
select * from customers where Country != 'USA'
select * from customers where Country <> 'USA'
select * from customers where Country not in ('USA')

---Distinct
select * from customers
select distinct * from customers --- Row Level

select distinct country from customers ---Column Level
select distinct(country) from customers ---Column Level
select count(distinct(country)) from customers ---Column Level

---Alias
select count(distinct(country)) as countrycount from customers
select count(distinct(country)) as 'country count' from customers
select count(distinct(country)) countrycount from customers
select count(distinct(country)) 'country count' from customers

---Order By
select * from customers order by CustomerName
select * from customers order by CustomerName asc
select * from customers order by CustomerName desc
select * from customers order by country desc, customername asc
select country,customername from customers order by country desc, customername asc

--Top
select * from products
select * from products order by price
select top(1) * from products order by price
select top(1) * from products order by price desc

---Between (>= and <=)
select * from products where price >= 10 and price <= 20
select * from products where price between 10 and 20

---Wildcard
select * from customers where customername like 'A%'
select * from customers where customername like '%n'
select * from customers where customername like '_s%'
select * from customers where customername like '__s%'
select * from customers where customername like '%super%'
select * from customers where customername like '_a_i%'

---Aggregate Function(Sum/Min/Max/Avg/Count)
select * from products
select sum(price) as SumOfPrice from products
select min(price) as minOfPrice from products
select max(price) as maxOfPrice from products
select avg(price) as avgOfPrice from products
select count(price) as countOfPrice from products

---Group By
select * from customers
select country from customers group by country
select country,count(Country) as custcount from customers group by country

select country,count(Country) as custcount from customers
group by country
order by custcount desc

select country,city,count(Country) as custcount from customers
group by country, city
order by Country desc

select top(5) country,count(Country) as custcount from customers
group by country
order by custcount desc

---Having
select country,count(Country) as custcount from customers
group by country
having count(Country) >= 7
order by custcount desc

---Join
create table student2(ID int, Name varchar (20), Address varchar(50))
create table class(ID int, class varchar (20), section varchar(20))
insert into student2 values (1,'a','patna')
insert into student2 values(2,'b','delhi')
insert into student2 values(3,'c','bombay')
insert into student2 values(4,'b','punjab')
insert into student2 values(5,'e','patna')

insert into class values(4,5,'c')
insert into class values(5,2,'a')
insert into class values(6,6,'a')
insert into class values(7,7,'b')
insert into class values(8,1,'a')

---Inner Join
select * from student2
inner join class
on student2.id = class.id

---Left Join
select * from student2
left join class
on student2.id = class.id

---Right Join
select * from student2
Right join class
on student2.id = class.id

---Full Join
select * from student2
Full join class
on student2.id = class.id

select student2.id,student2.name,student2.address,class.id,class.class,class.section 
from student2
full join class
on student2.id = class.id

select s.id,s.name,s.address,c.id,c.class,c.section 
from student2 as s
full join class as c
on s.id = c.id

----Union/Union All
--1) Number of column should be same
--2) Order of the column should be same
--3) Data type of the column should be same

---Union
t1 = c1,c2,c3,c4
t2 = c1,c2,c3
t3 = c1,c2

select c1,c2,c3 from t1
union
select c1,c2,c3 from t2

select c1,c2 from t1
union
select c1,c2 from t2
union
select c1,c2 from t3

---Union All
select c1,c2,c3 from t1
union all
select c1,c2,c3 from t2

select c1,c2 from t1
union all
select c1,c2 from t2
union all
select c1,c2 from t3

---CASE
select *, 
case
	when price >=1 and price <=10 then 'Low'
	when price >=11 and price <=20 then 'Medium'
	when price >=21 and price <=100 then 'High'
	else 'NA'
end as rating
from products

---Select Into
select * from products
select * from product_new
drop table product_new

select * into product_new from products

select *, 
case
	when price >=1 and price <=10 then 'Low'
	when price >=11 and price <=20 then 'Medium'
	when price >=21 and price <=100 then 'High'
	else 'NA'
end as rating
into product_new from products

---select insert into
select * into product_new from products where 1=2

insert into product_new select * from products

---Auto Increment
create table student
(
	roll int identity(101,1),
	sname varchar(20),
	addr varchar(50)
)

select * from student

insert into student(sname,addr) values('Sam1','Del')
insert into student(sname,addr) values('Sam2','Del')
insert into student(sname,addr) values('Sam3','Del')

---Index (Clustered / Non Clustered)

---Single Column Index
create index skpcustindex
on customers(customerid)

---Multi Column Index
create index skpcustmultiindex
on customers(customername,address)

drop index customers.skpcustindex
drop index customers.skpcustmultiindex

---View
create view vw_us_customer
as
select * from customers where country = 'USA'

select * from vw_us_customer

---Stored Procedure

create procedure sp_us_customer
as
select * from customers where country = 'USA'

execute sp_us_customer

--------------------------------------------------------------------------------
create proc sp_rating_product_price
as
select *, 
case
	when price >=1 and price <=10 then 'Low'
	when price >=11 and price <=20 then 'Medium'
	when price >=21 and price <=100 then 'High'
	else 'NA'
end as rating
from products

exec sp_rating_product_price

--------------------------Single Parameter------------------------------------

create proc sp_country_customer @countryname varchar(20)
as
select * from customers where country = @countryname

exec sp_country_customer France

--------------------------Multi Parameter------------------------------------
create proc sp_country_city_customer @countryname varchar(20), @cityname varchar(20)
as
select * from customers where country = @countryname and city = @cityname

exec sp_country_city_customer USA, Portland

----Constraint
--1) Not Null
--2) Unique
--3) Primary Key
--4) Foreign Key
--5) check
--6) Default

select * from student
drop table student

---1) Not Null
create table Student
(
 roll int Not Null,
 sname varchar(20) Not Null,
 saddr varchar(20),
 age int
)

insert into student values(101,'Sam','Delhi',10)
insert into student values('','Sam','Delhi',10)
insert into student values(NULL,'Sam','Delhi',10)

---Unique
create table Student
(
 roll int unique,
 sname varchar(20),
 saddr varchar(20),
 age int
)

insert into student values(101,'Sam','Delhi',10)
insert into student values('','Sam','Delhi',10)
insert into student values(NULL,'Sam','Delhi',10)

---Primary Key (Not Null + Unique)

create table Student
(
 roll int primary key,
 sname varchar(20),
 saddr varchar(20),
 age int
)

insert into student values(101,'Sam','Delhi',10)
insert into student values('','Sam','Delhi',10)
insert into student values(NULL,'Sam','Delhi',10)

---4) Foreign Key
select * from class
select * from student
drop table class

create table class
(
classid int primary key,
roll int foreign key references student(roll),
sec varchar(2)
)

insert into class values(1002,101,'A')
insert into class values(1003,NULL,'A')
insert into class values(1004,'','A')

drop table class
drop table student


---5) Check
create table Student
(
 roll int,
 sname varchar(20),
 saddr varchar(20),
 age int check(age>5)
 )

 insert into student values(101,'Sam','Delhi',6)


 ---6) Default

create table Student
(
 roll int,
 sname varchar(20),
 saddr varchar(20) default 'Delhi',
 age int 
 )

select * from student
insert into student values(101,'Sam','Mumbai',6)
insert into student(roll,sname,age) values(101,'Sam',6)


---------Bulk Data Load Directly From External File-------------------------

create table actor
(
	id int,
	lastname varchar(20),
	firstname varchar(20),
	middlename varchar(20),
	suffix varchar(5)
)


bulk insert actor from 'C:\Users\Admin\Desktop\Batch28\actor.csv'
with
(
	format = 'CSV',
	firstrow = 2
)

select * from actor


----Coalesce
select * from actor
select id,lastname,firstname,middlename,coalesce(suffix,'Sr.') as suffix from actor

-------------------Window Function (Row Number / Rank / Dense Rank / Lead / Lag)----------------------
create table officedata
(
 employee_id int,
 employee_name varchar(50),
 department varchar(30),
 state varchar(10),
 salary int,
 age int,
 bonus int
)

bulk insert officedata from 'C:\Users\Admin\Desktop\Batch28\OfficeDataProject (1).csv'
with
(
	format = 'CSV',
	firstrow = 2
)

select * from officedata

select department,count(department) from officedata group by department

select 
department,
count(department) as count,
min(salary) as minsal,
max(salary) as maxsal
from officedata group by department

---Over Clause
select *,
min(salary) over(partition by department) as minsal,
max(salary) over(partition by department) as maxsal
from officedata


---Row Number
select * ,
ROW_NUMBER() over(partition by department order by salary) as rn from officedata

select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn from officedata


---Find second highest salary from each department-----------

select * from 
(select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn from officedata) as subtable
where rn = 2


---Find second and 4th highest salary from each department-----------

select * from 
(select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn from officedata) as subtable
where rn in (2,4)

---Rank
P-2000-1
A-3000-2
B-3000-2
S-3000-2
C-4000-5

select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk 
from officedata


---Dense Rank
P-2000-1
A-3000-2
B-3000-2
C-4000-3

select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk,
dense_rank() over(partition by department order by salary desc) as drnk
from officedata

---Lead
select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk,
dense_rank() over(partition by department order by salary desc) as drnk,
lead(salary,1) over(partition by department order by salary asc) as led
from officedata


select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk,
dense_rank() over(partition by department order by salary desc) as drnk,
lead(salary,2) over(partition by department order by salary asc) as led
from officedata


---Lag
select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk,
dense_rank() over(partition by department order by salary desc) as drnk,
lead(salary,1) over(partition by department order by salary asc) as led,
lag(salary,1) over(partition by department order by salary asc) as lg
from officedata

select * ,
ROW_NUMBER() over(partition by department order by salary desc) as rn,
rank() over(partition by department order by salary desc) as rnk,
dense_rank() over(partition by department order by salary desc) as drnk,
lead(salary,1) over(partition by department order by salary asc) as led,
lag(salary,2) over(partition by department order by salary asc) as lg
from officedata


--------------------------------THE END-----------------------------------------