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

-- 6. LPAD, RPAD
SELECT LPAD('HELLO', 10);
SELECT LPAD('HELLO', 10, 'A');

SELECT RPAD('HELLO', 10);
SELECT RPAD('HELLO', 10, '*');

-- 991212-2******를 출력
SELECT RPAD('991212-2',14, '*');

SELECT RPAD(LPAD(emp_name, 2), 4, '*'), 
       RPAD(LPAD(emp_no, 8), 14, '*')
FROM employee;

-- employee 테이블에서 주민번호 첫 번째 자리부터 성별코드까지를 추출한 결과값에 오른쪽에 * 문자를 채워서 14글자를 반환
SELECT RPAD(SUBSTR(emp_name, 1, 1), 4, '*') AS "직원명", 
       RPAD(SUBSTR(emp_no, 1, 8), 14, '*') AS "주민번호"
FROM employee;

-- 7. LTRIM, RTRIM
SELECT LTRIM('    ORACLE');
SELECT LTRIM('    ORACLE', ' ');
SELECT LTRIM('000123456', '0');
SELECT LTRIM('123123ORACLE123', '123');
SELECT LTRIM('123123ORACLE', '213');

SELECT RTRIM('ORACLE    ');
SELECT RTRIM('O R A C L E    ');
SELECT RTRIM('ORACLE0000', '0');

-- 숫자 처리 함수
-- 1. ROUND
SELECT ROUND(123.456);
SELECT ROUND(123.456, 0);
SELECT ROUND(123.456, 1);
SELECT ROUND(123.456, 2);
SELECT ROUND(123.456, 4);
SELECT ROUND(123.456, -1);
SELECT ROUND(123.456, -2);
SELECT ROUND(123.456, -3);
SELECT ROUND(723.456, -3);

-- 2. TRUNC
SELECT TRUNC(123.456);
SELECT TRUNC(456.789);
SELECT TRUNC(456.789, 0);
SELECT TRUNC(456.789, 1);
SELECT TRUNC(456.789, -1);

-- 3. MOD
SELECT MOD(10, 3);
SELECT MOD(10, -3);
SELECT MOD(10.9, 3);
SELECT MOD(-10.9, 3);

-- 4. CEIL, FLOOR
SELECT CEIL(123.456);
-- SELECT CEIL(123.456, 2); -- 에러 발생

SELECT FLOOR(456.789);
-- SELECT FLOOR(456.789, 2); -- 에러 발생

-- 날짜 처리 함수
-- 1. SYSDATE
SELECT SYSDATE;

-- 날짜 포맷 변경
ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD HH:MI:SS';
ALTER SESSION SET NLS_DATE_FORMAT = 'RR/MM/DD';

-- 2. MONTHS_BETWEEN
-- employee 테이블에서 직원명, 입사일, 근무 개월 수 조회
SELECT emp_name AS "직원명",
       hire_date AS "입사일",
       FLOOR(MONTHS_BETWEEN(SYSDATE, hire_date)) AS "근무 개월 수"
FROM employee;

-- 3. ADD_MONTHS
-- employee 테이블에서 직원명, 입사일, 입사 후 3개월이 된 날짜를 조회
SELECT emp_name AS "직원명",
       hire_date AS "입사일",
       ADD_MONTHS(hire_date, 3) AS "인턴 종료일"
FROM employee;

-- 4. LAST_DAY
SELECT LAST_DAY(SYSDATE);
SELECT LAST_DAY('20260808');
SELECT LAST_DAY('26/02/08');
SELECT LAST_DAY('28/02/08');

-- 5. NEXT_DAY
SELECT SYSDATE, NEXT_DAY(SYSDATE, '월요일');
SELECT SYSDATE, NEXT_DAY(SYSDATE, '월');
SELECT SYSDATE, NEXT_DAY(SYSDATE, 2); -- 1: 일요일, 2: 월요일, ..., 7: 토요일
SELECT SYSDATE, NEXT_DAY(SYSDATE, 'MONDAY');
SELECT SYSDATE, NEXT_DAY(SYSDATE, 'MON');

-- 언어 변경
ALTER SESSION SET NLS_LANGUAGE = AMERICAN;
ALTER SESSION SET NLS_LANGUAGE = KOREAN;


-- 6. ROUND, TRUNC
ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD HH24:MI:SS';

SELECT SYSDATE,
       ROUND(SYSDATE),
       TRUNC(SYSDATE);

SELECT SYSDATE,
       ROUND(SYSDATE, 'dd'),
       ROUND(SYSDATE, 'mm'),
       ROUND(SYSDATE, 'yy');

ALTER SESSION SET NLS_DATE_FORMAT = 'RR/MM/DD';

