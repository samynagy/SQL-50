SELECT S.user_id , Round(AVG(IIF(C.action = 'confirmed' ,1.00,0.00)) ,2) as confirmation_rate 
FROM Signups S 
LEFT JOIN Confirmations C 
ON S.user_id = C.user_id 
GROUP BY S.user_id
