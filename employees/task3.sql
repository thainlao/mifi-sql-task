WITH RECURSIVE emp_tree AS (
    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    WHERE e.EmployeeID = 1

    UNION ALL

    SELECT
        e.EmployeeID,
        e.Name,
        e.ManagerID,
        e.DepartmentID,
        e.RoleID
    FROM Employees e
    JOIN emp_tree et ON e.ManagerID = et.EmployeeID
),

sub_tree AS (
    SELECT
        e.EmployeeID,
        COUNT(c.EmployeeID) AS TotalSubordinates
    FROM Employees e
    LEFT JOIN Employees c ON c.ManagerID = e.EmployeeID
    GROUP BY e.EmployeeID
),

projects AS (
    SELECT
        t.AssignedTo AS EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ',') AS ProjectNames,
        STRING_AGG(DISTINCT t.TaskName, ', ') AS TaskNames
    FROM Tasks t
    JOIN Projects p ON p.ProjectID = t.ProjectID
    GROUP BY t.AssignedTo
)

SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pr.ProjectNames,
    pr.TaskNames,
    COALESCE(st.TotalSubordinates, 0) AS TotalSubordinates
FROM emp_tree e
JOIN Roles r ON r.RoleID = e.RoleID
JOIN Departments d ON d.DepartmentID = e.DepartmentID
LEFT JOIN projects pr ON pr.EmployeeID = e.EmployeeID
LEFT JOIN sub_tree st ON st.EmployeeID = e.EmployeeID
WHERE r.RoleName = 'Менеджер'
  AND COALESCE(st.TotalSubordinates, 0) > 0
ORDER BY e.EmployeeID;