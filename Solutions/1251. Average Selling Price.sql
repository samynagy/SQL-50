/* Write your T-SQL query statement below */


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
