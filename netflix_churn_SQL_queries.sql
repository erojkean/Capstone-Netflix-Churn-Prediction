-- Netflix Churn Capstone - MotherDuck queries
-- Table: "Netflix Churn Table " (note: the table name has a trailing space)

--1. Overall churn rate (your baseline)
--What percentage of all customers churned?
select count(*) as customers, sum (churned) as customers_churned, round (100 * avg(churned), 1) as "%_churned"
from "Netflix Churn Table "
;

--2. Churn by customer group (the heart of your question)
--Do some subscription plans, regions or devices churn more? Run this once per column:
select subscription_type , count (*) as customers, round(100 * avg(churned), 1) as "churned_rate_%"
from "Netflix Churn Table "
group by subscription_type
order by "churned_rate_%"
;

--2. Churn (via region)
select region , count (*) as customers, round(100 * avg(churned), 1) as "churned_rate_%"
from "Netflix Churn Table "
group by region
order by "churned_rate_%"
;

--2. Churn (via device)
select device , count (*) as customers, round(100 * avg(churned), 1) as "churned_rate_%"
from "Netflix Churn Table "
group by device
order by "churned_rate_%"
;

--2. Churn (via payment method)
select payment_method , count (*) as customers, round(100 * avg(churned), 1) as "churned_rate_%"
from "Netflix Churn Table "
group by payment_method
order by "churned_rate_%"
;

--3. Churn by age group by subscription tier and device
--Are younger or older customers more likely to leave?
select  case when age < 25 then '18-24'
             when age < 35 then '25-34'
             when age < 40 then  '35-49'
             ELSE '50+' END as age_group,subscription_type, device,
            count (*) as customers, round(100 * avg(churned), 1) as "churned_rate_%"
from "Netflix Churn Table "
group by 1, 2, 3
order by 1, 2,  "churned_rate_%" desc
;

--4. Engagement: churned vs. stayed customers
--Do customers who leave watch less or log in less often?
SELECT churned,
       ROUND(AVG(watch_hours), 1) AS avg_watch_hours,
       ROUND(AVG(last_login_days), 1) AS avg_days_since_login,
       ROUND(AVG(watch_hours_per_profile), 2) AS avg_watch_hours_per_profile,
       ROUND(AVG(number_of_profiles), 1) AS avg_profiles
FROM "Netflix Churn Table "
GROUP BY churned;

--5. Churn by inactivity
--Does churn rise the longer someone goes without logging in?
SELECT CASE WHEN last_login_days <= 7 THEN '0-7 days'
            WHEN last_login_days <= 30 THEN '8-30 days'
            ELSE '30+ days' END AS inactivity,
       COUNT(*) AS customers,
       ROUND(100.0 * AVG(churned), 1) AS churn_rate_pct
FROM "Netflix Churn Table "
GROUP BY inactivity
ORDER BY churn_rate_pct DESC
;
