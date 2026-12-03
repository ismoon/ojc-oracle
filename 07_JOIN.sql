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

-- SELF JOIN
-- employee 테이블을 SELF JOIN하여 사번, 사원 이름, 부서 코드, 사수 사번, 사수 이름 조회
SELECT e.emp_id AS "사번", 
       e.emp_name AS "사원 이름",
       e.dept_code AS "부서 코드",
       e.manager_id AS "사수 사번",
       m.emp_name AS "사수 이름"
FROM employee e, employee m
WHERE e.manager_id = m.emp_id(+)
ORDER BY e.emp_id;

SELECT e.emp_id AS "사번", 
       e.emp_name AS "사원 이름",
       e.dept_code AS "부서 코드",
       e.manager_id AS "사수 사번",
       m.emp_name AS "사수 이름"
FROM employee e
LEFT OUTER JOIN employee m ON (e.manager_id = m.emp_id)
ORDER BY e.emp_id;

-- employee, department, location 테이블을 다중 JOIN하여 사번, 직원명, 부서명, 지역명을 조회
SELECT e.emp_id,
       e.emp_name,
       d.dept_title,
       l.local_name
FROM employee e, location l, department d
WHERE e.dept_code = d.dept_id(+)
  AND d.location_id = l.local_code(+);

SELECT e.emp_id,
       e.emp_name,
       d.dept_title,
       l.local_name
FROM employee e
LEFT OUTER JOIN department d ON (e.dept_code = d.dept_id)
LEFT OUTER JOIN location l ON (d.location_id = l.local_code);

-- 실습 문제
-- 1. 보너스를 받는 직원들의 직원명, 보너스, 연봉, 부서명, 근무지역을 조회하세요.
SELECT e.emp_name AS "직원명",
       nvl(e.bonus, 0) AS "보너스",
       to_char(e.salary * 12, '99,999,999') AS "연봉",
       d.dept_title AS "부서명",
       l.local_name AS "근무지역"
FROM employee e
LEFT OUTER JOIN department d ON (e.dept_code = d.dept_id)
LEFT OUTER JOIN location l ON (d.location_id = l.local_code);

-- 2. 70년대생 이면서 여자이고, 성이 전 씨인 직원들의 직원명, 주민번호, 부서명, 직급명을 조회하세요.
SELECT e.emp_name AS "직원명",
       e.emp_no AS "주민번호",
       d.dept_title AS "부서명",
       j.job_name AS "직급명"
FROM employee e
INNER JOIN department d ON (e.dept_code = d.dept_id)
INNER JOIN job j ON (e.job_code = j.job_code)
WHERE e.emp_no LIKE '7%'
  AND substr(e.emp_no, 8, 1) = '2'
  AND e.emp_name LIKE '전%';
  
-- 3. 각 부서별 평균 급여를 조회하여 부서명, 평균 급여(정수 처리)를 조회하세요.
SELECT nvl(d.dept_title, '부서없음') AS "부서명", 
       to_char(floor(avg(nvl(salary, 0))), '99,999,999') AS "급여평균"
FROM employee e
LEFT OUTER JOIN department d ON (e.dept_code = d.dept_id)
GROUP BY d.dept_title
ORDER BY d.dept_title;

-- 4. 이름에 '형'자가 들어있는 직원들의 사번, 직원명, 직급명을 조회하시오.
SELECT e.emp_id AS "사번",
       e.emp_name AS "직원명",
       j.job_name AS "직급명"
FROM employee e
INNER JOIN job j ON(e.job_code = j.job_code)
WHERE e.emp_name LIKE '%형%';

-- 5. 보너스를 받지 않는 직원들 중 직급 코드가 J4 또는 J7인 직원들의 직원명, 직급명, 급여를 조회하시오.
SELECT e.emp_name AS "직원명", 
       j.job_name AS "직급명", 
       e.salary AS "급여"
FROM employee e
INNER JOIN job j ON(e.job_code = j.job_code)
WHERE e.bonus IS NULL AND e.job_code IN ('J4', 'J7');

-- 6. 사번, 직원명, 직급명, 급여 등급, 구분을 조회
--    이때 구분에 해당하는 값은 아래와 같이 조회 되도록 하시오.
--    급여 등급이 S1, S2인 경우 '고급'
--    급여 등급이 S3, S4인 경우 '중급'
--    급여 등급이 S5, S6인 경우 '초급'
SELECT e.emp_id AS "사번", 
       e.emp_name AS "직원명", 
       j.job_name AS "직급명",
       s.sal_level AS "급여 등급",
       CASE 
            WHEN s.sal_level IN ('S1', 'S2') THEN '고급' 
            WHEN s.sal_level IN ('S3', 'S4') THEN '중급'
            WHEN s.sal_level IN ('S5', 'S6') THEN '초급'
       END AS "구분"
FROM employee e
INNER JOIN job j ON (e.job_code = j.job_code)
INNER JOIN sal_grade s ON(e.salary BETWEEN s.min_sal AND s.max_sal);