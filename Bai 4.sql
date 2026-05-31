create schema bai_6;

create table bai_6.orderInfo(
    id serial primary key ,
    customer_id int,
    order_date date,
    total numeric(10,2),
    status varchar
);

INSERT INTO bai_6.orderInfo (customer_id, order_date, total, status)
VALUES
    (1, '2024-10-05', 350000, 'Pending'),
    (2, '2024-10-12', 750000, 'Completed'),
    (3, '2024-09-28', 1200000, 'Processing'),
    (4, '2024-10-20', 550000, 'Completed'),
    (5, '2024-11-01', 900000, 'Cancelled');

SELECT *
FROM bai_6.orderInfo
WHERE total > 500000;

SELECT *
FROM bai_6.orderInfo
WHERE order_date BETWEEN '2024-10-01' AND '2024-10-31';

SELECT *
FROM bai_6.orderInfo
WHERE status <> 'Completed';

SELECT *
FROM bai_6.orderInfo
ORDER BY order_date DESC
LIMIT 2;