INSERT INTO Hotel VALUES
(1, 'Grand Hotel', 'Amsterdam'),
(2, 'Sea View Resort', 'Barcelona'),
(3, 'Mountain Lodge', 'Swiss Alps');

INSERT INTO Room VALUES
(1, 1, 'Single', 120, 1),
(2, 1, 'Double', 200, 2),
(3, 2, 'Suite', 350, 4),
(4, 2, 'Double', 180, 2),
(5, 3, 'Single', 150, 1),
(6, 3, 'Suite', 400, 3);

INSERT INTO Customer VALUES
(1, 'Alice Johnson', 'alice@example.com', '123456789'),
(2, 'Bob Smith', 'bob@example.com', '987654321'),
(3, 'Charlie Brown', 'charlie@example.com', '555555555');

INSERT INTO Booking VALUES
(1, 1, 1, '2023-01-01', '2023-01-05'),
(2, 2, 1, '2023-02-10', '2023-02-15'),
(3, 3, 1, '2023-03-01', '2023-03-07'),

(4, 4, 2, '2023-01-03', '2023-01-06'),
(5, 5, 2, '2023-02-01', '2023-02-04'),

(6, 6, 3, '2023-03-10', '2023-03-20'),
(7, 3, 3, '2023-04-01', '2023-04-05'),
(8, 2, 3, '2023-05-01', '2023-05-03');