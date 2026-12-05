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

-- Query 2: salário e cargo de cada funcionário, com cidade, país e região.
-- Quem não tem região conhecida fica de fora (filtro do WHERE).
SELECT
    e.EMPLOYEE_ID,
    e.FIRST_NAME || ' ' || e.LAST_NAME AS NOME_FUNCIONARIO,
    j.JOB_TITLE,
    e.SALARY,
    d.DEPARTMENT_NAME,
    l.CITY,
    l.STATE_PROVINCE,
    c.COUNTRY_NAME,
    r.REGION_NAME
FROM HR.EMPLOYEES e
LEFT JOIN HR.JOBS j        ON e.JOB_ID        = j.JOB_ID
LEFT JOIN HR.DEPARTMENTS d ON e.DEPARTMENT_ID = d.DEPARTMENT_ID
LEFT JOIN HR.LOCATIONS   l ON d.LOCATION_ID   = l.LOCATION_ID
LEFT JOIN HR.COUNTRIES   c ON l.COUNTRY_ID    = c.COUNTRY_ID
LEFT JOIN HR.REGIONS     r ON c.REGION_ID     = r.REGION_ID
WHERE r.REGION_NAME IS NOT NULL
ORDER BY r.REGION_NAME, c.COUNTRY_NAME, l.CITY;
