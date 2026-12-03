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
VALUES (200, '이몽룡', '개발 1팀', DEFAULT);

-- 컬럼 순서와 데이터 타입이 맞지 않아서 에러 발생
INSERT INTO emp_test 
VALUES ('성춘향', 300, '개발 2팀', DEFAULT);

-- 에러는 발생하지 않지만 데이터가 잘못 저장된다.
INSERT INTO emp_test 
VALUES (300, '개발 2팀', '성춘향', DEFAULT);

SELECT * FROM emp_test;

