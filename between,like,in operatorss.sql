--between, like, in operators

--1)retrieve the data of employees whose salary is between 40000 and 60000
--2)find employees whose email addresses end with gmail.com
--3)retrieve employees who belong to either the finance or marketing department

--1)
 select * from employee2;
 select first_name , age , salary from employee2
 where salary between 40000 and 60000;

 --2)
select first_name , email , salary from employee2
where email like '%@gmail.com';

 --3)
select first_name , last_name , department from employee2
where department in ('Finance' , 'Marketing');