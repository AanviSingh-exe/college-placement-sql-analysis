CREATE TABLE students (
	student_id INT PRIMARY KEY ,
    student_name VARCHAR(50),
    department VARCHAR(50),
    cgpa DECIMAL(4,2) ,
    graduation_year INT
);
INSERT INTO students 
VALUES 
(101 , "Aanvi" , 'MECHANICAL' , 9.50 , 2028),
(102 , 'Priya' , 'MECHANICAL' , 9.2 , 2028),
(103 , 'Rohan' , 'MECHANICAL' , 8.7 , 2028),
(104 , 'Ananaya' , 'MECHANICAL' , 8.5 , 2028),
(105 , 'Rahul' , 'MECHANICAL' , 8.9 , 2028),
(106 , 'Shena' , 'MECHANICAL' , 9.1 , 2028),
(107 , 'Arjun' , 'MECHANICAL' , 9.3 , 2028),
(108 , 'Neha' , 'MECHANICAL' , 8.2 , 2028),
(109 , 'Karam' , 'MECHANICAL' , 8.1 , 2028),
(110 , 'Ishita' , 'MECHANICAL' , 7.8 , 2028);


CREATE TABLE companies (
	company_id INT PRIMARY KEY ,
    company_name VARCHAR(50),
    industry VARCHAR(50)
);
INSERT INTO companies
(company_id, company_name, industry)
VALUES
(201, 'Google', 'Technology'),
(202, 'Microsoft', 'Technology'),
(203, 'Amazon', 'E-commerce'),
(204, 'Tata Motors', 'Automobile'),
(205, 'Bosch', 'Manufacturing'),
(206, 'Accenture', 'Consulting'),
(207, 'JPMorgan Chase', 'Finance'),
(208, 'Infosys', 'IT Services'),
(209, 'Wipro', 'IT Services'),
(210, 'Deloitte', 'Consulting');


CREATE TABLE applications (
	application_id INT PRIMARY KEY ,
    student_id INT ,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES companies(company_id),
    status VARCHAR(50)
);
INSERT INTO applications
(application_id, student_id, company_id, status)
VALUES
(401, 101, 204, 'Selected'),
(402, 101, 205, 'Applied'),
(403, 102, 201, 'Selected'),
(404, 102, 202, 'Selected'),
(405, 103, 203, 'Rejected'),
(406, 103, 207, 'Applied'),
(407, 104, 204, 'Selected'),
(408, 104, 206, 'Applied'),
(409, 105, 202, 'Selected'),
(410, 105, 208, 'Rejected'),
(411, 106, 201, 'Applied'),
(412, 106, 210, 'Selected'),
(413, 107, 205, 'Applied'),
(414, 107, 209, 'Rejected'),
(415, 108, 201, 'Selected'),
(416, 108, 203, 'Selected'),
(417, 109, 207, 'Applied'),
(418, 109, 208, 'Selected'),
(419, 110, 210, 'Applied'),
(420, 110, 206, 'Selected');

CREATE TABLE internships (
	internship_id INT PRIMARY KEY ,
    company_id INT ,
    FOREIGN KEY (company_id) REFERENCES companies(company_id) ,
    stipend INT 
);
INSERT INTO internships
(internship_id, company_id, stipend)
VALUES
(301, 201, 50000),
(302, 202, 45000),
(303, 203, 40000),
(304, 204, 25000),
(305, 205, 30000),
(306, 206, 20000),
(307, 207, 45000),
(308, 208, 18000),
(309, 209, 15000),
(310, 210, 22000);

CREATE TABLE offers (
	offer_id INT PRIMARY KEY ,
    student_id INT ,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    company_id INT ,
    FOREIGN KEY (company_id) REFERENCES companies(company_id),
    package DECIMAL(5,2)
);
INSERT INTO offers
(offer_id, student_id, company_id, package)
VALUES
(501, 101, 204, 8.5),
(502, 102, 201, 25.0),
(503, 102, 202, 22.0),
(504, 104, 204, 9.0),
(505, 105, 202, 20.0),
(506, 106, 210, 12.0),
(507, 108, 201, 28.0),
(508, 108, 203, 18.0),
(509, 109, 208, 7.5),
(510, 110, 206, 10.0);