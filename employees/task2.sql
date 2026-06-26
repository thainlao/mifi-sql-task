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

desc_tree AS (
    SELECT EmployeeID, ManagerID
    FROM Employees
    UNION ALL
    SELECT e.EmployeeID, e.ManagerID
    FROM Employees e
    JOIN desc_tree dt ON e.ManagerID = dt.EmployeeID
),

sub_count AS (
    SELECT ManagerID AS EmployeeID, COUNT(*) AS TotalSubordinates
    FROM Employees
    WHERE ManagerID IS NOT NULL
    GROUP BY ManagerID
),

task_count AS (
    SELECT AssignedTo AS EmployeeID, COUNT(*) AS TotalTasks
    FROM Tasks
    GROUP BY AssignedTo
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
    COALESCE(tc.TotalTasks, 0) AS TotalTasks,
    COALESCE(sc.TotalSubordinates, 0) AS TotalSubordinates
FROM emp_tree e
JOIN Departments d ON d.DepartmentID = e.DepartmentID
JOIN Roles r ON r.RoleID = e.RoleID
LEFT JOIN projects pr ON pr.EmployeeID = e.EmployeeID
LEFT JOIN task_count tc ON tc.EmployeeID = e.EmployeeID
LEFT JOIN sub_count sc ON sc.EmployeeID = e.EmployeeID
ORDER BY e.Name;