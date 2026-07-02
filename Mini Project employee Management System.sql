-- mini project employee management system
create database company_management;

use company_management;
create table departments(dept_id int primary key,dept_name varchar(50) unique,location varchar(50) default 'Hyderabad');


desc departments;

create table employees (
emp_id int primary key,
emp_name varchar(50) not null,
email varchar(100) unique,
age int check (age>=18),
salary decimal(10,2),
city varchar(50) default 'Hyderabad',
dept_id int,
 joining_date date,
 foreign key(dept_id) references departments(dept_id));
 
 desc employees;
 insert into departments(dept_id ,dept_name,location) values(
 101,'IT','Hyderabad'),(102,'HR','Pune'),(
 103,'Finance','Chennai'),(104,'Marketing','Delhi'),(
 105,'Operations','Bangalore')
 ;
 
 select * from departments;
 
 desc employees;
 insert into employees values
 (1,'Dinesh','dinesh@gmail.com',22,85000.00,'Hyderabad',101,'2026-06-24');
 
 INSERT INTO employees
(emp_id, emp_name, email, age, salary, city, dept_id, joining_date)
VALUES
(2,'Kalyan','kalyan@gmail.com',24,65000.00,'Bangalore',102,'2025-01-15'),
(3,'Akhila','akhila@gmail.com',27,72000.00,'Chennai',103,'2024-08-20'),
(4,'Sushma','sushma@gmail.com',29,90000.00,'Mumbai',104,'2023-11-10'),
(5,'Anitha','anitha@gmail.com',31,78000.00,'Pune',101,'2022-06-18'),
(6,'Kavya','kavya@gmail.com',23,55000.00,'Hyderabad',102,'2025-09-05'),
(7,'Vikram',NULL,35,110000.00,'Delhi',103,'2021-04-12'),
(8,'Anjali','anjali@gmail.com',26,68000.00,'Kolkata',104,'2024-02-28'),
(9,'Rohit','rohit@gmail.com',30,95000.00,'Jaipur',105,'2023-07-14'),
(10,'Meera','meera@gmail.com',28,74000.00,'Visakhapatnam',101,'2025-03-22'),
(11,'Suresh','suresh@gmail.com',33,102000.00,'Lucknow',102,'2022-12-01'),
(12,'Pooja',NULL,25,61000.00,'Ahmedabad',103,'2024-05-17'),
(13,'Kiran','kiran@gmail.com',36,120000.00,'Bhopal',104,'2020-10-09'),
(14,'Neha','neha@gmail.com',22,58000.00,'Chandigarh',105,'2026-01-30'),
(15,'Amit','amit@gmail.com',29,83000.00,'Nagpur',101,'2023-09-11'),
(16,'Divya','divya@gmail.com',27,71000.00,'Mysore',102,'2024-06-25'),
(17,'Manoj','manoj@gmail.com',32,97000.00,'Coimbatore',103,'2022-08-19'),
(18,'Ritika','ritika@gmail.com',24,64000.00,'Indore',104,'2025-10-07'),
(19,'Naveen','naveen@gmail.com',34,108000.00,'Patna',105,'2021-05-23'),
(20,'Shreya','shreya@gmail.com',26,69000.00,'Surat',101,'2024-12-15');


select * from employees;

select emp_name,salary from employees;

select * from employees where city='Hyderabad';

select * from employees where salary>50000.00;

select * from employees where dept_id=101;

select * from employees where dept_id=102 or dept_id=103;

select * from employees where city <> 'Bangalore';

select * from employees where emp_name like 'a%';

select * from employees where emp_name like '%a';

select * from employees where city in ('Hyderabad','Bangalore','Chennai');

select * from employees where salary between 40000.00 and 70000.00;

select * from employees order by emp_name;

select * from employees order by emp_name desc;

select * from employees order by city,salary;

select count(*) As emp_count from employees;

select sum(salary) from employees;

select sum(salary)/count(*) as Avg_salary from  employees;

select max(salary) from employees;

select min(salary) from employees;

select dept_id,count(*) from employees group by dept_id;

select dept_id,sum(salary)/count(*) from employees group by dept_id;

select dept_id,max(salary) from employees group by dept_id;

select city ,sum(salary) from employees group by city;

select dept_id,count(*) from employees group by dept_id having count(*) >3;

select dept_id ,sum(salary)/count(*) from employees group by dept_id having sum(salary)/count(*)>50000.00;

select city,count(*) from employees group by city having count(*) >2;

create index emp_name_index on employees(emp_name);

create unique index email_index on employees(email);

show indexes from employees;

create user 'hr_user1'@'localhost' identified by 'hr123';

grant select, update on company_management.employees to 'hr_user1'@'localhost';

create user 'viewer_user'@'localhost' identified by 'viewer123';

grant select on company_management.employees to 'viewer_user'@'localhost';

show grants;

-- bonus
select dept_id,sum(salary)/count(*) as avg_salary 
from employees 
group by dept_id 
order by avg_salary desc limit 1;

select city,sum(salary) as salary 
from employees group by city 
order by salary desc limit 1;

select dept_id,sum(salary) from employees group by dept_id having sum(salary)>200000.00;




