# Write your MySQL query statement below
SELECT s.user_id,
ROUND(COALESCE(AVG(CASE WHEN action = "confirmed" THEN 1 ELSE 0 END), 0), 2) AS confirmation_rate
FROM Signups AS s
LEFT JOIN Confirmations AS c
ON s.user_id = c.user_id
GROUP BY user_id
