USE HOTEL_QUERIES;

-- 1.For every user in the system, get the user_id and last booked room_no 


SELECT 
    u.user_id,
    u.name,
    b.room_no,
    MAX(b.booking_date) as last_booking_date
FROM users u
LEFT JOIN bookings b ON u.user_id = b.user_id
GROUP BY u.user_id, u.name, b.room_no
ORDER BY u.user_id;

-- 2. Get booking_id and total billing amount of every booking created in November, 2021 

SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01' 
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;


-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000 

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01' 
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021 

SELECT 
    i.item_name,
    SUM(bc.item_quantity) as total_quantity
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 
  AND MONTH(b.booking_date) = 9   
GROUP BY i.item_name
ORDER BY total_quantity DESC
LIMIT 1;  

-- 5. Find the customers with the second highest bill value of each month of year 2021 
SELECT 
    u.user_id,
    u.name,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM bookings b
JOIN users u ON b.user_id = u.user_id
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 
  AND MONTH(b.booking_date) = 9
GROUP BY u.user_id, u.name
ORDER BY bill_amount DESC
LIMIT 1 OFFSET 1;
