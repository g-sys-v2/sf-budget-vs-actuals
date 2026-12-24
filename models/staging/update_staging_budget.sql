CREATE IF NOT EXISTS schema snowflake_std.staging;

INSERT INTO snowflake_std.staging.budget
SELECT
    "Fiscal Year" AS fiscal_year,
    "Revenue or Spending" AS revenue_or_spending,
    "Related Govt Unit" AS related_govt_unit,
    "Organization Group" AS organization_group,
    "Organization Group Code" AS organization_group_code,
    "Department" AS department,
    "Department Code" AS department_code,
    "Program" AS program,
    "Program Code" AS program_code,
    "Character" AS character,
    "Character Code" AS character_code,
    "Object" AS object,
    "Object Code" AS object_code,
    "Sub-object" AS sub_object,
    "Sub-object Code" AS sub_object_code,
    "Fund" AS fund,
    "Fund Code" AS fund_code,
    "Fund Type" AS fund_type,
    "Fund Type Code" AS fund_type_code,
    "Fund Category" AS fund_category,
    "Fund Category Code" AS fund_category_code,
    REPLACE("Budget", ',', '')::NUMBER(13, 2) AS budget,
    TO_TIMESTAMP_NTZ("data_as_of", 'YYYY/MM/DD HH12:MI:SS AM') AS data_as_of,
    TO_TIMESTAMP_NTZ("data_loaded_at", 'YYYY/MM/DD HH12:MI:SS AM') AS data_loaded_at
FROM snowflake_std.raw.budget
;

select * from snowflake_std.staging.budget limit 50;