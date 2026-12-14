--isnull , order by, limit , distinct operators

--1)find employees where the email column is null (if applicable)
select first_name , last_name , email 
from employee2
where email is null;

--2)list of employees sorted byt salary in descending order
select first_name , last_name , salary
from employee2
order by salary desc ;

--3)retrive the top 5 highest paid employees
select first_name , last_name , salary
from employee2
order by salary desc
limit 5;

--4) retirve the data of unique departments
select count (distinct department) as dept_unique_count
from employee2
