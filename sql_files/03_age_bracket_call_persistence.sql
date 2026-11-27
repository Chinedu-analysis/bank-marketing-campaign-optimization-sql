SELECT 
	CASE
	WHEN age BETWEEN 18 AND 24 THEN '18-24'
	WHEN age BETWEEN 25 AND 34 THEN '25-34'
	WHEN age BETWEEN 35 AND 44 THEN '35-44'
	WHEN age BETWEEN 45 AND 54 THEN '45-54'
	WHEN age BETWEEN 55 AND 64 THEN '55-64'
	ELSE '65+'
	END AS age_bracket,
	CASE
	WHEN campaign = 1 THEN '1 call'
	WHEN campaign = 2 THEN '2 calls'
	WHEN campaign = 3 THEN '3 calls'
	WHEN campaign BETWEEN 4 AND 5 THEN '4-5 calls'
	WHEN campaign >= 6 THEN '6+ calls'
	END AS call_bracket,
	COUNT(*) FILTER (WHERE sign_ups = 'yes') AS no_of_sign_ups,
	COUNT(*) AS total_clients,
	ROUND((COUNT(*) FILTER (WHERE sign_ups = 'yes') * 1.0)/ COUNT(*), 3) * 100 AS signup_rate_pct
FROM bank_marketing_data
GROUP BY  1, 2
ORDER BY 1, 2