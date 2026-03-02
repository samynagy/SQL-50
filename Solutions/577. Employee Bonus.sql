select Employee.name , Bonus.bonus 
from Employee  left Join Bonus 
ON (Employee.empId = Bonus.empId)
where ISNULL(bonus,0) <1000 ;
