# Airbnb Reviews Analysis – dbt & Snowflake Project

## Project Summary

This project demonstrates an end-to-end analytics engineering workflow using dbt and Snowflake. It shows how raw Airbnb data from Germany can be transformed into analytics-ready, tested, and documented data models following industry best practices.

The main objective of this project was to gain practical experience with dbt and explore its capabilities as extensively as possible.

The project focuses on:

- Data modeling
- Data quality
- Analytics
- Clear documentation

## Tech Stack

- dbt
- Snowflake
- YAML
- Git

## Key Skills Demonstrated

- Analytics engineering best practices
- Dimensional modeling
- Data quality testing and validation
- Development with proper documentation

## Data Architecture

The project follows the following data architecture:

1. Raw sources
2. Staging models
3. Dimension models
4. Fact models
5. Mart models

## Model Layers

### Sources

Raw data ingested into Snowflake:

- Airbnb listings
- Hosts
- Reviews

Sources are defined using dbt's `source()` function, with column-level documentation and tests.

### Staging Models

The staging layer is responsible for:

- Standardizing column names
- Enforcing consistent data types

Example models:

- `stg_hosts`
- `stg_listings`
- `stg_reviews`

### Dimension Models

Cleaned and relevant data models designed to support analytics.

Example models:

- `dim_hosts_cleaned`
- `dim_hosts_listings`
- `dim_listing_w_hosts`
- `dim_longholiday`

### Fact Models

A fact model was created to store review-related data.

Example table:

- `fct_reviews`

### Mart Models

A mart model, `mart_reviews_on_listings`, was created by combining `dim_longholiday` with `dim_listing_w_hosts` to identify whether the day before each review was a public holiday.

**Business Value:**

This model enables analysis of whether public holidays preceding a review are associated with more positive or negative reviews.

## Data Quality and Testing

Data quality is enforced using dbt tests, including:

- `not_null`
- `unique`
- `accepted_values`
- `relationships`

Two custom data quality tests are also included:

- **`consistent_created_at`** – Checks whether the review date is later than the listing creation date.
- **`dim_listings_cleaned_min_nights`** – Checks whether the minimum number of nights a listing requires is not null and is always greater than zero.

All models and tests are validated using:

```bash
dbt build



