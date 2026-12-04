
SELECT *
FROM {{ ref('fct_reviews') }} AS fr
INNER JOIN {{ ref('dim_listings_cleansed') }} AS lc
    ON fr.listing_id = lc.listing_id
WHERE fr.review_date < lc.created_at