CREATE database CollageDB  ; 
use CollageDB  ; 

CREATE TABLE  Students (

id int NOT NULL auto_increment PRIMARY KEY , 
first_name VARCHAR(25) NOT NULL , 
second_name VARCHAR(25) NOT NULL  , 
gender ENUM('MALE' , 'FEMALE' , 'OTHER') NOT NULL , 
dob DATE , 
email VARCHAR(100) UNIQUE , 
phone VARCHAR(15),
city VARCHAR(50)
);

INSERT INTO Students
(first_name,second_name,gender,dob,email,phone,city)
VALUES
('Rohit','Rai','Male','2005-05-18','rohit@gmail.com','9876543210','Pune'),

('Ankit','Sharma','Male','2004-11-02','ankit@gmail.com','9876543211','Delhi'),

('Priya','Singh','Female','2005-01-10','priya@gmail.com','9876543212','Mumbai'),

('Aman','Verma','Male','2004-09-25','aman@gmail.com','9876543213','Lucknow'),

('Sneha','Patel','Female','2005-07-12','sneha@gmail.com','9876543214','Ahmedabad');

CREATE TABLE marks (
marks_id  int NOT NULL auto_increment primary Key  , 
student_id int not null unique , 
marks_10th DECIMAL(5,2), -- the first  parameter tells total no if  elelemtns in decimal and the second place after decimap point 
marks_12th decimal(5,2), 
marks_11th decimal(5,2), 

FOREIGN KEY (student_id)   -- this whole thing ie 3 lines is on command and must be treated as such 
references Students(id)
on delete cascade 
) ; 

CREATE TABLE Applications (

    application_id INT AUTO_INCREMENT PRIMARY KEY,

    student_id INT NOT NULL,

    marks_id INT NOT NULL,

    course_name VARCHAR(100),

    college_name VARCHAR(150),

    application_date DATE,
    application_status ENUM(
        'Pending',
        'Approved',
        'Rejected'
    ) DEFAULT 'Pending',
    
    FOREIGN KEY (student_id) REFERENCES Students(id) ON delete CASCADE , 
    FOREIGN KEY (marks_id  ) REFERENCES marks(marks_id )  ON DELETE CASCADE   
    )  ; 
 
 
 
 
    
INSERT INTO Marks
(student_id,marks_10th,marks_11th,marks_12th)
VALUES

(1,92.40,88.30,94.10),

(2,89.50,90.00,91.20),

(3,95.20,96.40,97.10),

(4,78.60,82.10,84.70),

(5,91.00,92.80,93.90);
   
   
   
   
   
   
   
INSERT INTO Applications
(student_id,
marks_id,
course_name,
college_name,
application_date,
application_status)

VALUES

(1,1,
'B.Tech Computer Science',
'ABC Engineering College',
'2026-06-20',
'Pending'),

(2,2,
'B.Tech Information Technology',
'XYZ Institute of Technology',
'2026-06-18',
'Approved'),

(3,3,
'B.Tech Artificial Intelligence',
'National Engineering College',
'2026-06-22',
'Pending'),

(4,4,
'BCA',
'City College',
'2026-06-21',
'Rejected'),

(5,5,
'B.Tech Electronics',
'Tech University',
'2026-06-23',
'Approved');


select * from students;
select * from marks; 
select * from  applications;

 select * from students where  city not in ('mumbai' , 'pune' , 'lucknow')  ;  
 select * from  marks where marks_10th between  90 and 100  and marks_11th between 90 and 100 ; 
 select * from  students ; 
 select * from students where city like '_u%' ;  
 --   mean  pne place and % meas anything of any length ;
  
  
  SELECT * FROM marks ORDER BY marks_10th ; 
  
  SELECT * FROM marks ORDER BY marks_10th DESC ; 
  
  SELECT * from students order by  first_name ;
  
  
  
  --	Distinct  ----- GIVES DISTINCT VALUES OF A PARTICULAR TABLE IN  SINGLE COLUMN FORMAT 
  
  select * from applications ; 
  select distinct application_status  from applications ; 
   
  
  --	 GROUP BY 
  
  SELECT  city  , gender , first_name   from  students  group by city , gender ,  first_name   ; 
  
  --	 WRITE A QUERY TO   GIVE THE AVERAGE MARKS OF EVERY CLASS FOR ALL THE STUDENTS 
  
  SELECT  gender ,   count(*)  from students group by gender ; 
  
  select application_status  , avg(student_id) from  applications  group by  application_status ; 
 
 
 --  THIS WAY YOU CAN GET SOME ARITHMATIC CMMPUTATION RESULT IN TABLE 
 
  select   avg(marks_10th ) from marks   ;  
  
  -- 	 GROUP BY HAVING 
   -- WRITE  A QUERY TO  GET THE GENDER COUNT OF MALE AND FEMALE LIVING IN CITY LIKE '_u%'  , we cannot 
   --	 because when bw group  by we have one wor for one group we only have  only one row theerefore we dont have city fro a whole group 
   --	 only aggregate fxn like avg max min etc allowed for  group by having lause  
  
  select  gender, count(*) FROM students  where city like '_u%' group by gender  having count(*) > 0;   
  
  
  

