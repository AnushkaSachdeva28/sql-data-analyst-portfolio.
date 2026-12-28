# HR Attrition Analysis using SQL
Analysis of the IBM HR Analytics Employee Attrition dataset in MySQL.
## Business questions
- What is the overall attrition rate?
- Which departments and job roles lose the most employees?
- Does overtime affect attrition?
- Do people who left earn less?
- How does attrition change with age?
- Which JobRole and Department combinations have the highest attrition?
## Key findings
- Overall attrition rate: 16.12%
- Highest-attrition department: Sales (20.63%)
- Highest-attrition job role: Sales Representative (39.76%)
- Overtime: 30.53% attrition with overtime vs 10.44% without
- Average monthly income: 4787.09 (left) vs 6832.74 (stayed)
- Highest-attrition age group: Under 25 (39.18%, 38 of 97 employees)
- The youngest employees (under 25) have the highest attrition: 38 of 97 left (39.18%).
## SQL skills used
CASE WHEN, GROUP BY, HAVING, aggregate functions, age bucketing
## How to run
Run queries.sql in MySQL Workbench on the hr_attrition table.
## Insights
- About 1 in 6 employees (237 of 1,470) left the company.
- Sales Representatives have the highest attrition (39.76%), more than double the overall rate.
- Employees who work overtime leave about 3 times as often (30.53% vs 10.44%).
- Employees who left earned about 30% less on average (4,787 vs 6,833 per month).
- The youngest employees (under 25) have the highest attrition (39.18%).
- Managers and Research Directors have the lowest attrition (below 6%).

## Note
These results show patterns, not causes. For example, overtime is linked to higher attrition, but this analysis cannot prove that overtime is the reason people leave.
# HR Attrition Analysis using SQL
Analysis of the IBM HR Analytics Employee Attrition dataset in MySQL.

## Business questions
- What is the overall attrition rate?
- Which departments and job roles lose the most employees?
- Does overtime affect attrition?
- Do people who left earn less?
- How does attrition change with age?
- Which JobRole and Department combinations have the highest attrition?

## Key findings
- Overall attrition rate: 16.12%
- Highest-attrition department: Sales (20.63%)
- Highest-attrition job role: Sales Representative (39.76%)
- Overtime: 30.53% attrition with overtime vs 10.44% without
- Average monthly income: 4787.09 (left) vs 6832.74 (stayed)
- Highest-attrition age group: Under 25 (39.18%, 38 of 97 employees)

## Insights
- About 1 in 6 employees (237 of 1,470) left the company.
- Sales Representatives have the highest attrition (39.76%), more than double the overall rate.
- Employees who work overtime leave about 3 times as often (30.53% vs 10.44%).
- Employees who left earned about 30% less on average (4,787 vs 6,833 per month).
- The youngest employees (under 25) have the highest attrition: 38 of 97 left (39.18%).
- Managers and Research Directors have the lowest attrition (below 6%).

## SQL skills used
CASE WHEN, GROUP BY, HAVING, aggregate functions, age bucketing

## How to run
Run queries.sql in MySQL Workbench on the hr_attrition table.

## Note
These results show patterns, not causes. For example, overtime is linked to higher attrition, but this analysis cannot prove that overtime is the reason people leave.
