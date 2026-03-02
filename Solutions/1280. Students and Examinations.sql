/* Write your T-SQL query statement below */


/* N+1 Problem  */ 

select Students.student_id , student_name , Subjects.subject_name ,
         isnull((
            select count(*) from Examinations
            where Students.student_id = student_id and  Subjects.subject_name = subject_name
             group by student_id , subject_name   ) ,0)
             as attended_exams 
from (Students cross join Subjects ) 
order by Students.student_id , Subjects.subject_name

=======================================

/* this is the optimal solution */

/* Write your T-SQL query statement below */

SELECT
     S.student_id, 
     student_name , 
     Sub.subject_name ,
     count(E.student_id) as attended_exams 

FROM 
    Students S
cross join 
    Subjects Sub
Left join 
    Examinations E
    ON 
    S.student_id = E.student_id
    AND 
    Sub.subject_name = E.subject_name

GROUP BY 
        S.student_id , 
        S.student_name ,
        Sub.subject_name    
ORDER BY 
        S.student_id , 
        Sub.subject_name

