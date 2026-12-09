CREATE TABLE loan_applications (
    loan_id VARCHAR(50) PRIMARY KEY,
    borrower_id VARCHAR(50),
    application_date DATE,
    loan_purpose VARCHAR(100),
    loan_amount NUMERIC(12, 2),
    term_months INTEGER,
    interest_rate NUMERIC(6, 2),
    monthly_payment NUMERIC(12, 2),
    dti_ratio NUMERIC(8, 2),
    loan_status VARCHAR(30),
    days_delinquent INTEGER,
    defaulted INTEGER
);

CREATE TABLE borrower_profiles (
    borrower_id VARCHAR(50) PRIMARY KEY,
    age INTEGER,
    state VARCHAR(100),
    education_level VARCHAR(100),
    employment_status VARCHAR(50),
    years_employed NUMERIC(5, 2),
    annual_income NUMERIC(14, 2),
    credit_score INTEGER,
    home_ownership VARCHAR(50),
    dependents INTEGER,
    existing_monthly_debt NUMERIC(12, 2)
);

select * from loan_applications;

set datestyle = 'ISO,DMY';

select * from borrower_profiles;

--1. What is the overall loan default rate?--
select count(*) as total_loans,
sum(defaulted) as total_defaults,
round(sum(defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications;

--2.What percentage of the total loan amount is associated with defaulted loans?--
select sum(loan_amount) as total_loan_amount,
sum(case when defaulted = 1 then loan_amount else 0 end) as defaulted_loan_amount,
round(sum(case when defaulted = 1 then loan_amount else 0 end) * 100.0 / sum(loan_amount), 2) as defaulted_loan_amount_percentage
from loan_applications;

--3.How does the debt-to-income (DTI) ratio relate to loan default rates?--
select
    case
        when dti_ratio < 20 then 'below 20'
        when dti_ratio < 36 then '20-35'
        when dti_ratio < 50 then '36-49'
        else '50 and above'
    end as dti_category,
    count(*) as total_loans,
    sum(defaulted) as total_defaults,
    round(sum(defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications
group by dti_category
order by dti_category

--4.How does annual income relate to loan defaults across different loan amounts?--
select
    case
        when b.annual_income < 30000 then 'below 30k'
        when b.annual_income < 60000 then '30k-59k'
        when b.annual_income < 100000 then '60k-99k'
        else '100k and above'
    end as income_category,
    case
        when a.loan_amount < 10000 then 'below 10k'
        when a.loan_amount < 25000 then '10k-24,999'
        else '25k and above'
    end as loan_amount_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id
group by income_category, loan_amount_category
order by income_category, loan_amount_category;

--5.How does the monthly payment compare with annual income across defaulted and non-defaulted loans?--
select
    case
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 10 then 'below 10%'
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 20 then '10-19.99%'
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 30 then '20-29.99%'
        when b.annual_income > 0 then '30% and above'
        else 'invalid or missing income'
    end as payment_burden_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id
group by payment_burden_category
order by payment_burden_category;

--6.How does the default rate vary across credit score categories?--
select
    case
        when b.credit_score < 580 then 'below 580'
        when b.credit_score < 670 then '580-669'
        when b.credit_score < 740 then '670-739'
        else '740 and above'
    end as credit_score_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id
group by credit_score_category

--7.How do default rates vary across credit score and debt-to-income (DTI) categories when both factors are analyzed together?--
select
    case
        when b.credit_score < 580 then 'below 580'
        when b.credit_score < 670 then '580-669'
        when b.credit_score < 740 then '670-739'
        else '740 and above'
    end as credit_score_category,
    case
        when a.dti_ratio < 20 then 'below 20'
        when a.dti_ratio < 36 then '20-35'
        when a.dti_ratio < 50 then '36-49'
        else '50 and above'
    end as dti_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id
group by credit_score_category, dti_category

8..Do borrowers with higher monthly payment burdens relative to their annual income have different observed default rates?--
select
    case
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 10 then 'below 10%'
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 20 then '10-19.99%'
        when b.annual_income > 0 and a.monthly_payment * 12 / b.annual_income * 100 < 30 then '20-29.99%'
        when b.annual_income > 0 then '30% and above'
        else 'invalid or missing income'
    end as payment_burden_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id
group by payment_burden_category
order by payment_burden_category;



--9.How does loan term relate to default rate?--
select a.term_months, count(*) as total_loans, sum(a.defaulted) as total_defaults, round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
group by a.term_months
order by a.term_months;

--10.How does the interest rate relate to loan default rates?--
select case when interest_rate < 10 then 'below 10%' when interest_rate < 15 then '10-14.99%' when interest_rate < 20 then '15-19.99%' else '20% and above' end as interest_rate_category, count(*) as total_loans, sum(defaulted) as total_defaults, round(sum(defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications
group by interest_rate_category
order by interest_rate_category;

--11.How does loan purpose relate to default risk?--
select loan_purpose, count(*) as total_loans, sum(defaulted) as total_defaults, round(sum(defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications
group by loan_purpose
order by default_percent desc;

--12.How does default risk vary when we analyze loan purpose, repayment term, and interest rate together?--
select loan_purpose, term_months, case when interest_rate < 10 then 'below 10%' when interest_rate < 15 then '10-14.99%' else '15% and above' end as interest_rate_category, count(*) as total_loans, sum(defaulted) as total_defaults, round(sum(defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications
group by loan_purpose, term_months, interest_rate_category
order by default_percent desc, total_loans desc;

--13.Do borrowers with different employment statuses have different observed default rates?--
select b.employment_status, count(*) as total_loans, sum(a.defaulted) as total_defaults, round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b on a.borrower_id = b.borrower_id
group by b.employment_status
order by default_percent desc;

--14.Do borrowers with more years of employment have different observed loan default rates?--
select case when b.years_employed < 2 then 'below 2 years' when b.years_employed < 5 then '2-4 years' when b.years_employed < 10 then '5-9 years' else '10 years and above' end as employment_duration_category, count(*) as total_loans, sum(a.defaulted) as total_defaults, round(sum(a.defaulted) * 100.0 / count(*), 2) as default_percent
from loan_applications a
join borrower_profiles b on a.borrower_id = b.borrower_id
group by employment_duration_category
order by default_percent desc;

--15. How does home ownership relate to loan default risk?

SELECT
    b.home_ownership,
    COUNT(*) AS total_loans,
    SUM(a.defaulted) AS total_defaults,
    ROUND(
        SUM(a.defaulted) * 100.0 / COUNT(*),
        2
    ) AS default_percent
FROM loan_applications a
JOIN borrower_profiles b
    ON a.borrower_id = b.borrower_id
GROUP BY b.home_ownership
ORDER BY default_percent DESC;

-- 16. How does the number of dependents relate to loan default risk?

SELECT
    b.dependents,
    COUNT(*) AS total_loans,
    SUM(a.defaulted) AS total_defaults,
    ROUND(
        SUM(a.defaulted) * 100.0 / COUNT(*),
        2
    ) AS default_percent
FROM loan_applications a
JOIN borrower_profiles b
    ON a.borrower_id = b.borrower_id
GROUP BY b.dependents
ORDER BY b.dependents;

--17.How does the observed default rate vary by state?

SELECT
    b.state,
    COUNT(*) AS total_loans,
    SUM(a.defaulted) AS total_defaults,
    ROUND(
        SUM(a.defaulted) * 100.0 / COUNT(*),
        2
    ) AS default_percent
FROM loan_applications a
JOIN borrower_profiles b
    ON a.borrower_id = b.borrower_id
GROUP BY b.state
ORDER BY default_percent DESC;

--18.How many borrowers have multiple loans?

SELECT
    COUNT(*) AS total_borrowers,
    SUM(
        CASE
            WHEN loan_count > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_borrowers,
    SUM(
        CASE
            WHEN loan_count = 1 THEN 1
            ELSE 0
        END
    ) AS single_loan_borrowers
FROM (
    SELECT
        borrower_id,
        COUNT(*) AS loan_count
    FROM loan_applications
    GROUP BY borrower_id
) AS borrower_loan_counts;


-- 19. compare loan default rates for repeat and single-loan borrowers

with borrower_loan_counts as (
    select
        borrower_id,
        count(*) as loan_count
    from loan_applications
    group by borrower_id
)
select
    case
        when blc.loan_count > 1 then 'repeat borrower'
        else 'single-loan borrower'
    end as borrower_category,
    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,
    round(
        sum(a.defaulted) * 100.0 / count(*),
        2
    ) as default_percent
from loan_applications a
join borrower_loan_counts blc
    on a.borrower_id = blc.borrower_id
group by
    case
        when blc.loan_count > 1 then 'repeat borrower'
        else 'single-loan borrower'
    end
order by default_percent desc

--20.Do repeat borrowers have consistent repayment outcomes, or do some have a mix of defaulted and non-defaulted loans?
with borrower_loan_summary as (
    select
        borrower_id,
        count(*) as total_loans,
        sum(defaulted) as defaulted_loans
    from loan_applications
    group by borrower_id
    having count(*) > 1
)
select
    case
        when defaulted_loans = 0 then 'no defaulted loans'
        when defaulted_loans = total_loans then 'all loans defaulted'
        else 'mixed loan outcomes'
    end as borrower_outcome,
    count(*) as total_borrowers
from borrower_loan_summary
group by
    case
        when defaulted_loans = 0 then 'no defaulted loans'
        when defaulted_loans = total_loans then 'all loans defaulted'
        else 'mixed loan outcomes'
    end
order by total_borrowers desc;

--additional analysis
--21.How does default risk vary across credit score, DTI, and annual income together?
select
    case
        when b.credit_score < 580 then 'below 580'
        when b.credit_score < 670 then '580-669'
        when b.credit_score < 740 then '670-739'
        else '740 and above'
    end as credit_score_category,

    case
        when a.dti_ratio < 20 then 'below 20'
        when a.dti_ratio < 36 then '20-35'
        else '36 and above'
    end as dti_category,

    case
        when b.annual_income < 30000 then 'below 30k'
        when b.annual_income < 60000 then '30k-59999'
        else '60k and above'
    end as income_category,

    count(*) as total_loans,
    sum(a.defaulted) as total_defaults,

    round(
        sum(a.defaulted) * 100.0 / count(*),
        2
    ) as default_rate

from loan_applications a
join borrower_profiles b
    on a.borrower_id = b.borrower_id

group by
    credit_score_category,
    dti_category,
    income_category

order by
    default_rate desc,
    total_loans desc;


--22.Does the observed default rate change over time?
select
    date_trunc('quarter', application_date)::date as application_quarter,
    count(*) as total_loans,
    sum(defaulted) as total_defaults,
    round(
        sum(defaulted) * 100.0 / count(*),
        2
    ) as default_rate
from loan_applications
group by date_trunc('quarter', application_date)
order by application_quarter;



