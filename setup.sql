CREATE DATABASE snowflake_std;
USE DATABASE snowflake_std;
CREATE SCHEMA raw;
USE SCHEMA raw;

CREATE OR REPLACE FILE FORMAT fmt_input
    TYPE = 'CSV'
    PARSE_HEADER = TRUE
    FIELD_OPTIONALLY_ENCLOSED_BY = '"';
--show file formats;

create or replace stage stg_input;

PUT file:////Users/g/repo/work/coding_assessments/city_of_sf/sf-budget-vs-actuals/data/Budget_20261215.csv @stg_input;

--list @stg_input;

CREATE OR REPLACE TABLE budget
    USING TEMPLATE (
        SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
        FROM TABLE(
            INFER_SCHEMA(
                LOCATION => '@stg_input/Budget_20261215.csv',
                FILE_FORMAT => 'fmt_input'
            )
        )
    )
;

COPY INTO budget
FROM @stg_input/Budget_20261215.csv
FILE_FORMAT = (FORMAT_NAME = 'fmt_input')
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

PUT file:////Users/g/repo/work/coding_assessments/city_of_sf/sf-budget-vs-actuals/data/Spending_and_Revenue_20261215.csv @stg_input;

CREATE OR REPLACE TABLE spending_and_revenue
    USING TEMPLATE (
        SELECT ARRAY_AGG(OBJECT_CONSTRUCT(*))
        FROM TABLE(
            INFER_SCHEMA(
                LOCATION => '@stg_input/Spending_and_Revenue_20261215.csv',
                FILE_FORMAT => 'fmt_input'
            )
        )
    )
;

COPY INTO spending_and_revenue
FROM @stg_input/Spending_and_Revenue_20261215.csv.gz
FILE_FORMAT = (FORMAT_NAME = 'fmt_input')
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

--select * from budget limit 50;
--select * from spending_and_revenue limit 50;