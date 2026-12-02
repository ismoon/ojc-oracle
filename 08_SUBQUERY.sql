-- SUBQUERY
-- 1. 단일행 서브쿼리
-- 1) 최저 급여를 받는 직원의 사번, 이름, 직급 코드, 급여, 입사일 조회
-- 최저 급여 조회
SELECT MIN(salary)
FROM employee; -- 1380000

-- 위 쿼리를 서브 쿼리로 사용하는 메인 쿼리 작성
SELECT emp_id, emp_name, job_code, salary, hire_date
FROM employee
WHERE salary = (
    SELECT MIN(salary)
    FROM employee
);

-- 2) 노옹철 사원의 급여보다 더 많이 받는 사원의 사번, 직원명, 부서명, 급여 조회
-- 노옹철 사원의 급여
SELECT salary
FROM employee
WHERE emp_name = '노옹철';

-- 위 쿼리를 서브 쿼리로 사용하는 메인 쿼리 작성
SELECT e.emp_id,
       e.emp_name,
       d.dept_title,
       e.salary
FROM employee e
INNER JOIN department d ON (e.dept_code = d.dept_id)
WHERE salary > (
    SELECT salary
    FROM employee
    WHERE emp_name = '노옹철'
);

-- 2. 다중행 서브쿼리
-- 각 부서별 최고 급여를 받는 직원의 이름, 직급 코드, 부서 코드, 급여 조회
-- 부서별 최고 급여를 조회 (8000000, 3900000, 3760000, 2550000, 2890000, 3660000, 2490000)
SELECT MAX(salary)
FROM employee
GROUP BY dept_code;

-- 위 쿼리를 서브 쿼리로 사용하는 메인 쿼리 작성
SELECT emp_name, job_code, dept_code, salary
FROM employee
WHERE salary IN (
    SELECT MAX(salary)
    FROM employee
    GROUP BY dept_code
)
ORDER BY dept_code;

-- 대리 직급임에도 과장 직급들의 최소 급여보다 많이 받는 직원의 사번, 이름, 급여 조회
-- 과장 직급들의 급여를 조회 (2200000, 2500000, 3760000)
SELECT salary
FROM employee
WHERE job_code = 'J5';

-- 위 쿼리를 서브 쿼리로 사용하는 메인 쿼리 작성
SELECT emp_id, emp_name, salary
FROM employee
WHERE job_code = 'J6'
  -- AND salary > ANY(2200000, 2500000, 3760000);
  -- salary > 2200000 OR salary > 2500000 OR salary >3760000
  AND salary > ANY(
    SELECT salary
    FROM employee
    WHERE job_code = 'J5'
  );

-- 과장 직급임에도 차장 직급의 최대 급여보다 더 많이 받는 직원들의 사번, 이름, 급여 조회
-- 차장 직급의 급여 조회(2800000, 1550000, 2490000, 2480000)
SELECT salary
FROM employee
WHERE job_code = 'J4';

-- 위 쿼리를 서브 쿼리로 사용하는 메인 쿼리 작성
SELECT emp_id, emp_name, salary
FROM employee
WHERE job_code = 'J5'
  -- AND salary > ALL(2800000, 1550000, 2490000, 2480000);
  -- salary > 2800000 AND salary > 1550000 AND salary > 2490000 AND salary > 2480000
  AND salary > ALL(
    SELECT salary
    FROM employee
    WHERE job_code = 'J4'
  )