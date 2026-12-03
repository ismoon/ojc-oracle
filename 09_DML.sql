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
-- 테스트할 테이블 만들기
CREATE TABLE emp_dept
AS SELECT emp_id, emp_name, dept_code, hire_date
   FROM employee
   WHERE 1 = 0;

CREATE TABLE emp_manager
AS SELECT emp_id, emp_name, manager_id
   FROM employee
   WHERE 1 = 0;
   
SELECT * FROM emp_dept;
SELECT * FROM emp_manager;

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





