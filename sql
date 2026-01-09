
2.1
SELECT d.Nombre AS Departamento,
       MIN(e.Salario) AS Minimo,
       MAX(e.Salario) AS Maximo,
       AVG(e.Salario) AS Promedio
FROM Empleados e
JOIN Departamentos d ON e.DepartamentoId = d.Id
GROUP BY d.Nombre;
2.2 
SELECT d.Nombre AS Departamento,
       COUNT(*) AS [No. Empleados]
FROM Empleados e
JOIN Departamentos d ON e.DepartamentoId = d.Id
GROUP BY d.Nombre
HAVING COUNT(*) >= 3;
2.3
SELECT e.Nombre AS Colaborador,
       DATEDIFF(MONTH, e.FechaIngreso, GETDATE()) AS Meses
FROM Empleados e
WHERE DATEDIFF(YEAR, e.FechaIngreso, GETDATE()) >= 1;
2.4
SELECT 
    e.Nombre AS Colaborador,
    d.Nombre AS Departamento,
    CASE WHEN d.Nombre = 'Mercadeo' THEN 1 ELSE 2 END AS Orden
FROM Empleados e
JOIN Departamentos d ON e.DepartamentoId = d.Id
ORDER BY
    CASE WHEN d.Nombre = 'Mercadeo' THEN 1 ELSE 2 END,
    d.Nombre,
    e.Nombre;
2.5
SELECT
    t.Nombre AS Empleado,
    t.Salario,
    t.Departamento
FROM (
    SELECT 
        e.Nombre,
        e.Salario,
        d.Nombre AS Departamento,
        ROW_NUMBER() OVER(PARTITION BY d.Id ORDER BY e.Salario DESC) AS rn
    FROM Empleados e
    JOIN Departamentos d ON e.DepartamentoId = d.Id
) t
WHERE t.rn <= 2
ORDER BY t.Departamento, t.Salario DESC;

2.6
SELECT
    ROW_NUMBER() OVER(PARTITION BY d.Nombre ORDER BY e.Nombre) AS Numero,
    e.Nombre AS Nombre,
    d.Nombre AS Departamento
FROM Empleados e
JOIN Departamentos d ON e.DepartamentoId = d.Id
ORDER BY d.Nombre, Numero;

