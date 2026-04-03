-- how much Monthly Recurring Revenue (MRR) 

SELECT 
	COUNT(DISTINCT a.account_id) AS Total_Customers,
	SUM(s.mrr_amount) AS Total_Monthly_Revenue,
	AVG(s.arr_amount) AS AVG_TICKET_SIZE FROM Accounts a
INNER JOIN Subscriptions s
ON a.account_id = s.account_id

