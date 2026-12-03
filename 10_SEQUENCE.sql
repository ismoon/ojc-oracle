-- SEQUENCE
-- 1. SEQUENCE 생성
CREATE SEQUENCE seq_empid
START WITH 300
INCREMENT BY 5
MAXVALUE 310
NOCYCLE
NOCACHE;

-- 현재 계정이 가지고 있는 시퀀스들에 대한 정보를 조회하는 뷰이다.
SELECT * FROM user_sequences;

-- 2. SEQUENCE 사용
-- NEXTVAL를 한 번이라도 호출하지 않는 이상 CURRVAL 가져올 수 없다.
SELECT seq_empid.CURRVAL;

SELECT seq_empid.NEXTVAL;
SELECT seq_empid.CURRVAL;
SELECT seq_empid.NEXTVAL;
SELECT seq_empid.NEXTVAL;
SELECT seq_empid.NEXTVAL; -- 에러 발생 (MAXVALUE 초과)
SELECT seq_empid.CURRVAL;

-- 3. SEQUENCE 수정
ALTER SEQUENCE seq_empid
-- START WITH 200;
INCREMENT BY 10
MAXVALUE 400;

SELECT seq_empid.NEXTVAL;
SELECT seq_empid.NEXTVAL;
SELECT seq_empid.CURRVAL;

-- 4. SEQUENCE 예시
INSERT INTO employee(emp_id, emp_name, emp_no)
VALUES (seq_empid.NEXTVAL, '홍길동', '801203-1234567');

INSERT INTO employee(emp_id, emp_name, emp_no)
VALUES (seq_empid.NEXTVAL, '고길동', '701203-1234567');

SELECT * FROM employee;

ROLLBACK;

-- 5. SEQUENCE 삭제
DROP SEQUENCE seq_empid;