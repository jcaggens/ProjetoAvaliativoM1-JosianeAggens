-- Query 1: salário de cada funcionário, com departamento e cargo.
-- Quem não tem departamento fica de fora (filtro do WHERE).
SELECT
    e.EMPLOYEE_ID,
    e.FIRST_NAME || ' ' || e.LAST_NAME AS NOME_FUNCIONARIO,
    d.DEPARTMENT_NAME,
    j.JOB_TITLE,
    e.SALARY,
    j.MIN_SALARY,
    j.MAX_SALARY,
    e.HIRE_DATE
FROM HR.EMPLOYEES e
LEFT JOIN HR.DEPARTMENTS d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
LEFT JOIN HR.JOBS j        ON e.JOB_ID        = j.JOB_ID
WHERE e.DEPARTMENT_ID IS NOT NULL
ORDER BY d.DEPARTMENT_NAME, e.SALARY DESC;
