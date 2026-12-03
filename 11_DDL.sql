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

SELECT * FROM member;

-- 제약 조건 확인
SELECT *
FROM user_constraints;

SELECT *
FROM user_cons_columns;

