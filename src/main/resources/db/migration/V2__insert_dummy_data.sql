-- ==========================================
-- 1. DỮ LIỆU TÀI KHOẢN & PHÂN QUYỀN
-- ==========================================
-- Thêm quyền
INSERT INTO roles (name) VALUES 
('ROLE_ADMIN'), 
('ROLE_CUSTOMER');

-- Thêm User (Mật khẩu gốc là '123456')
INSERT INTO users (email, password_hash, first_name, last_name, phone_number, status) VALUES 
('admin@bookstore.com', '$2a$10$O/ua.XOMkho/mPQEVsoy1.IV0YopQl.WbrTj1sxnSxXjEwVZ9uv6C', 'Admin', 'System', '0999999999', 'ACTIVE'),
('customer@bookstore.com', '$2a$10$3QSAKBK/cTi9LFF7zu1vyO3GaQZZzsFjUqXTG1PdgWvPYpVrGQJTm', 'Customer', 'Nguyen', '0888888888', 'ACTIVE');

-- Gán quyền cho User (Admin mang id 1, Customer mang id 2)
INSERT INTO user_roles (user_id, role_id) VALUES 
(1, 1), 
(2, 2);

-- ==========================================
-- 2. DỮ LIỆU DANH MỤC & TÁC GIẢ
-- ==========================================
-- Thêm danh mục (Lưu ý: Lập trình Backend là con của Công nghệ thông tin)
INSERT INTO categories (name, parent_id) VALUES 
('Công nghệ thông tin', NULL),
('Lập trình Backend', 1),
('Kinh tế', NULL);

-- Thêm tác giả
INSERT INTO authors (full_name) VALUES 
('Robert C. Martin'),
('Joshua Bloch');

-- ==========================================
-- 3. DỮ LIỆU SÁCH & TỒN KHO
-- ==========================================
-- Thêm Sách
INSERT INTO books (isbn, title, base_price, is_active) VALUES 
('978-0132350884', 'Clean Code: A Handbook of Agile Software Craftsmanship', 450000, true),
('978-0134685991', 'Effective Java 3rd Edition', 550000, true);

-- Nối Sách với Danh mục (Thuộc danh mục Lập trình Backend - id: 2)
INSERT INTO book_categories (book_id, category_id) VALUES 
(1, 2), 
(2, 2);

-- Nối Sách với Tác giả
INSERT INTO book_authors (book_id, author_id) VALUES 
(1, 1), 
(2, 2);

-- Khởi tạo tồn kho (Bắt buộc phải có để test mua hàng)
-- Clean Code có 100 cuốn, Effective Java có 50 cuốn
INSERT INTO inventory (book_id, total_stock, available_stock, reserved_stock, version) VALUES 
(1, 100, 100, 0, 0),
(2, 50, 50, 0, 0);

-- ==========================================
-- 4. DỮ LIỆU KHUYẾN MÃI (FLASH SALE)
-- ==========================================
-- Mã SPRINGBOOT2026 giảm 20%, tối đa 50k cho đơn từ 300k, giới hạn 100 lượt dùng
INSERT INTO promotions (code, discount_type, discount_value, max_discount_amount, min_order_value, start_date, end_date, usage_limit) VALUES 
('SPRINGBOOT2026', 'PERCENTAGE', 20, 50000, 300000, '2026-07-01 00:00:00', '2026-12-31 23:59:59', 100);