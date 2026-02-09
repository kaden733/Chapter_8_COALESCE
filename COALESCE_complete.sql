-- 1.Display Country name, 4-digit year, count of Nobel prize winners (where the count is ≥ 1), and country size:
-- Large: Population > 100 million
-- Medium: Population between 50 and 100 million (inclusive)
-- Small: Population < 50 million
-- Sort results so that the country and year with the largest number of Nobel prize winners appear at the top.
-- Export the results as a CSV file.
-- Use Excel to create a chart effectively communicating the findings.

SELECT c.country AS country,
	LEFT(cs.year,4) AS calender_year,
	nobel_prize_winners,
	CASE
	WHEN cs.pop_in_millions::NUMERIC > 100 THEN 'Large'
	WHEN cs.pop_in_millions::NUMERIC BETWEEN 50 AND 100 THEN 'Medium'
	WHEN cs.pop_in_millions::NUMERIC < 50 THEN 'Small'
	END AS pop_cat
FROM countries AS c 
JOIN country_stats AS cs
ON c.id = cs.country_id
WHERE nobel_prize_winners >= 1
ORDER BY cs.nobel_prize_winners DESC;

-- 2. Create the output below that shows a row for each country and each year. Use COALESCE() to display unknown when the gdp is NULL.

SELECT c.country, 
	LEFT(cs.year, 4) AS calender_year,
	COALESCE(cs.gdp::NUMERIC::MONEY::TEXT, 'uknown') AS gdp_amount
FROM countries AS c
JOIN country_stats AS cs
ON c.id = cs.country_id;




