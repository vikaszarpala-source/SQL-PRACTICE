-- My First SQL Practice


CREATE DATABASE sql_practice;

USE sql_practice;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);

INSERT INTO students
VALUES
(1, 'Vikas', 22, 'Pune'),
(2, 'Rahul', 21, 'Mumbai'),
(3, 'Amit', 23, 'Delhi');

SELECT * FROM students;