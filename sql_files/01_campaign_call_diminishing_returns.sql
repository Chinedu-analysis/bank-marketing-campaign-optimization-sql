WITH campaign_sign_ups AS
(SELECT 
	campaign,
	COUNT(sign_ups) AS no_of_sign_ups
FROM bank_marketing_data
WHERE sign_ups = 'yes'
GROUP BY campaign)
SELECT 
	csu.campaign,
	no_of_sign_ups,
	COUNT(bmd.sign_ups) AS total_clients,
	ROUND(CAST(no_of_sign_ups AS Numeric(10,4))/ COUNT(bmd.*), 3) * 100 AS signup_rate_pct
FROM campaign_sign_ups csu
JOIN bank_marketing_data bmd ON csu.campaign = bmd.campaign
GROUP BY 1, 2
ORDER BY 1, 2