-- DML
-- 1. INSERT
-- 테스트에 사용할 테이블 생성
CREATE TABLE emp_test (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(20) NOT NULL,
    dept_title VARCHAR2(30),
    hire_date DATE DEFAULT sysdate
);

-- 표현법 1
INSERT INTO emp_test 
VALUES (100, '홍길동', '서비스 개발팀', '26/06/15');

-- 모든 컬럼에 값을 지정하지 않아서 에러 발생
INSERT INTO emp_test 
VALUES (200, '이몽룡', '개발 1팀');

-- 컬럼에 설정된 기본값 적용
INSERT INTO emp_test
VALUES (200, '이몽룡', '개발 1팀', default);

-- 컬럼 순서와 데이터 타입이 맞지 않아서 에러 발생
INSERT INTO emp_test 
VALUES ('성춘향', 300, '개발 2팀', default);

-- 에러는 발생하지 않지만 데이터가 잘못 저장된다.
INSERT INTO emp_test 
VALUES (300, '개발 2팀', '성춘향', default);

-- 표현법 2)
INSERT INTO emp_test(emp_id, emp_name, dept_title, hire_date)
VALUES (400, '임꺽정', '마케팅팀', NULL);

INSERT INTO emp_test(emp_id, emp_name)
VALUES (500, '김철수');

-- emp_name 컬럼에 NOT NULL로 인해서 에러 발생
INSERT INTO emp_test(emp_id, dept_title)
VALUES (600, '보안팀');

-- 표현법 3)
DELETE FROM emp_test;
COMMIT;

-- employee 테이블과 department 테이블을 조인하여 조회된 데이터를 emp_test 테이블에 INSERT 하시오.
INSERT INTO emp_test (
    SELECT e.emp_id,
           e.emp_name,
           d.dept_title,
           e.hire_date
    FROM employee e
    INNER JOIN department d ON (e.dept_code = d.dept_id)
);

-- 서브쿼리로 조회한 데이터의 개수가 테이블 컴럼 개수보다 많아서 에러 발생
INSERT INTO emp_test (
    SELECT e.emp_id,
           e.emp_name,
           e.job_code,
           d.dept_title,
           e.hire_date
    FROM employee e
    INNER JOIN department d ON (e.dept_code = d.dept_id)
);

SELECT * FROM emp_test;
DROP TABLE emp_test;

-- 2. INSERT ALL
-- 표현법 1)
-- 테스트할 테이블 만들기
CREATE TABLE emp_dept
AS SELECT emp_id, emp_name, dept_code, hire_date
   FROM employee
   WHERE 1 = 0;

CREATE TABLE emp_manager
AS SELECT emp_id, emp_name, manager_id
   FROM employee
   WHERE 1 = 0;

-- emp_dept 테이블에 부서 코드가 D1인 직원들의 사번, 직원명, 부서 코드, 입사일을 저장하고
-- emp_manager 테이블에 부서 코드가 D1인 직원들의 사번, 직원명, 사수 사번을 저장한다.
SELECT emp_id, emp_name, dept_code, hire_date, manager_id
FROM employee
WHERE dept_code = 'D1';

INSERT ALL
INTO emp_dept VALUES (emp_id, emp_name, dept_code, hire_date)
INTO emp_manager VALUES (emp_id, emp_name, manager_id)
    SELECT emp_id, emp_name, dept_code, hire_date, manager_id
    FROM employee
    WHERE dept_code = 'D1';
   
SELECT * FROM emp_dept;
SELECT * FROM emp_manager;

DROP TABLE emp_dept;
DROP TABLE emp_manager;

-- 표현법 2)
-- 테스트할 테이블 만들기
CREATE TABLE emp_old
AS SELECT emp_id, emp_name, salary, hire_date
   FROM employee
   WHERE 1 = 2; 

CREATE TABLE emp_new
AS SELECT emp_id, emp_name, salary, hire_date
   FROM employee
   WHERE 1 = 2; 

-- employee 테이블의 입사일을 기준으로
-- 2000/01/01 이전에 입사한 사원의 정보는 emp_old 테이블에 저장하고
-- 2000/01/01 이후에 입사한 사원의 정보는 emp_new 테이블에 저장한다.
INSERT ALL
WHEN hire_date < '2000/01/01' THEN
    INTO emp_old VALUES (emp_id, emp_name, salary, hire_date)
WHEN hire_date >= '2000/01/01' THEN
    INTO emp_new VALUES (emp_id, emp_name, salary, hire_date)
SELECT emp_id, emp_name, salary, hire_date
FROM employee;

SELECT * FROM emp_old;
SELECT * FROM emp_new;

DROP TABLE emp_old;
DROP TABLE emp_new;

-- 3. UPDATE
-- 테스트 진행할 테이블 생성
CREATE TABLE dept_copy
AS SELECT * 
   FROM department;
   
CREATE TABLE emp_salary
AS SELECT emp_id, emp_name, dept_code, salary, bonus
   FROM employee;
   
-- dept_copy 테이블에서 dept_id가 D9인 부서명을 '미래전략기획팀'으로 수정
UPDATE dept_copy
SET dept_title = '미래전략기획팀'
WHERE dept_id = 'D9';

-- emp_salary 테이블에서 선동일 사장의 급여를 7000000원으로, 보너스 0.1로 변경
UPDATE emp_salary
SET salary = 7000000, bonus = 0.1
WHERE emp_name = '선동일';

-- 모든 사원의 급여를 기존 급여에서 10프로 인상한 금액(salary * 1.1)으로 변경
UPDATE emp_salary
SET salary = salary * 1.1;

-- emp_salary 테이블에서 방명수 사원의 급여와 보너스를 유재식 사원과 동일하게 변경
SELECT salary, bonus
FROM employee
WHERE emp_name = '유재식';

UPDATE emp_salary
SET (salary, bonus) = (
    SELECT salary, bonus
    FROM employee
    WHERE emp_name = '유재식'
)
WHERE emp_name = '방명수';

-- DELETE
-- emp_salary 테이블에서 사번이 200인 사원의 데이터를 지우기
-- SELECT *
DELETE
FROM emp_salary
WHERE emp_id = '200';

-- emp_salary 테이블에서 dept_code가 D5인 직원들을 삭제
-- SELECT *
DELETE
FROM emp_salary
WHERE dept_code = 'D5';

ROLLBACK; -- 모든 작업들을 취소하겠다고 확정하는 구문이다.
COMMIT; -- 모든 작업들을 정상적으로 처리하겠다고 확정하는 구문이다.

-- DDL 구문을 실항하면 임시 저장된 변경사항들이 DB에 반영된다.
CREATE TABLE test(
    tid NUMBER
);

SELECT * FROM dept_copy;
SELECT * FROM emp_salary;