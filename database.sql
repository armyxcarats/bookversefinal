-- ============================================
-- BOOKVERSE DATABASE
-- ============================================

DROP DATABASE IF EXISTS bookverse1;
CREATE DATABASE bookverse1;
USE bookverse1;

-- ============================================
-- USERS
-- ============================================

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','user') NOT NULL DEFAULT 'user',
    token VARCHAR(512),
    deleted_at DATETIME DEFAULT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================
-- CUSTOMER
-- ============================================

CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    fname VARCHAR(255),
    lname VARCHAR(255),
    addressline VARCHAR(255),
    zipcode VARCHAR(10),
    phone VARCHAR(20),
    image_path VARCHAR(255),

    CONSTRAINT fk_customer_user
    FOREIGN KEY(user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

-- ============================================
-- BOOKS
-- ============================================

CREATE TABLE item (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description_text TEXT,
    author VARCHAR(255),
    publisher VARCHAR(255),
    genre VARCHAR(255),
    cost_price DECIMAL(10,2) NOT NULL,
    sell_price DECIMAL(10,2) NOT NULL,
    on_sale TINYINT(1) NOT NULL DEFAULT 0,
    sale_price DECIMAL(10,2) DEFAULT NULL,
    img_path VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- ============================================
-- STOCK
-- ============================================

CREATE TABLE stock (
    item_id INT PRIMARY KEY,
    quantity INT NOT NULL DEFAULT 0,

    CONSTRAINT fk_stock_item
    FOREIGN KEY(item_id)
    REFERENCES item(item_id)
    ON DELETE CASCADE
);

-- ============================================
-- ITEM IMAGES
-- ============================================

CREATE TABLE item_image (
    item_image_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT NOT NULL,
    file_path VARCHAR(255) NOT NULL,

    CONSTRAINT fk_item_image
    FOREIGN KEY(item_id)
    REFERENCES item(item_id)
    ON DELETE CASCADE
);

-- ============================================
-- REVIEWS
-- ============================================

CREATE TABLE review (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT NOT NULL,
    customer_id INT NOT NULL,
    rating TINYINT NOT NULL,
    review_text TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_rating
        CHECK (rating BETWEEN 1 AND 5),

    CONSTRAINT fk_review_item
        FOREIGN KEY(item_id)
        REFERENCES item(item_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_review_customer
        FOREIGN KEY(customer_id)
        REFERENCES customer(customer_id)
        ON DELETE CASCADE
);

-- ============================================
-- INDEXES
-- ============================================

CREATE INDEX idx_item_title ON item(title);
CREATE INDEX idx_item_genre ON item(genre);
