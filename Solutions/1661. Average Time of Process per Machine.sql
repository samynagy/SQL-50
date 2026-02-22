/* Write your T-SQL query statement below */


select machine_id,Round(Avg(total) ,3) as processing_time 
from
        (select 
            machine_id , activity_type,
            Round(isnull(timestamp - LAG(timestamp) OVER (ORDER BY machine_id ,process_id , activity_type Desc ) 
             , -1),3) as total
        from   Activity  ) as NewTable
where total >= 0 and activity_type = 'end'   
group by machine_id
