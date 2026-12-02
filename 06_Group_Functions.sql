-- 그룹 함수
-- 1. COUNT
-- employee 테이블에서 전체 사원의 수를 조회
SELECT COUNT(*)
FROM employee;

-- employee 테이블에서 남자 사원의 수를 조회
SELECT COUNT(*)
FROM employee
WHERE substr(emp_no, 8, 1) = '1';

-- employee 테이블에서 보너스를 받는 직원의 수를 조회
SELECT COUNT(*)
FROM employee
WHERE bonus IS NOT NULL;

SELECT COUNT(bonus)
FROM employee;

-- employee 테이블에서 현재 사원들이 속해있는 부서의 수를 조회
SELECT COUNT(DISTINCT dept_code)
FROM employee;

-- 2. AVG
-- employee 테이블의 전체 사원의 급여 평균 조회
SELECT to_char(round(avg(nvl(salary, 0))), 'FML99,999,999') AS "급여 평균"
FROM employee;

-- employee 테이블에서 보너스를 받는 사원의 보너스 평균 조회

SELECT round(avg(bonus), 2) AS "보너스 평균"
FROM employee;

-- 3. SUM
-- employee 테이블에서 남자 사원의 총 급여의 합계를 조회
SELECT to_char(sum(salary), 'FML999,999,999')
FROM employee
WHERE substr(emp_no, 8, 1) = '1';

-- employee 테이블에서 부서 코드가 D5인 사원들의 총 연봉의 합계를 조회
SELECT to_char(sum(salary * 12), 'FML999,999,999')
FROM employee
WHERE dept_code = 'D5';

-- 4. MIN, MAX
SELECT min(emp_name), max(emp_name),
       min(salary), max(salary),
       min(hire_date), max(hire_date)
FROM employee;       

-- GROUP BY
-- employee 테이블에서 부서별 급여의 합계를 조회
SELECT dept_code, sum(salary)
FROM employee
GROUP BY dept_code
ORDER BY dept_code;

-- employee 테이블에서 부서별 사원의 수를 조회
SELECT nvl(dept_code, '부서 없음'),
       count(*)
FROM employee
GROUP BY dept_code
ORDER BY dept_code NULLS FIRST;

-- employee 테이블에서 부서별 보너스를 받는 사원의 수를 조회
SELECT dept_code, 
       count(bonus)
FROM employee
GROUP BY dept_code
ORDER BY dept_code;

-- employee 테이블에서 성별 별 사원의 수를 조회
SELECT decode(substr(emp_no, 8, 1), '1', '남자', '2', '여자', '외계인') AS "성별",
       count(*)
FROM employee
-- GROUP BY substr(emp_no, 8, 1)
GROUP BY "성별"
ORDER BY "성별";

-- employee 테이블에서 부서 코드와 직급 코드가 같은 사원의 사원 수, 급여의 합을 조회
SELECT dept_code, 
       job_code,
       count(*),
       sum(salary)
FROM employee
GROUP BY dept_code, job_code
ORDER BY dept_code, job_code;

-- HAVING
-- employee 테이블에서 부서별로 급여가 300만원 이상인 직원의 평균 급여를 조회
SELECT dept_code, avg(salary)
FROM employee
WHERE salary >= 3000000
GROUP BY dept_code
ORDER BY dept_code;

-- employee 테이블에서 부서별 평균 급여가 300만원 이상인 부서의 부서 코드, 평균 급여를 조회
SELECT dept_code, floor(avg(salary))
FROM employee
-- WHERE avg(salary) >= 3000000 -- 에러 발생
GROUP BY dept_code
HAVING avg(salary) >= 3000000
ORDER BY dept_code;

-- employee 테이블에서 직급별 총 급여의 합이 10,000,000 이상인 직급만 조회
SELECT job_code, 
       sum(salary)
FROM employee
GROUP BY job_code
HAVING sum(salary) >= 10000000
ORDER BY job_code;

-- employee 테이블에서 부서별 보너스를 받는 사원이 없는 부서만 조회
SELECT dept_code,
       count(bonus)
FROM employee
GROUP BY dept_code
HAVING count(bonus) = 0
ORDER BY dept_code;

/*
    <실행 순서>
       5: SELECT      *|조회하고자 하는 컬럼명 AS 별칭|계산식|함수식
       1: FROM        조회하고자 하는 테이블명
       2: WHERE       조건식
       3: GROUP BY    그룹기준에 해당하는 컬럼명|계산식|함수식
       4: HAVING      그룹 함수식에 대한 조건식
       6: ORDER BY    컬럼명|별칭|컬럼순번 [ASC|DESC] [NULLS FIRST|NULLS LAST]
*/