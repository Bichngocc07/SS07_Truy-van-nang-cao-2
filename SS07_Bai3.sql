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
(1, 101, '2024-08-01', 2000000),
(2, 102, '2024-08-02', 3500000),
(3, 103, '2024-08-03', 1500000),
(4, 104, '2024-08-04', 5000000),
(5, 105, '2024-08-05', 4200000),
(6, 106, '2024-08-06', 2800000);

-- =====================================================
-- 3. TRUY VẤN SUBQUERY VỚI AVG
-- =====================================================

/*
Yêu cầu:
- Lấy danh sách đơn hàng có giá trị
  lớn hơn giá trị trung bình của tất cả đơn hàng
- Subquery sử dụng AVG
- KHÔNG dùng JOIN
*/

SELECT *
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);