drop table if exists employee2

CREATE TABLE employee2 (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2),
    joining_date DATE,
    age INT
);

select * from employee2
select employee_id, first_name from employee2
select count(*) from employee2