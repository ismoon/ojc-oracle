-- 그룹 함수
-- 1. COUNT
-- employee 테이블에서 전체 사원의 수를 조회
SELECT count(*)
FROM employee;

-- employee 테이블에서 남자 사원의 수를 조회
SELECT count(*)
FROM employee
WHERE substr(emp_no, 8, 1) = '1';

-- employee 테이블에서 보너스를 받는 직원의 수를 조회
SELECT count(*)
FROM employee
WHERE bonus IS NOT NULL;

SELECT count(bonus)
FROM employee;

-- employee 테이블에서 현재 사원들이 속해있는 부서의 수를 조회
SELECT count(DISTINCT dept_code)
FROM employee;