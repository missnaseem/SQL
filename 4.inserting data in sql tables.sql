SELECT * FROM employee;

INSERT INTO  employee(employee_name,employee_position,employee_department,employee_hiredate,employee_salary)
		VALUES ('Saboora Naseem' , 'data analyst' , 'data science' , '2025-12-27' , 65000.00),
				('sana mahevish' , 'data analyst' , 'data science' , '2025-12-27' , 65000.00),
				('shifa mahreen' , 'data analyst' , 'data science' , '2025-12-27' , 65000.00),
				('Sumheri tabassum' , 'data analyst' , 'data science' , '2025-12-27' , 65000.00),
				('nashra rania' , 'data analyst' , 'data science' , '2025-12-27' , 65000.00);

TRUNCATE TABLE employee ;
TRUNCATE TABLE employee RESTART IDENTITY ;