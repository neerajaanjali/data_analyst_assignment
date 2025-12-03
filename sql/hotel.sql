create database hotel;
USE hotel;
create table users (
user_id VARCHAR(30) PRIMARY KEY,
name VARCHAR(50),
phone_number VARCHAR(15),
mail_id VARCHAR(100),
billing_address VARCHAR(255)
);
create table bookings (
booking_id  VARCHAR(30) PRIMARY KEY,
booking_date DATETIME,
room_no  VARCHAR(30),
user_id VARCHAR(50),
FOREIGN KEY (user_id) references users(user_id)
);
create table booking_commercials (
id VARCHAR(30) PRIMARY KEY,
booking_id VARCHAR(30),
bill_id VARCHAR(50),
bill_date DATETIME,
item_id VARCHAR(50),
item_quantity DECIMAL(10,2),
FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);
create table items (
item_id VARCHAR(50),
item_name VARCHAR(50),
item_rate DECIMAL(10,2)
);
ALTER TABLE items
ADD PRIMARY KEY (item_id);
ALTER table booking_commercials 
ADD CONSTRAINT fk_id
FOREIGN KEY (item_id) REFERENCES items(item_id);

INSERT into users (user_id, name, phone_number, mail_id, billing_address)
VALUES 
('u001','John Doe','9700000001','john1@example.com','Street 1, City A'),
('u002','Jane Smith','9700000002','jane2@example.com','Street 2, City A'),
('u003','Alice Johnson','9700000003','alice3@example.com','Street 3, City B'),
('u004','Bob Brown','9700000004','bob4@example.com','Street 4, City B'),
('u005','Charlie Davis','9700000005','charlie5@example.com','Street 5, City C'),
('u006','Emily Evans','9700000006','emily6@example.com','Street 6, City C'),
('u007','Frank Green','9700000007','frank7@example.com','Street 7, City D'),
('u008','Grace Hall','9700000008','grace8@example.com','Street 8, City D'),
('u009','Hannah Lee','9700000009','hannah9@example.com','Street 9, City E'),
('u010','Ian King','9700000010','ian10@example.com','Street 10, City E'),
('u011','Jack Miller','9700000011','jack11@example.com','Street 11, City F'),
('u012','Karen Nelson','9700000012','karen12@example.com','Street 12, City F'),
('u013','Leo Parker','9700000013','leo13@example.com','Street 13, City G'),
('u014','Mia Quinn','9700000014','mia14@example.com','Street 14, City G'),
('u015','Noah Roberts','9700000015','noah15@example.com','Street 15, City H'),
('u016','Olivia Scott','9700000016','olivia16@example.com','Street 16, City H'),
('u017','Paul Turner','9700000017','paul17@example.com','Street 17, City I'),
('u018','Quinn Underwood','9700000018','quinn18@example.com','Street 18, City I'),
('u019','Rachel Vincent','9700000019','rachel19@example.com','Street 19, City J'),
('u020','Sam White','9700000020','sam20@example.com','Street 20, City J'),
('u021','Tina Young','9700000021','tina21@example.com','Street 21, City K'),
('u022','Umar Zane','9700000022','umar22@example.com','Street 22, City K'),
('u023','Vera Adams','9700000023','vera23@example.com','Street 23, City L'),
('u024','Will Baker','9700000024','will24@example.com','Street 24, City L'),
('u025','Xena Carter','9700000025','xena25@example.com','Street 25, City M'),
('u026','Yusuf Daniels','9700000026','yusuf26@example.com','Street 26, City M'),
('u027','Zara Ellis','9700000027','zara27@example.com','Street 27, City N'),
('u028','Aaron Ford','9700000028','aaron28@example.com','Street 28, City N'),
('u029','Bella Gray','9700000029','bella29@example.com','Street 29, City O'),
('u030','Caleb Harris','9700000030','caleb30@example.com','Street 30, City O');
INSERT INTO bookings (booking_id, booking_date, room_no, user_id)
VALUES
('b001','2021-01-05 10:30:00','R101','u001'),
('b002','2021-01-06 12:00:00','R102','u002'),
('b003','2021-01-07 14:15:00','R103','u003'),
('b004','2021-02-01 09:45:00','R104','u004'),
('b005','2021-02-10 16:20:00','R105','u005'),
('b006','2021-03-03 11:00:00','R106','u006'),
('b007','2021-03-15 13:30:00','R107','u007'),
('b008','2021-04-05 17:45:00','R108','u008'),
('b009','2021-04-10 15:00:00','R109','u009'),
('b010','2021-05-12 18:30:00','R110','u010'),
('b011','2021-05-15 12:00:00','R111','u011'),
('b012','2021-06-01 09:15:00','R112','u012'),
('b013','2021-06-07 10:50:00','R113','u013'),
('b014','2021-07-03 14:40:00','R114','u014'),
('b015','2021-07-08 16:00:00','R115','u015'),
('b016','2021-08-05 11:30:00','R116','u016'),
('b017','2021-08-10 13:45:00','R117','u017'),
('b018','2021-09-01 10:10:00','R118','u018'),
('b019','2021-09-05 12:30:00','R119','u019'),
('b020','2021-10-02 09:50:00','R120','u020');
INSERT INTO items (item_id, item_name, item_rate)
VALUES
('i001','Tawa Paratha',18),
('i002','Mix Veg',89),
('i003','Paneer Butter Masala',120),
('i004','Dal Makhani',100),
('i005','Jeera Rice',50),
('i006','Butter Naan',25),
('i007','Chicken Curry',150),
('i008','Fish Fry',180),
('i009','Veg Biryani',130),
('i010','Gulab Jamun',40);
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity)
VALUES
('bc001','b001','bl001','2021-01-05 11:00:00','i001',2),
('bc002','b001','bl001','2021-01-05 11:00:00','i002',1),
('bc003','b002','bl002','2021-01-06 12:30:00','i003',3),
('bc004','b003','bl003','2021-01-07 14:45:00','i001',1),
('bc005','b004','bl004','2021-02-01 10:15:00','i002',2),
('bc006','b005','bl005','2021-02-10 16:50:00','i003',1),
('bc007','b006','bl006','2021-03-03 11:30:00','i001',2),
('bc008','b007','bl007','2021-03-15 14:00:00','i002',1),
('bc009','b008','bl008','2021-04-05 18:00:00','i003',3),
('bc010','b009','bl009','2021-04-10 15:30:00','i001',1);
SELECT u.user_id, b.room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(booking_date)
    FROM bookings
    WHERE user_id = u.user_id
);
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.booking_id;

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date BETWEEN '2021-10-01' AND '2021-10-31'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

SELECT 
    t1.month,
    t1.item_name,
    t1.total_quantity,
    'Most Ordered' AS category
FROM (
    SELECT 
        DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
        i.item_name,
        SUM(bo.item_quantity) AS total_quantity
    FROM bookings b
    JOIN booking_commercials bo ON b.booking_id = bo.booking_id
    JOIN items i ON bo.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY month, i.item_name
) t1
JOIN (
    SELECT 
        month,
        MAX(total_quantity) AS max_qty
    FROM (
        SELECT 
            DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
            SUM(bo.item_quantity) AS total_quantity
        FROM bookings b
        JOIN booking_commercials bo ON b.booking_id = bo.booking_id
        GROUP BY month, bo.item_id
    ) x
    GROUP BY month
) tmax
ON t1.month = tmax.month AND t1.total_quantity = tmax.max_qty
UNION ALL
SELECT 
    t1.month,
    t1.item_name,
    t1.total_quantity,
    'Least Ordered' AS category
FROM (
    SELECT 
        DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
        i.item_name,
        SUM(bo.item_quantity) AS total_quantity
    FROM bookings b
    JOIN booking_commercials bo ON b.booking_id = bo.booking_id
    JOIN items i ON bo.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY month, i.item_name
) t1
JOIN (
    SELECT 
        month,
        MIN(total_quantity) AS min_qty
    FROM (
        SELECT 
            DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
            SUM(bo.item_quantity) AS total_quantity
        FROM bookings b
        JOIN booking_commercials bo ON b.booking_id = bo.booking_id
        GROUP BY month, bo.item_id
    ) y
    GROUP BY month
) tmin
ON t1.month = tmin.month AND t1.total_quantity = tmin.min_qty
ORDER BY month;

--  Calculate total bill per booking
SELECT 
    bt.month,
    u.user_id,
    u.name AS customer_name,
    bt.booking_id,
    bt.total_bill
FROM (
    SELECT 
        DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
        b.booking_id,
        b.user_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY month, b.booking_id

) bt
JOIN (
    SELECT 
        month,
        MAX(total_bill) AS second_highest
    FROM (
        SELECT 
            DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
            b.booking_id,
            SUM(bc.item_quantity * i.item_rate) AS total_bill
        FROM bookings b
        JOIN booking_commercials bc ON b.booking_id = bc.booking_id
        JOIN items i ON bc.item_id = i.item_id
        WHERE YEAR(b.booking_date) = 2021
        GROUP BY month, b.booking_id
    ) x
    WHERE total_bill < (
        SELECT 
            MAX(total_bill)
        FROM (
            SELECT 
                DATE_FORMAT(b.booking_date, '%Y-%m') AS month,
                b.booking_id,
                SUM(bc.item_quantity * i.item_rate) AS total_bill
            FROM bookings b
            JOIN booking_commercials bc ON b.booking_id = bc.booking_id
            JOIN items i ON bc.item_id = i.item_id
            WHERE YEAR(b.booking_date) = 2021
            GROUP BY month, b.booking_id
        ) y
        WHERE y.month = x.month
    )
    GROUP BY month
) sec
ON bt.month = sec.month 
AND bt.total_bill = sec.second_highest
JOIN users u ON u.user_id = bt.user_id
ORDER BY bt.month;


