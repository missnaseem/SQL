--logical operators

--and operator
 select * from employee2;
 select first_name , age  , salary from employee2 
 where age >= 40 and salary >= 50000;

 --or operator
 select first_name , age  , salary from employee2 
 where age >= 60 or salary >= 90000;

 --not operator
  select first_name , department from employee2 
 where not (department='IT')

 