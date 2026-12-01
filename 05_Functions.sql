-- 문자 함수
-- 1. INITCAP, UPPER, LOWER
SELECT 'show me the money';
SELECT INITCAP('show me the money');
SELECT UPPER('show me the money');
SELECT LOWER('SHOW ME THE MONEY');

-- 2. LENGTH, LENGTHB
SELECT LENGTH('오라클'), LENGTHB('오라클');
SELECT LENGTH('ORACLE'), LENGTHB('ORACLE');
SELECT LENGTH('오 라 클'), LENGTHB('오 라 클');

SELECT emp_name, LENGTH(emp_name), LENGTHB(emp_name)
FROM employee;

-- 3. CONCAT
SELECT CONCAT('가나다라', 'ABCD');
SELECT '가나다라' || 'ABCD';

SELECT CONCAT('가나다라', CONCAT('ABCD', '1234'));
SELECT '가나다라' || 'ABCD' || '1234';

SELECT emp_name || '님의 급여는 ' || salary || '원 입니다.'
FROM employee;

-- SELECT CONCAT(EMP_NAME, CONCAT('님의 급여는 ', CONCAT(SALARY, '원 입니다.')))
SELECT CONCAT(CONCAT(emp_name, '님의 급여는 '), CONCAT(salary, '원 입니다.'))
FROM employee;

-- 4. SUBSTR
SELECT SUBSTR('SHOWMETHEMONEY', 7);
SELECT SUBSTR('SHOWMETHEMONEY', 5, 2);
SELECT SUBSTR('SHOWMETHEMONEY', -8, 3);
SELECT SUBSTR('SHOW ME THE MONEY', 1, 7);

-- employee 테이블에서 주민번호에 성별을 나타내는 부분만 잘라서 조회 (직원명, 성별 코드)
SELECT emp_name AS "직원명", 
       SUBSTR(emp_no, 8, 1) AS "성별 코드"
FROM employee;

-- EMPLOYEE 테이블에서 남자 사원의 사번, 직원명, 급여, 성별 코드 조회
SELECT emp_id AS "사번",
       emp_name AS "직원명",
       salary AS "급여",
       SUBSTR(emp_no, 8, 1) AS "성별 코드",
       '남자' AS "성별"
FROM employee
WHERE SUBSTR(emp_no, 8, 1) IN ('1', '3');

-- 5. INSTR
SELECT INSTR('AABAACAABBAA', 'B');
SELECT INSTR('AABAACAABBAA', 'BB');
SELECT INSTR('AABAACAABBAA', 'D');
SELECT INSTR('AABAACAABBAA', 'B', 1);
SELECT INSTR('AABAACAABBAA', 'B', 4);
SELECT INSTR('AABAACAABBAA', 'B', -1);
SELECT INSTR('AABAACAABBAA', 'B', 1, 2);
SELECT INSTR('AABAACAABBAA', 'B', 1, 4);
SELECT INSTR('AABAACAABBAA', 'B', 1, -1); -- 음수 사용 불가
SELECT INSTR('AABAACAABBAA', 'B', -1, 3);

-- employee 테이블에서 직원명, 이메일, 아이디(이메일에서 '@' 앞의 문자 값만 출력)를 조회
-- ex) sun_di@naver.com -> sun_di
SELECT INSTR('sun_di@naver.com', '@');
SELECT SUBSTR('sun_di@naver.com', 1, INSTR('sun_di@naver.com', '@') - 1);

SELECT emp_name AS "직원명", 
       email AS "이메일",
       SUBSTR(email, 1, INSTR(email, '@') - 1) AS "아이디"
FROM employee;       






