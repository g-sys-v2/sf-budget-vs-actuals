USE SCHEMA snowflake_std.raw;
CREATE IF NOT EXISTS schema snowflake_std.staging;

copy into 
select
    "Fiscal Year" as fiscal_year,
    "Revenue or Spending" as revenue_or_spending,
    "Related Govt Unit" as related_govt_unit,
    "Organization Group" as organization_group,
    "Organization Group Code" as organization_group_code,
    "Department" as department,
    "Department Code" as department_code,
    "Program" as program,
    "Program Code" as program_code,
    "Character" as character,
    "Character Code" as character_code,
    "Object" as object,
    "Object Code" as object_code,
    "Sub-object" as sub_object,
    "Sub-object Code" as sub_object_code,
    "Fund" as fund,
    "Fund Code" as fund_code,
    "Fund Type" as fund_type,
    "Fund Type Code" as fund_type_code,
    "Fund Category" as fund_category,
    "Fund Category Code" as fund_category_code,
    "Budget" as budget,
    data_as_of,
    data_loaded_at
from budget
;