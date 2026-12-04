import holidays
import pandas

def is_holiday(date_col):
    german_holidays = holidays.Germany()
    is_holiday = (date_col in german_holidays)
    return is_holiday

def model(dbt, session):

    dbt.config(
    materialized="table",
    packages=["snowflake-connector-python[pandas]", "holidays"]
    )

    reviews_df = dbt.ref("stg_reviews").to_pandas()
    reviews_df["PREVIOUS_DATE"] = (reviews_df["REVIEW_DATE"] - pandas.DateOffset(days=1))
    reviews_df["IS_HOLIDAY_PREVIOUS"] = reviews_df["PREVIOUS_DATE"].apply(is_holiday)
    return reviews_df 