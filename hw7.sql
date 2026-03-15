USE hw3_db;

-- TASK 1
SELECT
    id,
    date,
    YEAR(STR_TO_DATE(date, '%Y-%m-%d')) AS year_part,
    MONTH(STR_TO_DATE(date, '%Y-%m-%d')) AS month_part,
    DAY(STR_TO_DATE(date, '%Y-%m-%d')) AS day_part
FROM orders;

-- TASK 2
SELECT
    id,
    date,
    DATE_ADD(STR_TO_DATE(date, '%Y-%m-%d'), INTERVAL 1 DAY) AS date_plus_1_day
FROM orders;

-- TASK 3
SELECT
    id,
    date,
    UNIX_TIMESTAMP(STR_TO_DATE(date, '%Y-%m-%d')) AS timestamp_seconds
FROM orders;

-- TASK 4
SELECT
    COUNT(*) AS orders_count
FROM orders
WHERE STR_TO_DATE(date, '%Y-%m-%d') BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- TASK 5
SELECT
    id,
    date,
    JSON_OBJECT(
        'id', id,
        'date', date
    ) AS order_json
FROM orders;