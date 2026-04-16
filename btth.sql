create database products_prative;
use products_prative;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY, -- Khóa chính, không được trùng
    product_name VARCHAR(100),          -- Tên sản phẩm
    size VARCHAR(10),                   -- Kích cỡ
    price INT CHECK (price >= 0)        -- Ràng buộc: Giá phải lớn hơn hoặc bằng 0
);
INSERT INTO products (product_id, product_name, size, price)
VALUES 
    ('P01', 'Áo sơ mi trắng', 'L', 250000),
    ('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000);

-- 1. giảm giá P02 còn 400.000
UPDATE products
SET price = 400000
WHERE product_id = 'P02';
-- 2. tăng giá toàn bộ sản phẩm lên 10%
UPDATE products
SET price = price + (price * 10 / 100); 
--  lệnh này không có WHERE nên nó sẽ quét và cộng thêm 10% cho mọi sản phẩm
DELETE FROM products
WHERE product_id = 'P03';
-- 1. xem toàn bộ thông tin của tất cả sản phẩm
SELECT * FROM products;
-- 2. in nhãn sản phẩm Chỉ cần Tên và Size, không lấy Mã hay Giá
SELECT product_name, size 
FROM products;
-- 3. tìm các sản phẩm có giá lớn hơn 300.000
SELECT * FROM products 
WHERE price > 300000;