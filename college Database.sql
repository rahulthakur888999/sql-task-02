CREATE TABLE college (
id INT PRIMARY KEY,
name VARCHAR,
location VARCHAR,
courses_offered INT
);

select * from college; 

INSERT INTO college (id, name, location, courses_offered) 
VALUES
(1, 's.p college', 'Chandrapur', 22),
(2, 'Janta college', 'Ghughus', 14),
(3, 'Sunflower College', 'Pune', 22),
(4, 'Global high college', 'Bangalore', 20),
(5, 'Mahatma gandhi College', 'Hyderabad', 14),
(6, 'ARC tech Institute', 'Chennai', 15),
(7, 'V.V.M college', 'Kolkata', 19),
(8, 'Aster acedemy College', 'Jaipur', 22),
(9, 'Raisony College', 'Nagpur', 13),
(10, 'Prasad Medical college', 'Lucknow', 24);

select * from college; 

CREATE TABLE student (
sid INT PRIMARY KEY,
name VARCHAR,
c_id INT,
age INT,
FOREIGN KEY (c_id) REFERENCES college(id)
);

select * from student;

INSERT INTO student (sid, name, c_id, age) 
VALUES
(101, 'Rahul Sharma', 1, 20),
(102, 'Priya Mehta', 2, 21),
(103, 'Amit Verma', 3, 22),
(104, 'Sneha Patil', 4, 19),
(105, 'Arjun Singh', 5, 20),
(106, 'Neha Gupta', 6, 23),
(107, 'Karan Joshi', 7, 21),
(108, 'Riya Deshmukh', 8, 22),
(109, 'Vikas Yadav', 9, 20),
(110, 'Anjali Nair', 10, 19),

(12, 'Arjun Verma', 3, 21),
(14, 'krishna Patil', 4, 20),
(15, 'Rahul Singh', 5, 21),
(16, 'Priyanshu Gupta', 6, 20),
(17, 'Karan verma', 7, 21),
(18, 'Supriya Das', 8, 20),
(19, 'Vivek Yadav', 9, 21),
(20, 'Anjali Lodh', 10, 20);

select * from student;

CREATE TABLE library (
lib_id INT PRIMARY KEY,
book_name VARCHAR,
c_id INT,
author VARCHAR,
FOREIGN KEY (c_id) REFERENCES college(id)
);

select * from library;

INSERT INTO library (lib_id, book_name, c_id, author) 
VALUES
(21, 'OOPS language', 1, 'Narasimha Karumanchi'),
(22, 'C Programing', 2, 'Silberschatz'),
(23, 'Basic Maths', 3, 'Korth'),
(24, 'Genral Knowledge', 4, 'Stuart Russell'),
(25, 'Scycology', 5, 'Tom Mitchell'),
(26, 'Advance Maths', 6, 'Andrew Tanenbaum'),
(27, 'Advance Jawa', 7, 'Guido van Rossum'),
(28, 'Machine learning', 8, 'Rajkumar Buyya'),
(29, 'Data Anlystic', 9, 'William Stallings'),
(30, 'Marchant Of Venice', 10, 'Seema Acharya');

select * from library;

select * from college;
select * from student;
select * from library;