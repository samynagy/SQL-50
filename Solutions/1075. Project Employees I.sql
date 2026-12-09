/* Write your T-SQL query statement below */

SELECT project_id  , ROUND(AVG(experience_years*1.0) , 2) as average_years 
FROM(
    SELECT P.project_id , E.experience_years 
    FROM 
        Project P LEFT JOIN Employee E
    ON  P.employee_id = E.employee_id
) AS NewTable
GROUP BY project_id
