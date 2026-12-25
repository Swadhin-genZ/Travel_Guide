-- Travel Guide: database schema (MySQL 8 / MariaDB 10+)
-- Import this file first, then sample_data.sql if you want demo accounts and posts.

CREATE DATABASE IF NOT EXISTS travel_guide CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE travel_guide;

CREATE TABLE users (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(100) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    password_hash   VARCHAR(255) NOT NULL,
    role            ENUM('admin','scout','user') NOT NULL DEFAULT 'user',
    is_verified     TINYINT(1) NOT NULL DEFAULT 0,
    profile_picture VARCHAR(255) NULL,
    remember_token  VARCHAR(255) NULL,
    created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE posts (
    id                 INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    scout_id           INT UNSIGNED NOT NULL,
    title              VARCHAR(200) NOT NULL,
    short_history      TEXT NOT NULL,
    country            VARCHAR(100) NOT NULL,
    genre              ENUM('beach','mountain','city','historical','other') NOT NULL,
    cost_level         ENUM('low','medium','high') NOT NULL,
    travel_medium_info TEXT NULL,
    image_path         VARCHAR(255) NULL,
    status             ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
    created_at         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_posts_scout FOREIGN KEY (scout_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE post_requests (
    id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    scout_id         INT UNSIGNED NOT NULL,
    original_post_id INT UNSIGNED NULL,
    post_data        LONGTEXT NOT NULL,
    image_path       VARCHAR(255) NULL,
    status           ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
    reject_reason    VARCHAR(500) NULL,
    requested_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_post_requests_scout FOREIGN KEY (scout_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_post_requests_original_post FOREIGN KEY (original_post_id) REFERENCES posts(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE wishlist (
    id       INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id  INT UNSIGNED NOT NULL,
    post_id  INT UNSIGNED NOT NULL,
    added_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_wishlist_user_post (user_id, post_id),
    CONSTRAINT fk_wishlist_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_wishlist_post FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE comments (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    post_id    INT UNSIGNED NOT NULL,
    user_id    INT UNSIGNED NOT NULL,
    content    TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_post FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    CONSTRAINT fk_comments_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE cost_estimates (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    post_id      INT UNSIGNED NOT NULL UNIQUE,
    base_cost    DECIMAL(10,2) NOT NULL,
    currency     VARCHAR(10) NOT NULL DEFAULT 'USD',
    last_updated TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cost_estimates_post FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
) ENGINE=InnoDB;
