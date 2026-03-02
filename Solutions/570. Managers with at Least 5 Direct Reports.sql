
SELECT mgr.name 
FROM Employee mgr 
JOIN Employee emp 
ON mgr.id = emp.managerId
GROUP BY mgr.id , mgr.name 
HAVING count(*)>=5
/*
when i tried to 
GROUP BY mgr.id only faced this error :
Column 'Employee.name' is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause
So i used name in group by ( also we can't assume the name is unique the uniqe column is id 
*/

===========================================================
/**
An Alternative Approach: Aggregate Early
While your solution is great, when working with massive databases (millions of rows), doing the JOIN before the GROUP BY can sometimes be memory-intensive because the database has to hold a very wide, joined table in memory before squishing it down.

An alternative optimization is to count the reports first, and then join back to get the name. This shrinks the data before the join happens:

*/
SELECT e.name
FROM Employee e
JOIN (
    SELECT managerId
    FROM Employee
    GROUP BY managerId
    HAVING COUNT(id) >= 5
) AS mgr_counts
ON e.id = mgr_counts.managerId;
