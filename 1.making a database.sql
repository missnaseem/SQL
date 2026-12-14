CREATE TABLE employee(
		employee_id SERIAL PRIMARY KEY , 
		employee_name VARCHAR(100) NOT NULL,
		employee_position VARCHAR(50) ,
		employee_department VARCHAR (50),
		employee_hiredate DATE,
		employee_salary NUMERIC (10,2)
);

SELECT * FROM employee;