INSERT INTO Departments VALUES
(1, 'Engineering'),
(2, 'HR'),
(3, 'Sales');

INSERT INTO Roles VALUES
(1, 'CEO'),
(2, 'Manager'),
(3, 'Developer'),
(4, 'HR Specialist'),
(5, 'Sales Rep');

INSERT INTO Employees VALUES
(1, 'John CEO', NULL, 1, 1),

(2, 'Alice Manager', 1, 1, 2),
(3, 'Bob Manager', 1, 2, 2),
(4, 'Carol Manager', 1, 3, 2),

(5, 'Dev A', 2, 1, 3),
(6, 'Dev B', 2, 1, 3),

(7, 'HR A', 3, 2, 4),

(8, 'Sales A', 4, 3, 5),
(9, 'Sales B', 4, 3, 5);

INSERT INTO Projects VALUES
(1, 'Platform Upgrade', 1),
(2, 'Recruitment Drive', 2),
(3, 'Market Expansion', 3);

INSERT INTO Tasks VALUES
(1, 'Build API', 5),
(2, 'Fix Bugs', 6),
(3, 'Hire Engineers', 7),
(4, 'Contact Clients', 8),
(5, 'Prepare Sales Deck', 9);