WITH listings_hosts AS (
    SELECT *
    FROM {{ ref('dim_listing_w_hosts') }}
),
review_holidays AS (
    SELECT *
    FROM {{ ref('dim_longholiday') }}
)

SELECT listings_hosts.*,
         review_holidays.is_holiday_previous,
         review_holidays.review_date,
         review_holidays.review_text,
         review_holidays.review_sentiment
FROM review_holidays 
LEFT JOIN  listings_hosts
    ON review_holidays.listing_id = listings_hosts.listing_id