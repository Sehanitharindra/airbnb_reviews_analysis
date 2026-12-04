

WITH min_nights AS (
  SELECT  *
  FROM {{ ref('dim_listings_cleansed') }}
)

SELECT *
FROM
  min_nights
WHERE
  minimum_nights < 1
LIMIT 10