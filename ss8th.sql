create database btthss8;
use btthss8;

create table Department (
dept_id int primary key auto_increment,
dept_name varchar(100) not null,
location varchar(100)
);

create table Employee (
emp_id int primary key auto_increment,
emp_name varchar(100) not null,
gender int default 1,
birth_date date,
salary DECIMAL,
dept_id int,
foreign key (dept_id) references Department(dept_id)

);

create table Project (
project_id int auto_increment primary key,
project_name varchar(150) not null,
emp_id int ,
foreign key (emp_id) references Employee(emp_id),
start_date date DEFAULT(CURRENT_DATE),
end_date DATE

);

-- c2

ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

ALTER TABLE Project
MODIFY project_name VARCHAR(200);

ALTER TABLE Project
ADD CONSTRAINT chk_project_date
CHECK (end_date >= start_date);

INSERT INTO Department (dept_id, dept_name, location) VALUES
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

 UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL;	

DELETE FROM Project
WHERE start_date < '2024-02-01';

