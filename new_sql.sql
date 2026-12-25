select * from "HR"

SELECT count(*) employee_id FROM "HR"

SELECT gender, count(*) as count FROM "HR"
group by gender

SELECT age  FROM "HR"
order by age ASC

SELECT employee_id, name, salary_usd as highest_salary FROM "HR"
order by highest_salary DESC
LIMIT 10

SELECT  employee_id, name,  department as software_deo FROM "HR"
WHERE department = 'Software'

SELECT ROUND(AVG(salary_usd),2) as average_sal FROM "HR"


SELECT  city , count(employee_id) FROM "HR"
group by city

SELECT department, ROUND(avg(salary_usd),2) as avg_salary FROM "HR"
group by department

SELECT city, count(employee_id) as max_emp FROM "HR"
group by city 
order by max_emp DESC
LIMIT 1


SELECT employee_id, experience_years FROM "HR"
where experience_years > 21

SELECT count(employee_id)  FROM "HR"
where experience_years > 20

SELECT gender, round(avg(salary_usd),2) FROM "HR"
group by gender

SELECT department, sum(salary_usd) FROM "HR"
group by department

SELECT
    department,
    COUNT(employee_id) AS high_performers
FROM "HR"
WHERE performance = 'high'
GROUP BY department
ORDER BY high_performers DESC;

-- SELECT department,sum(salary_usd),COUNT(employee_id) FROM "HR"
-- GROUP BY department,salary_usd
-- ORDER BY salary_usd DESC
-- LIMIT 3;

with ranked_employees as(
SELECT department,
salary_usd,
employee_id,
DENSE_RANK() OVER(
PARTITION BY department 
ORDER BY salary_usd DESC
) AS ranking
FROM "HR")

select * from ranked_employees
where ranking <= 3;

SELECT count(employee_id) from "HR"
WHERE salary_usd > (SELECT ROUND(AVG(salary_usd),2) FROM "HR")

SELECT employee_id, salary_usd from "HR"
WHERE salary_usd > (SELECT ROUND(AVG(salary_usd),2) FROM "HR")

SELECT ROUND(AVG(salary_usd),2) FROM "HR"

SELECT city,SUM(salary_usd) FROM "HR"
GROUP BY city

with high_sal as(
SELECT city,
salary_usd,
DENSE_RANK() OVER(
PARTITION BY city 
ORDER BY salary_usd DESC
) AS ranking
FROM "HR"
)

select * from high_sal
where ranking <= 1;


SELECT
    experience_years,
    salary_usd,
    RANK() OVER (
        ORDER BY experience_years DESC, salary_usd DESC
    ) AS employee_rank
FROM "HR";

select experience_years, salary_usd from "HR"
ORDER BY experience_years DESC, salary_usd DESC


SELECT department,SUM(salary_usd) AS DEP_SAL,ROUND(SUM(salary_usd)*100/(SELECT SUM(salary_usd) FROM "HR"),2) AS sal_contri FROM "HR"
GROUP BY department 
ORDER BY sal_contri desc
