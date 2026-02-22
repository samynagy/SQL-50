/* Logic: 
   1. For Each machine =>  Each Process has Start and End  , and represent interval like ( End - Start ) for each process 
      now we can write the equation like this 
      Summing these gives: (End1 - Start1) + (End2 - Start2)... which is the Total Time.
   2. AVG() divides this Total Time by the total number of rows (N).
   3. Since each process has 2 rows (1 start + 1 end), the denominator of AVG is 2 * Number of Processes.
   4. Multiplying by 2 cancels this out, resulting in: (Total Time) / (Number of Processes).
*/

SELECT 
    machine_id,
    ROUND(
        AVG(
            CASE 
                WHEN activity_type = 'start' THEN -timestamp 
                ELSE timestamp 
            END
        ) * 2
    , 3) AS processing_time 
FROM Activity
GROUP BY machine_id;
