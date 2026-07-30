-- ==========================================
-- 1. MODULE RBAC & USERS
-- ==========================================
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) UNIQUE,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
    user_id BIGINT REFERENCES users(id),
    role_id INT REFERENCES roles(id),
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE user_addresses (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    address_line VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    district VARCHAR(255) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE
);

-- ==========================================
-- 2. MODULE CATALOG
-- ==========================================
CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    parent_id BIGINT REFERENCES categories(id)
);

CREATE TABLE books (
    id BIGSERIAL PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE,
    title VARCHAR(255) NOT NULL,
    base_price DECIMAL(12,2) NOT NULL CHECK (base_price >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE authors (
    id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL
);

CREATE TABLE book_categories (
    book_id BIGINT REFERENCES books(id),
    category_id BIGINT REFERENCES categories(id),
    PRIMARY KEY (book_id, category_id)
);

CREATE TABLE book_authors (
    book_id BIGINT REFERENCES books(id),
    author_id BIGINT REFERENCES authors(id),
    PRIMARY KEY (book_id, author_id)
);

-- ==========================================
-- 3. MODULE INVENTORY (Cốt lõi xử lý Concurrency)
-- ==========================================
CREATE TABLE inventory (
    book_id BIGINT PRIMARY KEY REFERENCES books(id),
    total_stock INT DEFAULT 0 CHECK (total_stock >= 0),
    available_stock INT DEFAULT 0 CHECK (available_stock >= 0),
    reserved_stock INT DEFAULT 0 CHECK (reserved_stock >= 0),
    version INT DEFAULT 0 -- Bắt buộc cho Optimistic Locking của JPA
);

-- ==========================================
-- 4. MODULE PROMOTIONS
-- ==========================================
CREATE TABLE promotions (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    discount_value DECIMAL(12,2) NOT NULL,
    max_discount_amount DECIMAL(12,2),
    min_order_value DECIMAL(12,2) DEFAULT 0,
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP NOT NULL,
    usage_limit INT NOT NULL,
    used_count INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

-- ==========================================
-- 5. MODULE ORDERS
-- ==========================================
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    promotion_id BIGINT REFERENCES promotions(id),
    status VARCHAR(30) NOT NULL,
    sub_total DECIMAL(12,2) NOT NULL,
    discount_amount DECIMAL(12,2) DEFAULT 0,
    final_total DECIMAL(12,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_id BIGINT REFERENCES orders(id),
    book_id BIGINT REFERENCES books(id),
    quantity INT NOT NULL CHECK (quantity > 0),
    price_at_buy DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (order_id, book_id)
);