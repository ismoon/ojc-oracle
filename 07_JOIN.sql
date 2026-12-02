-- JOIN
-- 각 사원들의 사번, 직원명, 부서 코드, 부서명을 조회
SELECT emp_id, 
       emp_name, 
       dept_code, 
       dept_title
FROM employee, department
WHERE dept_code = dept_id;

SELECT emp_id, 
       emp_name, 
       dept_code, 
       dept_title
FROM employee
INNER JOIN department ON dept_code = dept_id;

-- 연결할 두 컬럼명이 같은 경우
-- employee 테이블과 job 테이블을 조인하여 사번, 직원명, 직급 코드, 직급명을 조회
-- 방법 1) 테이블명을 이용하는 방법
SELECT employee.emp_id, 
       employee.emp_name, 
       employee.job_code, 
       job.job_name
FROM employee, job
WHERE employee.job_code = job.job_code;

SELECT employee.emp_id, 
       employee.emp_name, 
       employee.job_code, 
       job.job_name
FROM employee
INNER JOIN job ON employee.job_code = job.job_code;

-- 방법 2) 테이블 별칭을 이용하는 방법
SELECT e.emp_id, 
       e.emp_name, 
       e.job_code, 
       j.job_name
FROM employee e, job j
WHERE e.job_code = j.job_code;

SELECT e.emp_id, 
       e.emp_name, 
       e.job_code, 
       j.job_name
FROM employee e
INNER JOIN job j ON e.job_code = j.job_code;

-- 방법 3) USING 구문을 이용하는 방법
SELECT emp_id, 
       emp_name, 
       job_code, 
       job_name
FROM employee
INNER JOIN job USING (job_code);

-- 방법 4) NATURAL JOIN을 이용하는 방법 (참고)
SELECT emp_id, 
       emp_name, 
       job_code, 
       job_name
FROM employee
NATURAL JOIN job;

-- employee 테이블과 department 테이블을 조인해서 보너스를 받는 사원들의 사번, 직원명, 보너스, 부서명을 조회
SELECT e.emp_id, 
       e.emp_name,
       e.bonus,
       d.dept_title
FROM employee e, department d
WHERE e.dept_code = d.dept_id AND e.bonus IS NOT NULL;

SELECT e.emp_id, 
       e.emp_name, 
       e.bonus, 
       d.dept_title
FROM employee e
JOIN department d ON(e.dept_code = d.dept_id)
WHERE e.bonus IS NOT NULL;

-- CROSS JOIN
SELECT emp_name, 
       dept_title
FROM employee, department;

SELECT emp_name, 
       dept_title
FROM employee
CROSS JOIN department;

-- NON EQUAL JOIN
-- employee 테이블과 sal_grade 테이블을 비동가 조인하여 직원명, 급여, 급여 등급 조회
SELECT e.emp_name, 
       e.salary,
       s.sal_level
FROM employee e, sal_grade s
WHERE e.salary BETWEEN s.min_sal AND s.max_sal;

SELECT e.emp_name, 
       e.salary,
       s.sal_level
FROM employee e
INNER JOIN sal_grade s ON (e.salary BETWEEN s.min_sal AND s.max_sal);

-- OUTER JOIN
-- employee 테이블과 department 테이블을 조인해서 사원들의 사원명, 부서명, 급여, 연봉 조회
SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e, department d
WHERE e.dept_code = d.dept_id;

-- 1) LEFT OUTER JOIN
SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e, department d
WHERE e.dept_code = d.dept_id(+);

SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e 
LEFT OUTER JOIN department d ON (e.dept_code = d.dept_id);

-- 2) RIGHT OUTER JOIN
SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e, department d
WHERE e.dept_code(+) = d.dept_id;

SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e 
RIGHT OUTER JOIN department d ON (e.dept_code = d.dept_id);

-- FULL OUTER JOIN
SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e 
FULL OUTER JOIN department d ON (e.dept_code = d.dept_id);

-- 에러 발생 (오라클에서는 FULL OUTER JOIN을 지원하지 않는다.)
SELECT e.emp_name,
       d.dept_title,
       e.salary,
       e.salary * 12
FROM employee e, department d
WHERE e.dept_code(+) = d.dept_id(+);






