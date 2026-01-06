DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id    INT PRIMARY KEY,
    name  VARCHAR(255),
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id   INT,
    product_id INT,
    quantity   INT
);

-- =====================================================
-- 2. THÊM DỮ LIỆU MẪU (DML)
-- =====================================================

-- Bảng products
INSERT INTO products (id, name, price) VALUES
(1, 'Laptop Dell', 15000000),
(2, 'Chuột Logitech', 500000),
(3, 'Bàn phím cơ', 1800000),
(4, 'Tai nghe Bluetooth', 1200000),
(5, 'Màn hình Samsung', 3500000),
(6, 'Webcam HD', 2500000),
(7, 'USB 64GB', 300000);

-- Bảng order_items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),
(102, 1, 2),
(103, 3, 1),
(104, 5, 1),
(105, 3, 2),
(106, 2, 5),
(107, 8, 1); -- product_id 8 không tồn tại trong products

-- =====================================================
-- 3. TRUY VẤN SUBQUERY TRẢ VỀ NHIỀU DÒNG
-- =====================================================

/*
Yêu cầu:
- Lấy danh sách sản phẩm đã từng được bán
- Subquery lấy product_id từ bảng order_items
- Sử dụng IN
- KHÔNG dùng JOIN
*/

SELECT *
FROM products
WHERE id IN (
    SELECT product_id
    FROM order_items
);