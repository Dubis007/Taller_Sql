-- ============================================================
-- TALLER PRÁCTICO: CONSULTAS SQL (NIVELES 3 A 6)
-- Motor: MySQL 8.x
-- Base de datos: EmpresaDB (Departamento y Empleado)
-- Estudiante: Duban Bernal
-- ============================================================

USE EmpresaDB;

-- ============================================================
-- NIVEL 3. FUNCIONES DE AGREGACIÓN
-- ============================================================

-- Ejercicio 1: Calcular el salario promedio de todos los empleados.
SELECT ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado;

-- Ejercicio 2: Obtener el salario más alto y el salario más bajo de la empresa.
SELECT
    MAX(Salario) AS SalarioMaximo,
    MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- Ejercicio 3: Contar el número total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- Ejercicio 4: Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS SumaTotalSalarios
FROM Empleado;

-- Ejercicio 5: Determinar la edad promedio de los empleados.
SELECT ROUND(AVG(Edad), 2) AS EdadPromedio
FROM Empleado;

-- ============================================================
-- NIVEL 4. AGRUPAMIENTO - GROUP BY Y HAVING
-- ============================================================

-- Ejercicio 6: Determinar cuántos empleados tiene cada departamento.
SELECT
    DeptID,
    COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- Ejercicio 7: Calcular el salario promedio de cada departamento.
SELECT
    DeptID,
    ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- Ejercicio 8: Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT
    DeptID,
    COUNT(*) AS CantidadEmpleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3
ORDER BY DeptID;

-- Ejercicio 9: Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT
    DeptID,
    ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000
ORDER BY SalarioPromedio DESC;

-- Ejercicio 10: Identificar el salario máximo registrado en cada departamento.
SELECT
    DeptID,
    MAX(Salario) AS SalarioMaximo
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- ============================================================
-- NIVEL 5. CONSULTAS CON RELACIONES - JOIN
-- ============================================================

-- Ejercicio 11: Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto, e.Apellido, e.Nombre;

-- Ejercicio 12: Consultar los empleados que pertenecen al departamento de Tecnología.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Edad,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia'
ORDER BY e.EmpID;

-- Ejercicio 13: Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY CantidadEmpleados DESC, d.NombreDepto;

-- Ejercicio 14: Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento,
    d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%'
ORDER BY d.Ubicacion, e.Apellido;

-- Ejercicio 15: Mostrar el nombre del departamento, el nombre completo del empleado y su salario,
-- ordenando los resultados por departamento y salario de mayor a menor.
SELECT
    d.NombreDepto AS Departamento,
    CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
    e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- ============================================================
-- NIVEL 6. SUBCONSULTAS
-- ============================================================

-- Ejercicio 16: Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT
    EmpID,
    Nombre,
    Apellido,
    Salario
FROM Empleado
WHERE Salario > (
    SELECT AVG(Salario)
    FROM Empleado
)
ORDER BY Salario DESC;

-- Ejercicio 17: Identificar los empleados que reciben el salario más alto de toda la empresa.
SELECT
    EmpID,
    Nombre,
    Apellido,
    Salario
FROM Empleado
WHERE Salario = (
    SELECT MAX(Salario)
    FROM Empleado
);

-- Ejercicio 18: Consultar los empleados cuyo salario sea superior al salario promedio de su respectivo departamento.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento,
    e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
)
ORDER BY d.NombreDepto, e.Salario DESC;

-- Ejercicio 19: Identificar el departamento que tiene el mayor número de empleados.
SELECT
    d.DeptID,
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(TotalPorDepto)
    FROM (
        SELECT COUNT(EmpID) AS TotalPorDepto
        FROM Empleado
        GROUP BY DeptID
    ) AS SubConteo
)
ORDER BY d.DeptID;
