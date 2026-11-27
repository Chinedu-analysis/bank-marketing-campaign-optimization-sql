SELECT
	job,
	CASE
	WHEN age BETWEEN 18 AND 24 THEN '18-24'
	WHEN age BETWEEN 25 AND 34 THEN '25-34'
	WHEN age BETWEEN 35 AND 44 THEN '35-44'
	WHEN age BETWEEN 45 AND 54 THEN '45-54'
	WHEN age BETWEEN 55 AND 64 THEN '55-64'
	ELSE '65+'
	END AS age_bracket,
	COUNT(*) FILTER (WHERE sign_ups = 'yes') AS no_of_sign_ups,
	COUNT(*) AS total_clients,
	ROUND((COUNT(*) FILTER (WHERE sign_ups = 'yes') * 1.0)/ COUNT(*), 3) * 100 AS signup_rate_pct
FROM bank_marketing_data
GROUP BY 1, 2
HAVING COUNT(*) > 0
ORDER BY signup_rate_pct DESC, total_clients DESC;






















	