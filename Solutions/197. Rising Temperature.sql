/*
first you should read this arricle if you don't know DATEDIFF
[link](https://learn.microsoft.com/en-us/sql/t-sql/functions/datediff-transact-sql?view=sql-server-ver17)

*/


select id from 
(
    select id ,  LAG(temperature) OVER ( ORDER BY recordDate ) as prv_tmp , temperature , 
    recordDate , LAG(recordDate) OVER ( ORDER BY recordDate ) as prv_date 
    from Weather
)
 as Newtable
 where prv_tmp < temperature and  DATEDIFF(day, prv_date, recordDate) = 1
