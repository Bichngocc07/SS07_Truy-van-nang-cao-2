DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id           INT PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount DECIMAL(10,2)
);

-- =====================================================
-- 2. THÊM DỮ LIỆU MẪU (DML)
-- (ít nhất 5 dữ liệu)
-- =====================================================

INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(1, 1, '2024-08-01', 2000000),
(2, 1, '2024-08-05', 3000000),
(3, 2, '2024-08-02', 1500000),
(4, 2, '2024-08-06', 2500000),
(5, 3, '2024-08-03', 5000000),
(6, 3, '2024-08-07', 4000000),
(7, 4, '2024-08-04', 1200000),
(8, 5, '2024-08-08', 4200000);

-- =====================================================
-- 3. TRUY VẤN SUBQUERY KẾT HỢP HAVING
-- =====================================================

/*
Yêu cầu:
- Tính tổng tiền mua của từng khách hàng
- Lấy các khách có tổng tiền > tổng tiền trung bình của tất cả khách
- Subquery dùng AVG
- Truy vấn chính dùng GROUP BY + HAVING
- KHÔNG dùng JOIN
*/

SELECT
    customer_id,
    SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) t
);
