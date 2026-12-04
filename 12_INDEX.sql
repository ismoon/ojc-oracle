-- INDEX
-- 주민번호가 '770808-1364897'인 사원을 조회
SELECT *
FROM employee
WHERE emp_no = '770808-1364897';

-- 고유 인덱스 생성
-- 중복된 값을 갖는 컬럼으로 고유 인덱스 생성 시 에러 발생
CREATE UNIQUE INDEX idx_dept_code
ON employee(dept_code);

-- 중복된 값이 없는 컬럼으로 고유 인덱스 생성 가능
CREATE UNIQUE INDEX idx_emp_no
ON employee(emp_no);

-- 이름이 노옹철인 사원을 조회
SELECT *
FROM employee
WHERE emp_name = '노옹철';

-- 비고유 인덱스 생성
CREATE INDEX idx_emp_name
ON employee(emp_name);

-- 부서코드가 D5이면서 직급 코드가 J5인 사원을 조회
SELECT *
FROM employee
WHERE dept_code = 'D5' AND job_code = 'J5';

-- 일부 컬럼 사용 시, 컬럼 순서를 바꿔도 인덱스를 통해 조회한다.
SELECT *
FROM employee
WHERE dept_code = 'D5';

SELECT *
FROM employee
WHERE job_code = 'J5' AND dept_code = 'D5';

-- 결합 인덱스 생성
CREATE INDEX idx_dept_job_code
ON employee(dept_code, job_code);

-- 인덱스 삭제
DROP INDEX idx_emp_no;
DROP INDEX idx_emp_name;
DROP INDEX idx_dept_job_code;