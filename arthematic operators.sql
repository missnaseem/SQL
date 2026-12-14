select * from employee2;
--1)show 10% increment on salaries
select first_name , salary , (salary*0.10) as bonus
from employee2

--2)show annual salary and salary increment by 5% and montlhy new salary as well
select first_name , salary , (salary * 1.05) as bonus , (salary*12) as annual_salary , (salary*0.05) as montly_salary 
from employee2
