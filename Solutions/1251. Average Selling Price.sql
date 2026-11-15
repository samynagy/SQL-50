/* Write your T-SQL query statement below */

SELECT 
    P.product_id  ,
    CASE 
    WHEN SUM(units)>0
    THEN 
    CAST(coalesce(SUM (price*units*1.00) / SUM(units),0) AS DECIMAL(10 ,2))
    ELSE 0
    END AS average_price
from Prices P left join UnitsSold U 
    on (P.product_id = U.product_id AND P.start_date <= U.purchase_date AND U.purchase_date <= P.end_date)
Group By P.product_id;  

=============================================
   
select n.product_id , 
   coalesce( CAST(
        SUM(coalesce(n.total,0)) *1.0
        /SUM(n.units) as decimal(10,2)) 
        ,0 )as average_price
    from(
        select p.product_id , u.units , p.price * coalesce(u.units ,0) as total 
        from Prices as p left join UnitsSold  as u 
        on 
        (
            p.product_id = u.product_id 
            AND 
            p.start_date <= u.purchase_date 
            AND u.purchase_date <= p.end_date
        )
    ) as n
 GROUP BY n.product_id


-- select product_id , count(*)
-- from Prices
-- group by product_id
