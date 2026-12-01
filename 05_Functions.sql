-- 문자 함수
-- 1. INITCAP, UPPER, LOWER
SELECT 'show me the money';
SELECT initcap('show me the money');
SELECT upper('show me the money');
SELECT lower('SHOW ME THE MONEY');

-- 2. LENGTH, LENGTHB
SELECT length('오라클'), lengthb('오라클');
SELECT length('ORACLE'), lengthb('ORACLE');
SELECT length('오 라 클'), lengthb('오 라 클');

SELECT emp_name, length(emp_name), lengthb(emp_name)
FROM employee;

-- 3. CONCAT
SELECT concat('가나다라', 'ABCD');
SELECT '가나다라' || 'ABCD';

SELECT concat('가나다라', concat('ABCD', '1234'));
SELECT '가나다라' || 'ABCD' || '1234';

SELECT emp_name || '님의 급여는 ' || salary || '원 입니다.'
FROM employee;

-- SELECT CONCAT(EMP_NAME, CONCAT('님의 급여는 ', CONCAT(SALARY, '원 입니다.')))
SELECT concat(concat(emp_name, '님의 급여는 '), concat(salary, '원 입니다.'))
FROM employee;

-- 4. SUBSTR
SELECT substr('SHOWMETHEMONEY', 7);
SELECT substr('SHOWMETHEMONEY', 5, 2);
SELECT substr('SHOWMETHEMONEY', -8, 3);
SELECT substr('SHOW ME THE MONEY', 1, 7);

-- employee 테이블에서 주민번호에 성별을 나타내는 부분만 잘라서 조회 (직원명, 성별 코드)
SELECT emp_name AS "직원명", 
       substr(emp_no, 8, 1) AS "성별 코드"
FROM employee;

-- EMPLOYEE 테이블에서 남자 사원의 사번, 직원명, 급여, 성별 코드 조회
SELECT emp_id AS "사번",
       emp_name AS "직원명",
       salary AS "급여",
       substr(emp_no, 8, 1) AS "성별 코드",
       '남자' AS "성별"
FROM employee
WHERE substr(emp_no, 8, 1) IN ('1', '3');

-- 5. INSTR
SELECT instr('AABAACAABBAA', 'B');
SELECT instr('AABAACAABBAA', 'BB');
SELECT instr('AABAACAABBAA', 'D');
SELECT instr('AABAACAABBAA', 'B', 1);
SELECT instr('AABAACAABBAA', 'B', 4);
SELECT instr('AABAACAABBAA', 'B', -1);
SELECT instr('AABAACAABBAA', 'B', 1, 2);
SELECT instr('AABAACAABBAA', 'B', 1, 4);
SELECT instr('AABAACAABBAA', 'B', 1, -1); -- 음수 사용 불가
SELECT instr('AABAACAABBAA', 'B', -1, 3);

-- employee 테이블에서 직원명, 이메일, 아이디(이메일에서 '@' 앞의 문자 값만 출력)를 조회
-- ex) sun_di@naver.com -> sun_di
SELECT instr('sun_di@naver.com', '@');
SELECT substr('sun_di@naver.com', 1, instr('sun_di@naver.com', '@') - 1);

SELECT emp_name AS "직원명", 
       email AS "이메일",
       substr(email, 1, instr(email, '@') - 1) AS "아이디"
FROM employee;       

-- 6. LPAD, RPAD
SELECT lpad('HELLO', 10);
SELECT lpad('HELLO', 10, 'A');

SELECT rpad('HELLO', 10);
SELECT rpad('HELLO', 10, '*');

-- 991212-2******를 출력
SELECT rpad('991212-2',14, '*');

SELECT rpad(lpad(emp_name, 2), 4, '*'), 
       rpad(lpad(emp_no, 8), 14, '*')
FROM employee;

-- employee 테이블에서 주민번호 첫 번째 자리부터 성별코드까지를 추출한 결과값에 오른쪽에 * 문자를 채워서 14글자를 반환
SELECT rpad(substr(emp_name, 1, 1), 4, '*') AS "직원명", 
       rpad(substr(emp_no, 1, 8), 14, '*') AS "주민번호"
FROM employee;

-- 7. LTRIM, RTRIM
SELECT ltrim('    ORACLE');
SELECT ltrim('    ORACLE', ' ');
SELECT ltrim('000123456', '0');
SELECT ltrim('123123ORACLE123', '123');
SELECT ltrim('123123ORACLE', '213');

SELECT rtrim('ORACLE    ');
SELECT rtrim('O R A C L E    ');
SELECT rtrim('ORACLE0000', '0');

-- 숫자 처리 함수
-- 1. ROUND
SELECT round(123.456);
SELECT round(123.456, 0);
SELECT round(123.456, 1);
SELECT round(123.456, 2);
SELECT round(123.456, 4);
SELECT round(123.456, -1);
SELECT round(123.456, -2);
SELECT round(123.456, -3);
SELECT round(723.456, -3);

-- 2. TRUNC
SELECT trunc(123.456);
SELECT trunc(456.789);
SELECT trunc(456.789, 0);
SELECT trunc(456.789, 1);
SELECT trunc(456.789, -1);

-- 3. MOD
SELECT MOD(10, 3);
SELECT MOD(10, -3);
SELECT MOD(10.9, 3);
SELECT MOD(-10.9, 3);

-- 4. CEIL, FLOOR
SELECT ceil(123.456);
-- SELECT CEIL(123.456, 2); -- 에러 발생

SELECT floor(456.789);
-- SELECT FLOOR(456.789, 2); -- 에러 발생

-- 날짜 처리 함수
-- 1. SYSDATE
SELECT sysdate;

-- 날짜 포맷 변경
ALTER SESSION SET nls_date_format = 'YYYY-MM-DD HH:MI:SS';
ALTER SESSION SET nls_date_format = 'RR/MM/DD';

-- 2. MONTHS_BETWEEN
-- employee 테이블에서 직원명, 입사일, 근무 개월 수 조회
SELECT emp_name AS "직원명",
       hire_date AS "입사일",
       floor(months_between(sysdate, hire_date)) AS "근무 개월 수"
FROM employee;

-- 3. ADD_MONTHS
-- employee 테이블에서 직원명, 입사일, 입사 후 3개월이 된 날짜를 조회
SELECT emp_name AS "직원명",
       hire_date AS "입사일",
       add_months(hire_date, 3) AS "인턴 종료일"
FROM employee;

-- 4. LAST_DAY
SELECT last_day(sysdate);
SELECT last_day('20260808');
SELECT last_day('26/02/08');
SELECT last_day('28/02/08');

-- 5. NEXT_DAY
SELECT sysdate, next_day(sysdate, '월요일');
SELECT sysdate, next_day(sysdate, '월');
SELECT sysdate, next_day(sysdate, 2); -- 1: 일요일, 2: 월요일, ..., 7: 토요일
SELECT sysdate, next_day(sysdate, 'MONDAY');
SELECT sysdate, next_day(sysdate, 'MON');

-- 언어 변경
ALTER SESSION SET nls_language = american;
ALTER SESSION SET nls_language = korean;

-- 6. ROUND, TRUNC
ALTER SESSION SET nls_date_format = 'YYYY-MM-DD HH24:MI:SS';

SELECT sysdate,
       round(sysdate),
       trunc(sysdate);

SELECT sysdate,
       round(sysdate, 'dd'),
       round(sysdate, 'mm'),
       round(sysdate, 'yy');

ALTER SESSION SET nls_date_format = 'RR/MM/DD';

-- 형 변환 함수
-- 1. TO_CHAR
-- 숫자 -> 문자
SELECT to_char(1234);
SELECT to_char(1234, '999999');
SELECT to_char(1234, '99');
SELECT to_char(1234, '000000');
SELECT to_char(1234, '00');
SELECT to_char(2000000, 'FM9999999'); -- FM 공백 제거
SELECT to_char(2000000, 'FM9,999,999');
SELECT to_char(2000000, 'FML9,999,999');
SELECT to_char(2000000, 'FM$9,999,999');

-- employee 테이블에서 직원명, 급여, 연봉 조회
SELECT emp_name AS "직원명",
       to_char(salary, 'FM99,999,999') AS "급여",
       to_char(salary * 12, 'FM99,999,999') AS "연봉"
FROM employee
ORDER BY "연봉" DESC;

-- 날짜 -> 문자
SELECT to_char(sysdate);
SELECT to_char(sysdate, 'AM HH:MI:SS');
SELECT to_char(sysdate, 'HH24:MI:SS');
SELECT to_char(sysdate, 'MONTH DAY, YYYY');
SELECT to_char(sysdate, 'MON DY, YYYY');
SELECT to_char(sysdate, 'YYYY-MM-DD(DY)');

-- 언어 변경
ALTER SESSION SET nls_language = american;
ALTER SESSION SET nls_language = korean;

-- employee 테이블에서 직원명, 입사일 조회 (2026-09-28(화))
SELECT emp_name AS "직원명",
       to_char(hire_date, 'YYYY-MM-DD(DY)') AS "입사일", 
       to_char(hire_date, 'YYYY"년" MM"월" DD"일"(DY)') AS "입사일"
FROM employee;

-- 2. TO_NUMBER
SELECT TO_NUMBER('0123456789');

SELECT '123' + '456';
SELECT '1,000,000' + '500,000';
SELECT TO_NUMBER('1,000,000', '9,999,999') + TO_NUMBER('500,000', '999,999');

-- 3. TO_DATE
-- 숫자 -> 날짜
SELECT TO_DATE(20261201);
SELECT TO_DATE(20261201163345);

ALTER SESSION SET nls_date_format = 'YYYY-MM-DD HH24:MI:SS';
ALTER SESSION SET nls_date_format = 'RR/MM/DD';

SELECT TO_DATE(20261201163345, 'YYYYMMDDHH24MISS');

-- 문자 -> 날짜
SELECT TO_DATE('20261201');
SELECT TO_DATE('20261201 163945', 'YYYYMMDD HH24MISS');
SELECT TO_DATE('20261201163945', 'YYYYMMDDHH24MISS');

-- employee 테이블에서 1998년 1월 1일 이후에 입사한 사원의 사번, 이름, 입사일 조회
SELECT emp_id,
       emp_name,
       hire_date
FROM employee
-- WHERE hire_date > to_date('19980101')
-- WHERE hire_date > to_date('980101', 'RRMMDD')
WHERE hire_date > '980101'
ORDER BY hire_date;

-- 일반 함수
-- 1. NVL
-- employee 테이블에서 직원명, 부서코드를 조회 (단, 부서코드가 NULL이면 "부서없음" 출력)
SELECT emp_name,
       nvl(dept_code, '부서없음')
FROM employee;

-- 2. NVL2
-- employee 테이블에서 보너스를 0.1로 동결하여 직원명, 보너스율, 동결된 보너스율, 보너스가 포함된 연봉 조회
SELECT emp_name AS "직원명",
       nvl(bonus, 0) AS "보너스율",
       nvl2(bonus, 0.1, 0) AS "동결된 보너스율",
       to_char((salary + (salary * nvl2(bonus, 0.1, 0))) * 12, 'FM9,999,999,999') AS "보너스가 포함된 연봉"
FROM employee;

-- 3. DECODE
-- employee 테이블에서 사번, 직원명, 주민번호, 성별(남자, 여자) 조회
SELECT emp_id AS "사번",
       emp_name AS "직원명",
       emp_no AS "주민번호",
       decode(substr(emp_no, 8, 1), 1, '남자', 2, '여자', '잘못된 주민번호입니다.') AS "성별"
FROM employee
ORDER BY "성별";

-- employee 테이블에서 직원명, 직급 코드, 기존 급여, 인상된 급여를 조회
-- 직급 코드가 J7인 사원은 급여를 10% 인상
-- 직급 코드가 J6인 사원은 급여를 15% 인상
-- 직급 코드가 J5인 사원은 급여를 20% 인상
-- 그 외의 직급의 사원은 급여를 5%만 인상
SELECT emp_name AS "직원명", 
       job_code AS "직급 코드",
       to_char(salary, 'FM9,999,999') AS "기존 급여",
       to_char(
           decode(job_code, 'J7', salary * 1.1, 'J6', salary * 1.15, 'J5', salary * 1.2, salary * 1.05),
           'FM9,999,999'
       ) AS "인상된 급여"
FROM employee
ORDER BY job_code DESC;

-- 4. CASE
-- employee 테이블에서 사번, 직원명, 주민번호, 성별(남자, 여자) 조회
SELECT emp_id AS "사번",
       emp_name AS "직원명",
       emp_no AS "주민번호",
       CASE WHEN substr(emp_no, 8, 1) = '1' THEN '남자'
            WHEN substr(emp_no, 8, 1) = '2' THEN '여자'
            ELSE '잘못된 주민번호 입니다.'
       END AS "성별"
FROM employee;

-- employee 테이블에서 직원명, 급여, 급여 등급(1 ~ 4) 조회
-- salary 값이 500만원 초과일 경우 1등급
-- salary 값이 500만원 이하 350만원 초과일 경우 2등급
-- salary 값이 350만원 이하 200만원 초과일 경우 3등급
-- 그 외의 경우 4등급
SELECT emp_name AS "직원명",
       to_char(salary, 'FM9,999,999') AS "급여",
       CASE WHEN salary > 5000000 THEN '1등급'
            WHEN salary > 3500000 THEN '2등급'
            WHEN salary > 2000000 THEN '3등급'
            ELSE '4등급'
       END AS "급여 등급"
FROM EMPLOYEE
ORDER BY salary DESC;