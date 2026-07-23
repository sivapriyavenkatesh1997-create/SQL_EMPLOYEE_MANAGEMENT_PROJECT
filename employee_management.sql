create database company_project;
use company_project;

create table employee ( emp_id int PRIMARY KEY, Name varchar(50),department varchar(30),salary int, city varchar(30),joining_date date );
INSERT INTO employee VALUES
(101,'Priya','IT',60000,'Chennai','2023-01-15'),
(102,'Venky','HR',55000,'Coimbatore','2022-08-10'),
(103,'Ravi','Finance',70000,'Madurai','2021-03-20'),
(104,'Vidyut','IT',75000,'Chennai','2020-11-01'),
(105,'Rashvi','Sales',40000,'Salem','2024-02-18'),
(106,'Karthik','IT',80000,'Chennai','2019-06-12'),
(107,'Anu','HR',50000,'Trichy','2023-09-25'),
(108,'Meena','Finance',72000,'Madurai','2022-04-18'),
(109,'Arun','Sales',45000,'Salem','2021-12-05'),
(110,'Divya','IT',68000,'Chennai','2023-07-08');

select * from employee;

# find the hightest salary
select max(salary) as highest_salary from employee;
#find the 2nd highest salary
select * from employee where salary=(select max(salary) from employee where salary<( select max(salary) from employee));
#find employees earning above average salary
select * from employee where salary > (select avg(salary) from employee);
#count employees in each department
select department,count(*) as total_emp from employee group by department;
#find the department with highest average salary
select department,avg(salary) as avg_salary from employee group by department order by avg_salary desc limit 1;

#display top-3 highest paid employee
select * from employee order by salary desc limit 3;
#find employee who joined after 2022
select * from employee where joining_date > '2022-12-31';
#find duplicate salaries
select DISTINCT salary from employee;
select salary,count(*) as total_saalry from employee group by salary having count(*)>1;
#rank employees by salary
select emp_id,name,department,city,joining_date,salary,rank() over(order by salary desc)as rn_no from employee;
#highest paid employee in each department
select department,max(salary) as high_salary from employee group by department;

#create a view
create view emp_view as select emp_id,name,department,joining_date from employee;
select * from emp_view;
#create a CTE
with emp_cte as (select * from employee)select * from emp_cte;
#use ROW_NUMBER()
select emp_id,name,department,city,joining_date,salary,row_number() over(order by salary desc)as row_no from employee;
#use DENCE_RANK()
select emp_id,name,department,city,joining_date,salary, DENSE_RANK() OVER (ORDER BY salary desc)as dence_no from employee;
#use LEAD() and LAG()
select emp_id,name,department,city,joining_date,salary, LEAD(salary) over(order by salary) as next_salary from employee;
select emp_id,name,department,city,joining_date,salary, LAG(salary) over(order by salary) as previous_salary from employee;
#write a subquery
select * from employee where salary > (select avg(salary) from employee);
#write a correlated subquery
select * from employee e1 where salary > (select avg(salary) from employee e2 where e1.department=e2.department);