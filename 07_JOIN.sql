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








