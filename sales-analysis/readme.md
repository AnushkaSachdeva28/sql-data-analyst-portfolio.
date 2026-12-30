# Superstore Sales Analysis using SQL
## Analysis of the Kaggle Superstore Sales dataset in MySQL.
# Business Questions
- What are the total sales, average sales per order, and total number of orders?
- Which product category generates the highest sales?
- What are the top 10 products based on total sales?
- Which region generates the highest sales?
- Which customer segment contributes the most to total sales?
- Who are the top 10 customers based on total sales?
- Which year and month recorded the highest sales?
- Which sub-category generates the highest sales within each product category?
- What is the average shipping duration for each shipping mode?
- Which 10 states contribute the most to overall sales?
#Key Findings
- Total sales: 2261536.782699953 , Average sale per order: 459.47516917918585 ,	Total orders: 4922.
- Highest sales Category: Technology (827455.8729999965).
- Top 10 products based on sales: TEC-CO-10004722	(61599.824)
                                 - OFF-BI-10003527	(27453.384)
                                 - TEC-MA-10002412	(22638.48)
                                 - FUR-CH-10002024	(21870.576)
                                 - OFF-BI-10001359	(19823.479000000003)
                                 - OFF-BI-10000545	(19024.5)
                                 - TEC-CO-10001449	(18839.686)
                                 - TEC-MA-10001127	(18374.895)
                                 - OFF-BI-10004995	(17965.068)
                                 - OFF-SU-10000151	(17030.311999999998)
- Highest sales Region: West	(710219.6845000003).
- Highest sales Segment: Consumer	(1148060.5309999897).
- Top 10 Customers based on sales: TC-20980	Tamara Chand	(19052.217999999997)
                                   - TA-21385	Tom Ashbrook	(14595.62)
                                   - SM-20320	Sean Miller	(25043.05)
                                   - SE-20110	Sanjit Engle	(12209.438000000002)
                                   - SC-20095	Sanjit Chand	(14142.333999999999)
                                   - RB-19360	Raymond Buch	(15117.339)
                                   - KL-16645	Ken Lonsdale	(14175.229)
                                   - HL-15040	Hunter Lopez	(12873.297999999999)
                                   - CC-12370	Christopher Conant	(12129.072)
                                   - AB-10105	Adrian Barton	(14473.570999999998)
- Highest sales in which year and month: 2018	, 11	117938.15500000001)
                                             - 2017	, 12	(95739.12100000001)
                                             - 2018	, 9	(86152.88800000004)
                                             - 2018	, 12	(83030.3888)
                                             - 2015	, 9	(81623.52679999998)
                                             - 2017	, 11	(79066.4958)
                                             - 2015	, 11	(77907.66070000001)
                                             - 2018	, 10	(77448.13119999997)
                                             - 2016	, 11	(75249.39950000004)
                                             - 2016	, 12	(74543.60120000008)
                                             - 2017	, 9	(69193.39089999998)
                                             - 2015	, 12	(68167.0585)
                                             - 2016	, 9	(63133.606000000036)
                                             - 2018	, 8	(62837.84799999998)
                                             - 2017	, 10	(59583.03300000001)
                                             - 2018	, 3	(58863.412799999984)
                                             - 2017	, 5	(56656.907999999990)
                                             - 2015	, 3	(55205.79700000003)
                                             - 2017	, 3	(51165.05900000002)
                                             - 2018	, 6	(48190.7277)
                                             - 2018	, 7	(44825.10400000001)
                                             - 2018	, 5	(43825.98219999999)
                                             - 2018	, 1	(43476.47399999999)
                                             - 2017	, 6	(39724.48599999998)
                                             - 2017	, 4	(38679.76699999998)
                                              2017	, 7	(38320.78299999997)
                                             - 2016	, 8	(36818.34219999999)
                                             - 2018	, 4	(35541.91010000001)
                                             - 2015	, 6	(34322.93560000002)
                                             - 2016	, 4	(34154.468499999995)
                                             - 2015	, 7	(33781.543)
                                             - 2016	, 3	(32339.31839999999)
                                             - 2015	, 10	(31453.39299999999)
                                             - 2016	, 10	(31011.737500000014)
                                             - 2017	, 8	(30542.2003)
                                             - 2016	, 5	(29959.530499999997)
                                             - 2016	, 7	(28608.25899999999)
                                             - 2015	, 4	(27906.854999999992)
                                             - 2015	, 8	927117.536499999995)
                                             - 2015	, 5	(23644.303)
                                             - 2016	, 6	23599.374)
                                             - 2017	, 2	22978.815000000002)
                                             - 2018	, 2	19920.997399999997)
                                             - 2017	, 1	18542.490999999995)
                                             - 2016	, 1	18066.957599999994)
                                             - 2015	, 1	14205.706999999997)
                                             - 2016	, 2	11951.411)
                                             - 2015	, 2	4519.892)
- Highest sales within each sub-category: Furniture	Chairs	(322822.7310000008)
                                        -  Office Supplies	Storage	(219343.3920000001)
                                        -  Technology	Phones	(327782.44800000027)
- Average Shipping duration for each shipping mode: Same Day	(0.04)
                                                  - First Class	(2.18)
                                                  - Second Class	(3.25)
                                                  - Standard Class	(5.01)
- Top 10 States based on sales: California	(446306.4635000011)
                                         - New York	(306361.147)
                                         - Texas	(168572.53220000005)
                                         - Washington	(135206.84999999995)
                                         - Pennsylvania	(116276.65000000002)
                                         - Florida	(88436.53199999999)
                                         - Illinois	(79236.51699999989)
                                         - Michigan	(76136.07400000002)
                                         - Ohio	(75130.34999999993)
                                         - Virginia	(70636.71999999999)
 ## SQL skills used
CASE WHEN, GROUP BY, HAVING, aggregate functions, age bucketing

## How to run
Run queries.sql in MySQL Workbench on the hr_attrition table.

## Note
These results show patterns, not causes. For example, overtime is linked to higher attrition, but this analysis cannot prove that overtime is the reason people leave.
                                         
                                          
                                          
                                          
                                          
                                          
                                          
