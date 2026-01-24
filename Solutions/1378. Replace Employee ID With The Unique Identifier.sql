select emp_un.unique_id , emp.name 
from Employees emp left outer join EmployeeUNI emp_un
on emp.id=emp_un.id
