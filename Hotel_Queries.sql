use PlatinumRx;
-- 1. For every user in the system, get the user_id and last booked room_no
SELECT user_id, room_no
FROM (SELECT *,ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) rn FROM bookings) t
WHERE rn = 1;

-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT b.booking_id,SUM(bc.item_quantity * i.item_rate) AS total_bill FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 AND MONTH(b.booking_date) = 11
GROUP BY b.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT bc.bill_id,SUM(bc.item_quantity * i.item_rate) AS bill_amount FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021 AND MONTH(bc.bill_date) = 10
GROUP BY bc.bill_id HAVING bill_amount > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021
WITH item_sales AS (
    SELECT MONTH(b.booking_date) AS month,i.item_name,SUM(bc.item_quantity) AS total_qty FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY month, i.item_name)
SELECT * FROM (SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_max,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_min
        FROM item_sales) t
WHERE rnk_max = 1 OR rnk_min = 1;

-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH monthly_bills AS (
SELECT MONTH(bc.bill_date) AS month,b.user_id,bc.bill_id,SUM(bc.item_quantity * i.item_rate) AS total_bill FROM booking_commercials bc
JOIN bookings b ON bc.booking_id = b.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021
GROUP BY month, b.user_id, bc.bill_id)
SELECT * FROM (SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
        FROM monthly_bills) t
WHERE rnk = 2;
