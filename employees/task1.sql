WITH RECURSIVE emp_tree AS (
    SELECT
        e.EmployeeID,
        e.Name AS EmployeeName,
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

emp_projects AS (
    SELECT
        e.EmployeeID,
        STRING_AGG(DISTINCT p.ProjectName, ',') AS ProjectNames
    FROM emp_tree e
    JOIN Tasks t ON t.AssignedTo = e.EmployeeID
    JOIN Projects p ON p.ProjectID = t.ProjectID
    GROUP BY e.EmployeeID
),

emp_tasks AS (
    SELECT
        e.EmployeeID,
        STRING_AGG(DISTINCT t.TaskName, ', ') AS TaskNames
    FROM emp_tree e
    LEFT JOIN Tasks t ON t.AssignedTo = e.EmployeeID
    GROUP BY e.EmployeeID
)

SELECT
    e.EmployeeID,
    e.EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    ep.ProjectNames,
    et.TaskNames
FROM emp_tree e
JOIN Departments d ON d.DepartmentID = e.DepartmentID
JOIN Roles r ON r.RoleID = e.RoleID
LEFT JOIN emp_projects ep ON ep.EmployeeID = e.EmployeeID
LEFT JOIN emp_tasks et ON et.EmployeeID = e.EmployeeID
ORDER BY e.EmployeeName;