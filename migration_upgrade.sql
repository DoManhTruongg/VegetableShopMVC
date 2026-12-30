-- =====================================================================
-- Migration Upgrade Script for VegetableShopMVC
-- Safe & non-destructive: preserves all existing data.
-- Compatible with MySQL 8.0+ and Spring Boot Hibernate ddl-auto=update
-- =====================================================================

USE vegetableshop;

-- 1. Add account status to users (default TRUE = active)
ALTER TABLE users
    ADD COLUMN IF NOT EXISTS status BOOLEAN NOT NULL DEFAULT TRUE;

-- 2. Add voucher/discount columns to orders
ALTER TABLE orders
    ADD COLUMN IF NOT EXISTS subtotal DOUBLE NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS discount_amount DOUBLE NOT NULL DEFAULT 0,
    ADD COLUMN IF NOT EXISTS voucher_code VARCHAR(50) NULL,
    ADD COLUMN IF NOT EXISTS voucher_id INT NULL;

-- Backfill subtotal for existing orders where subtotal is 0
UPDATE orders SET subtotal = total WHERE subtotal = 0 AND total > 0;

-- 3. Create news table
CREATE TABLE IF NOT EXISTS news (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NULL,
    summary VARCHAR(1000) NULL,
    content LONGTEXT NOT NULL,
    thumbnail VARCHAR(255) NULL,
    author VARCHAR(120) DEFAULT 'Admin',
    status BOOLEAN NOT NULL DEFAULT TRUE,
    view_count INT NOT NULL DEFAULT 0,
    published_at DATETIME NULL,
    created_at DATETIME NULL,
    updated_at DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Create vouchers table
CREATE TABLE IF NOT EXISTS vouchers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    description VARCHAR(500) NULL,
    discount_type VARCHAR(20) NOT NULL DEFAULT 'PERCENT',
    discount_value DOUBLE NOT NULL,
    min_order_value DOUBLE NOT NULL DEFAULT 0,
    max_discount_amount DOUBLE NULL,
    usage_limit INT NOT NULL DEFAULT 100,
    used_count INT NOT NULL DEFAULT 0,
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    status BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATETIME NULL,
    updated_at DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Create user_vouchers table (Voucher Wallet)
CREATE TABLE IF NOT EXISTS user_vouchers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    voucher_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'SAVED',
    saved_at DATETIME NOT NULL,
    used_at DATETIME NULL,
    order_id INT NULL,
    UNIQUE KEY uk_user_voucher (user_id, voucher_id),
    CONSTRAINT fk_user_vouchers_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_vouchers_voucher FOREIGN KEY (voucher_id) REFERENCES vouchers(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_vouchers_order FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Add foreign key from orders to vouchers (run once if not exists)
-- Note: MySQL 8.0 does not support ADD CONSTRAINT IF NOT EXISTS directly,
-- so execute only if fk_orders_voucher does not already exist:
SET @fk_exists := (
    SELECT COUNT(*)
    FROM information_schema.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE()
      AND TABLE_NAME = 'orders'
      AND CONSTRAINT_NAME = 'fk_orders_voucher'
);
SET @sql_stmt := IF(@fk_exists = 0,
    'ALTER TABLE orders ADD CONSTRAINT fk_orders_voucher FOREIGN KEY (voucher_id) REFERENCES vouchers(id) ON DELETE SET NULL',
    'SELECT 1');
PREPARE stmt FROM @sql_stmt;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 7. Useful indexes for search, filter, and dashboard performance
-- (Hibernate ddl-auto=update will also run smoothly without these)
CREATE INDEX idx_products_name ON products(name);
CREATE INDEX idx_products_status_qty ON products(status, quantity);
CREATE INDEX idx_orders_status_created ON orders(status, created_at);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_news_status_published ON news(status, published_at);
CREATE INDEX idx_vouchers_code_status ON vouchers(code, status);
