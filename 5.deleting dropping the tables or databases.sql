CREATE TABLE employee3(
			sr_no serial primary key,
			employee_name varchar,
			employee_position varchar,
			department varchar,
			salary numeric
);

SELECT * FROM  employee3
DROP TABLE  employee2
INSERT INTO employee3 (employee_name , employee_position , department , salary)
			VALUES ('saboora' , 'HR' , 'HR Department' , 60000.00),
			 		('sana', 'software engineer' , 'software' , 60000.00),
					 ('shifa', 'data analyst' , 'technical' , 60000.00);

truncate table employee3 restart identity
drop table employee2