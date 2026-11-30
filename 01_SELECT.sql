-- 현재 계정이 소유한 테이블 목록 조회
SELECT * FROM tab;

-- 테이블 구조 확인
DESC employee;

-- SELECT
-- EMPLOYEE 테이블에서 전체 사원들의 사번, 이름, 급여만 조회
SELECT emp_id, emp_name, salary
FROM employee;

-- employee 테이블에서 전체 사원의 모든 컬럼 정보 조회
SELECT *
FROM employee;

-- DISTINCT
-- employee 테이블에서 직급 코드 조회
SELECT job_code
FROM employee;

-- employee 테이블에서 직급 코드(중복제거) 조회
SELECT DISTINCT job_code
FROM employee;

-- employee 테이블에서 부서 코드와 직급 코드 조회
SELECT DISTINCT dept_code, job_code
FROM employee
ORDER BY dept_code;

-- 컬럼 별칭
-- emplyee 테이블에서 직원명, 급여, 연봉 조회
SELECT emp_name AS 직원명, 
       salary AS "급여",
       salary * 12 연봉
FROM employee;

-- 합성 연산자
-- employee 테이블에서 사번, 직원명, 급여를 연결해서 조회
SELECT emp_id || ' ' || emp_name || '의 연봉은 ' || salary || '입니다.' AS "급여 정보"
FROM employee;

-- 산술 연산
-- employee 테이블에서 직원명, 급여, 연봉, 보너스가 포함된 연봉((급여 + (보너스 * 급여)) * 12)
-- 산술 연산 중 NULL 값이 존재하는 경우 산술 연산한 결과값은 무조건 NULL이다.
SELECT emp_name,
       salary,
       salary * 12,
       -- (salary + (bonus * salary)) * 12
       (salary + (NVL(bonus, 0) * salary)) * 12
FROM employee;       

SELECT NVL(30000, 0), NVL(NULL, 0) FROM DUAL; 

-- employee 테이블에서 직원명, 입사일, 근무일수 (오늘 날짜 - 입사일)
-- SYSDATE는 현재 날짜를 출력한다.
SELECT SYSDATE;

SELECT emp_name,
       hire_date,
       SYSDATE - hire_date
FROM employee;       

-- FLOOR 함수는 전달되는 수를 버림하는 함수이다.
SELECT FLOOR(123.567);

SELECT emp_name,
       hire_date,
       FLOOR(SYSDATE - hire_date)
FROM employee;

select rownum, emp_id, emp_name
from employee
order by job_code;