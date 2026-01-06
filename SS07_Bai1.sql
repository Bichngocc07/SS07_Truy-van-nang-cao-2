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
-- =====================================================

-- Bảng customers (ít nhất 7 dữ liệu)
INSERT INTO customers (id, name, email) VALUES
(1, 'Nguyen Van A', 'a@gmail.com'),
(2, 'Tran Thi B', 'b@gmail.com'),
(3, 'Le Van C', 'c@gmail.com'),
(4, 'Pham Thi D', 'd@gmail.com'),
(5, 'Hoang Van E', 'e@gmail.com'),
(6, 'Vu Thi F', 'f@gmail.com'),
(7, 'Do Van G', 'g@gmail.com');

-- Bảng orders (ít nhất 7 dữ liệu)
INSERT INTO orders (id, customer_id, order_date, total_amount) VALUES
(101, 1, '2024-08-01', 2000000),
(102, 1, '2024-08-03', 3500000),
(103, 2, '2024-08-02', 1500000),
(104, 3, '2024-08-05', 5000000),
(105, 5, '2024-08-06', 1200000),
(106, 5, '2024-08-07', 1800000),
(107, 8, '2024-08-08', 2200000); -- khách ID 8 không tồn tại trong customers

-- =====================================================
-- 3. TRUY VẤN SUBQUERY TRONG WHERE (KHÔNG DÙNG JOIN)
-- =====================================================

/*
Yêu cầu:
- Lấy danh sách khách hàng đã từng đặt đơn hàng
- Sử dụng subquery trong WHERE
- KHÔNG dùng JOIN
*/

SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
);