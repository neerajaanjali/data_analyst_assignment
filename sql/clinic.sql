create database clinic;
use clinic;
CREATE TABLE clinics (
  cid VARCHAR(50) PRIMARY KEY,
  clinic_name VARCHAR(150),
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(100)
);
CREATE TABLE customer (
  uid VARCHAR(50) PRIMARY KEY,
  name VARCHAR(150),
  mobile VARCHAR(20)
);
CREATE TABLE clinic_sales (
  oid VARCHAR(50) PRIMARY KEY,
  uid VARCHAR(50),
  cid VARCHAR(50),
  amount DECIMAL(12,2),
  datetime DATETIME,
  sales_channel VARCHAR(80),
  FOREIGN KEY (uid) REFERENCES customer(uid),
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);
CREATE TABLE expenses (
  eid VARCHAR(50) PRIMARY KEY,
  cid VARCHAR(50),
  description VARCHAR(255),
  amount DECIMAL(12,2),
  datetime DATETIME,
  FOREIGN KEY (cid) REFERENCES clinics(cid)
);
INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ Clinic', 'Lorem', 'Ipsum', 'Dolor'),
('cnc-0100002', 'ABC Clinic', 'Sit', 'Amet', 'Consect'),
('cnc-0100003', 'PQR Clinic', 'Adipis', 'Elit', 'Ipsum'),
('cnc-0100004', 'LMN Clinic', 'Dolor', 'Sit', 'Amet');
INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '9700000000'),
('bk-09f3e-95hk', 'Jane Doe', '9711111111'),
('bk-09f3e-95hl', 'Alice Smith', '9722222222'),
('bk-09f3e-95hm', 'Bob Johnson', '9733333333');
INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100','cnc-0100001','Medicines',5000,'2021-09-01 08:00:00'),
('exp-0100-00101','cnc-0100002','Staff Salary',7000,'2021-08-01 09:00:00'),
('exp-0100-00102','cnc-0100001','Electricity',2000,'2021-07-01 10:00:00'),
('exp-0100-00103','cnc-0100003','Equipment',10000,'2021-06-01 11:00:00');
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;

SELECT 
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM customer c
JOIN clinic_sales cs ON c.uid = cs.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

SELECT 
    DATE_FORMAT(cs.datetime, '%Y-%m') AS month,
    SUM(cs.amount) AS total_revenue,
    COALESCE(SUM(e.amount), 0) AS total_expense,
    SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit,
    CASE 
        WHEN SUM(cs.amount) - COALESCE(SUM(e.amount), 0) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM clinic_sales cs
LEFT JOIN expenses e 
    ON cs.cid = e.cid AND DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
WHERE YEAR(cs.datetime) = 2021
GROUP BY month
ORDER BY month;


-- Step 1: Calculate profit per clinic per month
SELECT t.month, t.city, t.clinic_name, t.profit
FROM (
    SELECT 
        c.cid,
        c.clinic_name,
        c.city,
        DATE_FORMAT(cs.datetime, '%Y-%m') AS month,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e 
        ON c.cid = e.cid 
        AND DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY c.cid, c.clinic_name, c.city, DATE_FORMAT(cs.datetime, '%Y-%m')
) t
JOIN (
    -- Step 2: Find max profit per city per month
    SELECT city, month, MAX(profit) AS max_profit
    FROM (
        SELECT 
            c.cid,
            c.city,
            DATE_FORMAT(cs.datetime, '%Y-%m') AS month,
            SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit
        FROM clinics c
        JOIN clinic_sales cs ON c.cid = cs.cid
        LEFT JOIN expenses e 
            ON c.cid = e.cid 
            AND DATE_FORMAT(cs.datetime, '%Y-%m') = DATE_FORMAT(e.datetime, '%Y-%m')
        WHERE YEAR(cs.datetime) = 2021
        GROUP BY c.cid, c.city, DATE_FORMAT(cs.datetime, '%Y-%m')
    ) t2
    GROUP BY city, month
) m
ON t.city = m.city AND t.month = m.month AND t.profit = m.max_profit
ORDER BY t.month, t.city;



