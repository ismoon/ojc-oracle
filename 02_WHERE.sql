-- WHERE 절
-- employee 테이블에서 부서 코드가 D9와 일치하는 사원들의 모든 컬럼 조회
SELECT *
FROM employee
WHERE dept_code = 'D9';

-- employee 테이블에서 부서 코드가 D9와 일치하지 않는 사원들의 사번, 직원명, 부서 코드 조회
SELECT emp_id, emp_name, dept_code
FROM employee
-- WHERE dept_code != 'D9';
-- WHERE dept_code <> 'D9';
WHERE dept_code ^= 'D9';

-- employee 테이블에서 급여가 400만원 이상인 사원들의 직원명, 부서 코드, 급여 조회
SELECT emp_name, dept_code, salary
FROM employee
WHERE salary >= 3700000;

-- employee 테이블에서 부서 코드가 D6이면서 급여가 300만원 이상인 직원들의 사번, 직원명, 부서 코드, 급여 조회
SELECT emp_id, emp_name, dept_code, salary
FROM employee
WHERE dept_code = 'D6' AND salary >= 3000000;

-- employdd 테이블에서 부서 코드가 D5이거나 급여가 500만원 이상인 직원들의 사번, 직원명, 부서 코드, 급여 조회
SELECT emp_id, emp_name, dept_code, salary
FROM employee
WHERE dept_code = 'D5' OR salary >= 5000000;

-- employee 테이블에서 부서 코드가 D6가 아니고 급여가 200만원 미만인 직원들의 사번, 직원명, 부서 코드, 급여 조회
SELECT emp_id, emp_name, dept_code, salary
FROM employee
-- WHERE dept_code != 'D6' AND salary < 2000000;
WHERE NOT dept_code = 'D6' AND NOT salary >= 2000000;

-- employee 테이블에서 급여가 350만원 이상 600만원 이하를 받는 직원의 사번, 직원명, 부서 코드, 급여 조회
SELECT emp_id, emp_name, dept_code, salary
FROM employee
WHERE salary >= 3500000 AND salary <= 6000000
ORDER BY salary;

-- employee 테이블에서 급여가 350만원 이상 600만원 이하를 받는 직원의 사번, 직원명, 부서 코드, 급여 조회 (BETWEEN)
SELECT emp_id, emp_name, dept_code, salary
FROM employee
-- WHERE salary BETWEEN 3500000 AND 6000000
-- WHERE NOT salary BETWEEN 3500000 AND 6000000
WHERE salary NOT BETWEEN 3500000 AND 6000000
ORDER BY salary;

-- employee 테이블에서 입사일이 '90/01/01' ~ '01/01/01'인 사원의 직원명, 입사일
SELECT emp_name, hire_date
FROM employee
-- WHERE hire_date BETWEEN '90/01/01' AND '01/01/01'
-- WHERE NOT hire_date BETWEEN '90/01/01' AND '01/01/01'
WHERE hire_date NOT BETWEEN '90/01/01' AND '01/01/01'
ORDER BY hire_date;

-- employee 테이블에서 부서 코드가 'D5', 'D6', 'D8'인 사원들의 직원명, 부서 코드, 급여 조회
SELECT emp_name, dept_code, salary
FROM employee
-- WHERE dept_code = 'D5' OR dept_code = 'D6' OR dept_code = 'D8'
WHERE dept_code IN ('D5', 'D6', 'D8')
ORDER BY dept_code;

-- employee 테이블에서 성이 전 씨인 사원의 직원명, 급여, 입사일 조회
SELECT emp_name, salary, hire_date
FROM employee
-- WHERE emp_name LIKE '전%';
-- WHERE NOT emp_name LIKE '전%';
-- WHERE emp_name NOT LIKE '전%';
WHERE NOT emp_name NOT LIKE '전%';

-- employee 테이블에서 이름 중에 '하'가 포함된 사원의 직원명, 주민번호, 부서 코드 조회
SELECT emp_name, emp_no, dept_code
FROM employee
WHERE emp_name LIKE '%하%';

-- employee 테이블에서 전화번호 4번째 자리가 9로 시작하는 사원의 사번, 직원명, 전화번호, 이메일 조회
SELECT emp_id, emp_name, phone, email
FROM employee
WHERE phone LIKE '___9%';

-- employee 테이블에서 이메일 중 _ 앞 글자가 3자리인 이메일 주소를 가진 사원의 사번, 직원명, 이메일 조회
SELECT emp_id, emp_name, email
FROM employee
-- WHERE email LIKE '___\_%' ESCAPE '\';
WHERE email LIKE '___$_%' ESCAPE '$';

-- employee 테이블에서 보너스를 받지 않는 사원의 사번, 직원명, 급여, 보너스 조회
SELECT emp_id, emp_name, salary, bonus
FROM employee
-- WHERE bonus = NULL;
-- WHERE bonus IS NULL;
WHERE bonus IS NOT NULL;

-- EMPLOYEE 테이블에서 관리자도 없고, 부서도 배치 받지 않은 사원의 이름, 부서 코드 조회
SELECT emp_name, dept_code
FROM employee
WHERE manager_id IS NULL AND dept_code IS NULL;

-- EMPLOYEE 테이블에서 부서 배치를 받진 않았지만 보너스는 받는 사원의 직원명, 부서 코드, 보너스 조회
SELECT emp_name, dept_code, bonus
FROM employee
WHERE dept_code IS NULL AND bonus IS NOT NULL;

-- EMPLOYEE 테이블에서 직급 코드가 'J4' 또는 'J7' 직급인 사원들 중 급여가 200만원 이상인 사원들의 직원명, 직급 코드, 급여 조회
SELECT EMP_NAME, 
       JOB_CODE, 
       SALARY
FROM EMPLOYEE
-- WHERE JOB_CODE = 'J4' OR JOB_CODE = 'J7' AND SALARY >= 2000000; -- OR 보다 AND 먼저 실행된다.
WHERE (JOB_CODE = 'J4' OR JOB_CODE = 'J7') AND SALARY >= 2000000;