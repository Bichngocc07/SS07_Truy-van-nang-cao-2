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
(104, 2, '2024-08-06', 2500000),
(105, 3, '2024-08-03', 5000000),
(106, 3, '2024-08-07', 1800000),
(107, 4, '2024-08-04', 1200000),
(108, 5, '2024-08-08', 4200000);

-- =====================================================
-- 3. TRUY VẤN LỒNG NHIỀU CẤP (SUBQUERY ≥ 2 CẤP)
-- =====================================================

/*
Yêu cầu:
- Tìm khách hàng có tổng số tiền mua hàng lớn nhất
- Dùng ít nhất 2 cấp subquery
- Dùng SUM và MAX
- KHÔNG dùng JOIN
*/

SELECT *
FROM customers
WHERE id = (
    -- CẤP 3: Lấy customer_id có tổng chi tiêu lớn nhất
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(total_amount) = (
        -- CẤP 2: Lấy giá trị tổng chi tiêu lớn nhất
        SELECT MAX(total_spent)
        FROM (
            -- CẤP 1: Tính tổng chi tiêu của từng khách
            SELECT SUM(total_amount) AS total_spent
            FROM orders
            GROUP BY customer_id
        ) t
    )
);
