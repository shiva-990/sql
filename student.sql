CREATE TABLE student (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    marks DECIMAL(5,2),
    email VARCHAR(100) UNIQUE,
    admission_date DATE
);

INSERT INTO student 
(first_name, last_name, age, gender, department, marks, email, admission_date)
VALUES
('Shiva', 'Chandra', 21, 'Male', 'CSE', 89.5, 'shiva@gmail.com', '2024-06-10'),
('Anu', 'Priya', 20, 'Female', 'ECE', 91.0, 'anu@gmail.com', '2024-06-12'),
('Rahul', 'Kumar', 22, 'Male', 'IT', 76.5, 'rahul@gmail.com', '2024-06-15');

select * from student;