-- ORDER BY
-- employee 테이블에서 bonus로 오름차순 정렬
SELECT emp_name, bonus
FROM employee
-- ORDER BY bonus;
-- ORDER BY bonus ASC;
-- ORDER BY bonus NULLS FIRST;
ORDER BY bonus ASC NULLS FIRST;

-- employee 테이블에서 bonus로 내림차순 정렬 (단, bonus의 값이 일치할 경우 salary 가지고 오름차순 정렬)
SELECT emp_name, bonus, salary
FROM employee
-- ORDER BY bonus DESC;
ORDER BY bonus DESC NULLS LAST, salary;

-- employee 테이블에서 연봉별 내림차순으로 정렬된 직원들의 직원명, 연봉 조회
SELECT emp_name AS "직원명", 
       salary * 12 AS "연봉"
FROM employee
-- ORDER BY (salary * 12) DESC;
-- ORDER BY 2 DESC; -- 컬럼 순번 사용
ORDER BY "연봉" DESC; -- 별칭 사용