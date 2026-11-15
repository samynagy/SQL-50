SELECT teacher_id  , COUNT(DISTINCT subject_id ) AS cnt 
from Teacher 
Group by teacher_id 
