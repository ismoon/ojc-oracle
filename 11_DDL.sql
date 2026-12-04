-- DDL
-- 1. 테이블 생성
-- 회원에 대한 데이터를 담을 수 있는 member 테이블 생성
CREATE TABLE member (
    no NUMBER,
    id VARCHAR2(20),
    password VARCHAR2(20),
    name VARCHAR2(15),
    enroll_date DATE DEFAULT sysdate
);

-- 테이블의 구조를 표시해 주는 구문이다.
DESC member;

-- 컬럼 주석
COMMENT ON COLUMN member.no IS '회원 번호';
COMMENT ON COLUMN member.id IS '회원 아이디';
COMMENT ON COLUMN member.password IS '회원 비밀번호';
COMMENT ON COLUMN member.name IS '회원 이름';
COMMENT ON COLUMN member.enroll_date IS '회원 가입일';

-- 테이블에 샘플 데이터 추가
INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (2, 'user2', '1234', '이몽룡', sysdate);
INSERT INTO member(id, password) VALUES ('user3', '1234');
INSERT INTO member(no, id, password) VALUES (2, 'user3', '1234');

-- 2. 제약 조건
-- 1) NOT NULL 제약 조건
INSERT INTO member VALUES (NULL, NULL, NULL, NULL, NULL);

DROP TABLE member;

CREATE TABLE member (
    no NUMBER NOT NULL,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    enroll_date DATE DEFAULT sysdate
);

-- NOT NULL 제약 조건에 위배되어 오류 발생
INSERT INTO member VALUES (NULL, NULL, NULL, NULL, NULL);

-- NOT NULL 제약 조건 걸려있는 컬럼에는 반드시 값이 있어야 한다.
INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (2, 'user2', '1234', '이몽룡', sysdate);

-- NOT NULL 제약 조건에 위배되어 오류 발생
UPDATE member
SET id = NULL
WHERE name = '홍길동';

-- 2) UNIQUE 제약 조건
-- 회원 번호, 아이디가 중복되어도 성공적으로 데이터가 저장된다.
INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');

DROP TABLE member;

CREATE TABLE member (
    no NUMBER NOT NULL UNIQUE,
    id VARCHAR2(20) NOT NULL UNIQUE,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    enroll_date DATE DEFAULT sysdate
);

INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (2, 'user2', '1234', '이몽룡', '26/12/03');

-- UNIQUE 제약조건에 위배되어 에러가 발생
INSERT INTO member VALUES (1, 'user1', '1234', '이몽룡', '26/12/03');
INSERT INTO member VALUES (2, 'user1', '1234', '이몽룡', '26/12/03');

-- 테이블 레벨 방식으로 제약조건 생성
DROP TABLE member;

CREATE TABLE member (
    no NUMBER CONSTRAINT NN_MEMBER_NO NOT NULL,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    enroll_date DATE DEFAULT sysdate,
    CONSTRAINT UQ_MEMBER_NO UNIQUE(no),
    UNIQUE(id)
);

INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (2, 'user2', '1234', '이몽룡', '26/12/03');

-- UNIQUE 제약조건에 위배되어 에러가 발생
INSERT INTO member VALUES (1, 'user1', '1234', '이몽룡', '26/12/03');
INSERT INTO member VALUES (2, 'user1', '1234', '이몽룡', '26/12/03');

-- 참고
-- 여러 개의 컬럼을 묶어서 하나의 UNIQUE 제약조건으로 설정할 수 있다.
DROP TABLE member;

CREATE TABLE member (
    no NUMBER NOT NULL ,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    enroll_date DATE DEFAULT sysdate,
    UNIQUE(no, id) -- 테이블 레벨로만 설정이 가능하다.
);

-- 여러 컬럼을 묶어서 UNIQUE 제약조건이 설정되어 있으면
-- 제약조건이 설정되어 있는 컬럼 값이 모두 중복되는 경우에만 오류가 발생한다.
INSERT INTO member VALUES (1, 'user1', '1234', '홍길동', '26/12/03');
INSERT INTO member VALUES (2, 'user1', '1234', '이몽룡', '26/12/03');
INSERT INTO member VALUES (2, 'user1', '1234', '성춘향', '26/12/03');
INSERT INTO member VALUES (1, 'user1', '1234', '임꺽정', '26/12/03');

-- 3) CHECK 제약 조건
DROP TABLE member;

CREATE TABLE member (
    no NUMBER NOT NULL,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    gender CHAR(3),
    age NUMBER,
    enroll_date DATE DEFAULT sysdate,
    UNIQUE(no),
    UNIQUE(id)
);

-- 성별, 나이에 유효한 값이 아닌 값들도 INSERT 된다.
INSERT INTO member VALUES (1, 'user1', '1234', '임꺽정', '남', 25, DEFAULT);
INSERT INTO member VALUES (2, 'user2', '1234', '성춘향', '여', 20, DEFAULT);
INSERT INTO member VALUES (3, 'user3', '1234', '홍길동', '강', 30, DEFAULT);
INSERT INTO member VALUES (4, 'user4', '1234', '이몽룡', '남', -20, DEFAULT);

DROP TABLE member;

CREATE TABLE member (
    no NUMBER NOT NULL,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    gender CHAR(3) CHECK(gender IN ('남', '여')),
    age NUMBER,
    enroll_date DATE DEFAULT sysdate,
    UNIQUE(no),
    UNIQUE(id),
    CHECK(age BETWEEN 0 AND 120)
);

INSERT INTO member VALUES (1, 'user1', '1234', '임꺽정', '남', 25, DEFAULT);
INSERT INTO member VALUES (2, 'user2', '1234', '성춘향', '여', 20, DEFAULT);
INSERT INTO member VALUES (3, 'user3', '1234', '홍길동', '강', 30, DEFAULT);
INSERT INTO member VALUES (4, 'user4', '1234', '이몽룡', '남', -20, DEFAULT);

UPDATE member
-- SET gender = '강'
SET age = -100
WHERE no = 1;

-- 4) PRIMARY KEY 제약조건
DROP TABLE member;

CREATE TABLE member (
    -- no NUMBER PRIMARY KEY,
    no NUMBER,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    gender CHAR(3) CHECK(gender IN ('남', '여')),
    age NUMBER,
    enroll_date DATE DEFAULT sysdate,
    PRIMARY KEY(no),
    UNIQUE(id),
    CHECK(age BETWEEN 0 AND 120)
);

INSERT INTO member VALUES (1, 'user1', '1234', '임꺽정', '남', 25, DEFAULT);
INSERT INTO member VALUES (2, 'user2', '1234', '성춘향', '여', 20, DEFAULT);
INSERT INTO member VALUES (2, 'user3', '1234', '이몽룡', '남', 20, DEFAULT);
INSERT INTO member VALUES (NULL, 'user3', '1234', '이몽룡', '남', 20, DEFAULT);

-- 5) FOREIGN KEY 제약 조건
-- 회원 등급에 대한 데이터를 저장하는 테이블 (부모 테이블)
CREATE TABLE member_grade (
    grade_code NUMBER PRIMARY KEY,
    grade_name VARCHAR2(30) NOT NULL
);

INSERT INTO member_grade VALUES(10, '일반회원');
INSERT INTO member_grade VALUES(20, '우수회원');
INSERT INTO member_grade VALUES(30, '특별회원');

DROP TABLE member;

CREATE TABLE member (
    no NUMBER,
    id VARCHAR2(20) NOT NULL,
    password VARCHAR2(20) NOT NULL,
    name VARCHAR2(15) NOT NULL,
    gender CHAR(3),
    age NUMBER,
    -- grade_id NUMBER REFERENCES member_grade (grade_code),
    grade_id NUMBER,
    enroll_date DATE DEFAULT sysdate,
    PRIMARY KEY(no),
    UNIQUE(id),
    CHECK(gender IN ('남', '여')),
    CHECK(age BETWEEN 0 AND 120),
    FOREIGN KEY(grade_id) REFERENCES member_grade /* (grade_code) */
);

INSERT INTO member VALUES (1, 'user1', '1234', '임꺽정', '남', 25, 10, DEFAULT);
INSERT INTO member VALUES (2, 'user2', '1234', '성춘향', '여', 20, 20, DEFAULT);
INSERT INTO member VALUES (3, 'user3', '1234', '이몽룡', '남', 20, NULL, DEFAULT);
INSERT INTO member VALUES (4, 'user4', '1234', '홍길동', '남', 30, 50, DEFAULT);

-- member 테이블과 member_grade 테이블을 조인하여 id, name, grade_name 조회
SELECT m.id,
       m.name,
       mg.grade_name
FROM member m
LEFT OUTER JOIN member_grade mg ON (m.grade_id = mg.grade_code);

-- 자식 테이블의 행들 중에 10을 사용하고 있기 때문에 삭제할 수 없다.
DELETE FROM member_grade WHERE grade_code = 10;

-- 자식 테이블의 행들 중에 30을 사용하고 있는 행이 없기 때문에 삭제할 수 있다.
DELETE FROM member_grade WHERE grade_code = 30;
ROLLBACK;

SELECT * FROM member_grade;
SELECT * FROM member;

-- 제약 조건 확인
SELECT *
FROM user_constraints;

SELECT *
FROM user_cons_columns;

-- 3. 테이블 수정
-- 실습에 사용할 테이블 생성
DROP TABLE dept_copy;

CREATE TABLE dept_copy
AS SELECT *
   FROM department;

-- 1) 컬럼 추가, 수정, 삭제, 이름 변경
-- dept_copy 테이블에 cname 컬럼을 테이블 맨 뒤에 추가한다. 
ALTER TABLE dept_copy ADD cname VARCHAR2(20);

-- dept_copy 테이블에 lname 컬럼을 테이블 맨 뒤에 추가한다. (기본값: 대한민국)
ALTER TABLE dept_copy ADD lname VARCHAR2(20) DEFAULT '대한민국';

-- dept_copy 테이블에서 dept_id 컬럼의 데이터 타입을 CHAR(3)으로 변경
ALTER TABLE dept_copy MODIFY dept_id CHAR(3);

-- 변경하려는 자료형의 크기보다 이미 큰 값이 존재하면 에러 발생
ALTER TABLE dept_copy MODIFY dept_id CHAR(2); -- 에러 발생

-- dept_copy 테이블에서 cname 컬럼의 데이터 타입을 NUMBER로 변경
ALTER TABLE dept_copy MODIFY cname NUMBER;

-- dept_copy 테이블에서 lname 컬럼의 데이터 타입을 NUMBER로 변경
ALTER TABLE dept_copy MODIFY lname NUMBER; -- 에러 발생

-- dept_copy 테이블에서 lname 컬럼의 기본값을 미국으로 변경
ALTER TABLE dept_copy MODIFY lname DEFAULT '미국';
ALTER TABLE dept_copy MODIFY lname DEFAULT NULL; -- DEFAULT 삭제

-- dept_copy 테이블에서 모든 컬럼 삭제
ALTER TABLE dept_copy DROP COLUMN dept_id;
ALTER TABLE dept_copy DROP COLUMN dept_title;
ALTER TABLE dept_copy DROP COLUMN location_id;
ALTER TABLE dept_copy DROP COLUMN cname;
-- 테이블에 최소 한 개의 컬럼은 존재해야 한다.
ALTER TABLE dept_copy DROP COLUMN lname;

-- dept_copy 테이블에서 lname 컬럼명을 location_name으로 변경
ALTER TABLE dept_copy RENAME COLUMN lname TO location_name;

SELECT * FROM dept_copy;

DROP TABLE dept_copy;









