WITH L AS (
    SELECT * FROM {{ ref( 'dim_listings_cleansed' )}}
),

H AS (
    SELECT * FROM {{ ref( 'dim_hosts_cleansed' )}}
)

SELECT
    L.listing_id,
    L.listing_name,
    L.room_type,
    L.minimum_nights,
    L.host_id,
    L.price,
    H.host_name,
    H.is_superhost AS host_is_superhost,
    L.created_at,
    GREATEST(H.updated_at, L.updated_at) AS updated_at
    
FROM L
LEFT JOIN H
    ON L.host_id = H.host_id
    