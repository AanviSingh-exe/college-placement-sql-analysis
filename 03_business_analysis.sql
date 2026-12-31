SELECT company_name , avg(stipend) as average_stipend
FROM companies as c
INNER JOIN internships as i
ON c.comapany_id = i.company_id
GROUP BY company_name ;

SELECT student_id , student_name , department , cgpa 
FROM students  ;

SELECT company_name , COUNT(company_id) as total_applicants
FROM companies as c
INNER JOIN applications as a
ON c.company_id = a.company_id 
GROUP BY company_name ;