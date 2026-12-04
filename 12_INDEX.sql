-- INDEX
-- 주민번호가 '770808-1364897'인 사원을 조회
SELECT *
FROM employee
WHERE emp_no = '770808-1364897';

-- 이름이 노옹철인 사원을 조회
SELECT *
FROM employee
WHERE emp_name = '노옹철';

-- 부서코드가 D5이면서 직급 코드가 J5인 사원을 조회
SELECT *
FROM employee
WHERE dept_code = 'D5' AND job_code = 'J5';
