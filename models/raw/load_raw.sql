CREATE DATABASE IF NOT EXISTS snowflake_std;
USE DATABASE snowflake_std;
CREATE SCHEMA IF NOT EXISTS raw;
USE SCHEMA raw;

CREATE FILE FORMAT IF NOT EXISTS fmt_input
    TYPE = 'CSV'
    PARSE_HEADER = TRUE
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
;

CREATE STAGE IF NOT EXISTS stg_input;

--list @stg_input;

--show file formats;

-- BUDGET

PUT file:////Users/g/repo/work/coding_assessments/city_of_sf/sf-budget-vs-actuals/data/Budget_20261215.csv @stg_input;

--CREATE IF NOT EXISTS TABLE budget
CREATE OR REPLACE TABLE budget
USING TEMPLATE (
  SELECT ARRAY_AGG(OBJECT_CONSTRUCT(
    'COLUMN_NAME', COLUMN_NAME,
    'TYPE', 'VARCHAR',
    'NULLABLE', TRUE
  ))
  FROM TABLE(
    INFER_SCHEMA(
        LOCATION => '@stg_input/Budget_20261215.csv',
        FILE_FORMAT => 'fmt_input'
    )
  )
);

COPY INTO budget
FROM @stg_input/Budget_20261215.csv
FILE_FORMAT = (FORMAT_NAME = 'fmt_input')
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

select * from snowflake_std.raw.budget limit 100;

-- SPENDING AND REVENUE

PUT file:////Users/g/repo/work/coding_assessments/city_of_sf/sf-budget-vs-actuals/data/Spending_and_Revenue_20261215.csv @stg_input;

--CREATE IF NOT EXISTS TABLE budget
CREATE OR REPLACE TABLE spending_and_revenue
USING TEMPLATE (
  SELECT ARRAY_AGG(OBJECT_CONSTRUCT(
    'COLUMN_NAME', COLUMN_NAME,
    'TYPE', 'VARCHAR',
    'NULLABLE', TRUE
  ))
  FROM TABLE(
    INFER_SCHEMA(
        LOCATION => '@stg_input/Spending_and_Revenue_20261215.csv',
        FILE_FORMAT => 'fmt_input'
    )
  )
);

COPY INTO spending_and_revenue
FROM @stg_input/Spending_and_Revenue_20261215.csv
FILE_FORMAT = (FORMAT_NAME = 'fmt_input')
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE;

select * from spending_and_revenue limit 50;
select distinct "Related Govt Units" from spending_and_revenue;
