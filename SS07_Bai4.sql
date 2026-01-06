DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id    INT PRIMARY KEY,
    name  VARCHAR(255),
    email VARCHAR(255)
);

CREATE TABLE orders (
    id           INT PRIMARY KEY,
    customer_id  INT,
    order_date   DATE,
    total_amount DECIMAL(10,2)
);

-- =====================================================
-- 2. THÊM DỮ LIỆU MẪU (DML)
-- (ít nhất 5 dữ liệu mỗi bảng)
-- =====================================================

-- Bảng customers
INSERT INTO customers (id, name, email) VALUES
(1, 'Nguyen Van A', 'a@gmail.com'),
(2, 'Tran Thi B', 'b@gmail.com'),
(3, 'Le Van C', 'c@gmail.com'),
(4, 'Pham Thi D', 'd@gmail.com'),
(5, 'Hoang Van E', 'e@gmail.com');

-- Bảng orders
INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(101, 1, '2024-08-01', 2000000),
(102, 1, '2024-08-05', 3500000),
(103, 2, '2024-08-02', 1500000),
(104, 3, '2024-08-03', 5000000),
(105, 3, '2024-08-07', 1800000),
(106, 5, '2024-08-06', 4200000);

-- =====================================================
-- 3. TRUY VẤN SUBQUERY TRONG SELECT
-- =====================================================

/*
Yêu cầu:
- Hiển thị tên khách hàng
- Hiển thị số lượng đơn hàng của từng khách
- Sử dụng subquery trong SELECT
- KHÔNG dùng JOIN
- KHÔNG dùng GROUP BY
*/

SELECT
    c.name AS customer_name,
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.customer_id = c.id
    ) AS total_orders
FROM customers c;