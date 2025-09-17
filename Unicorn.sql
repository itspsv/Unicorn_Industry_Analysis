WITH top_industries AS (
  SELECT i.industry
  FROM industries i
  JOIN dates d ON i.company_id = d.company_id
  WHERE EXTRACT(YEAR FROM d.date_joined) IN (2019,2020,2021)
  GROUP BY i.industry
  ORDER BY COUNT(*) DESC
  LIMIT 3
)

SELECT 
  i.industry,
  EXTRACT(YEAR FROM d.date_joined) AS year,
  COUNT(*) AS num_unicorns,
  ROUND(AVG(f.valuation)/1000000000,2) AS average_valuation_billions
FROM industries i
JOIN dates d ON i.company_id = d.company_id
JOIN funding f ON i.company_id = f.company_id
WHERE i.industry IN (SELECT industry FROM top_industries)
  AND EXTRACT(YEAR FROM d.date_joined) IN (2019,2020,2021)
GROUP BY i.industry, year
ORDER BY year DESC, num_unicorns DESC;