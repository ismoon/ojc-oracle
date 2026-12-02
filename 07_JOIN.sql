-- JOIN
-- 각 사원들의 사번, 직원명, 부서 코드, 부서명을 조회
SELECT emp_id, emp_name, dept_code
FROM employee, department;
WHERE dept_code = dept_id