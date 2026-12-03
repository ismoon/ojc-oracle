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

SELECT * FROM member;

-- 컬럼 주석
COMMENT ON COLUMN member.no IS '회원 번호';
COMMENT ON COLUMN member.id IS '회원 아이디';
COMMENT ON COLUMN member.password IS '회원 비밀번호';
COMMENT ON COLUMN member.name IS '회원 이름';
COMMENT ON COLUMN member.enroll_date IS '회원 가입일';