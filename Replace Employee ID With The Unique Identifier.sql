select empU.unique_id,emp.name
from Employees emp
Left join
EmployeeUNI empU
on emp.id=empU.id
