-- Complete Database Setup for Portfolio Finance

-- Create and use database
CREATE DATABASE IF NOT EXISTS portfolio_finance;
USE portfolio_finance;

-- Drop existing tables if they exist (in correct order due to foreign keys)
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS portfolio_history;
DROP TABLE IF EXISTS asset_history;
DROP TABLE IF EXISTS portfolio_items;
DROP TABLE IF EXISTS portfolios;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS users;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Assets table
CREATE TABLE assets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    symbol VARCHAR(20) NOT NULL UNIQUE,
    type ENUM('crypto', 'stock', 'fund') NOT NULL,
    current_price DECIMAL(15, 8) NOT NULL,
    daily_change_percent DECIMAL(8, 4) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Portfolios table
CREATE TABLE portfolios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    name VARCHAR(255) NOT NULL,
    total_value DECIMAL(15, 8) DEFAULT 0,
    total_gain_loss DECIMAL(15, 8) DEFAULT 0,
    total_gain_loss_percent DECIMAL(8, 4) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Portfolio items table
CREATE TABLE portfolio_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT NOT NULL,
    amount DECIMAL(15, 8) DEFAULT 0,
    avg_purchase_price DECIMAL(15, 8) DEFAULT 0,
    column_type ENUM('portfolio', 'watchlist', 'suggestions') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (asset_id) REFERENCES assets(id) ON DELETE CASCADE
);

-- Asset history table
CREATE TABLE asset_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT NOT NULL,
    price DECIMAL(15, 8) NOT NULL,
    recorded_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (asset_id) REFERENCES assets(id) ON DELETE CASCADE,
    UNIQUE KEY unique_asset_date (asset_id, recorded_date)
);

-- Portfolio history table
CREATE TABLE portfolio_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT NOT NULL,
    total_value DECIMAL(15, 8) NOT NULL,
    total_gain_loss DECIMAL(15, 8) DEFAULT 0,
    total_gain_loss_percent DECIMAL(8, 4) DEFAULT 0,
    recorded_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (portfolio_id) REFERENCES portfolios(id) ON DELETE CASCADE,
    UNIQUE KEY unique_portfolio_date (portfolio_id, recorded_date)
);

-- Transactions table
CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    asset_id INT NOT NULL,
    transaction_type ENUM('buy', 'sell') NOT NULL,
    quantity DECIMAL(15, 8) NOT NULL,
    price_per_unit DECIMAL(15, 8) NOT NULL,
    total_amount DECIMAL(15, 8) NOT NULL,
    fees DECIMAL(15, 8) DEFAULT 0,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (portfolio_id) REFERENCES portfolios(id) ON DELETE SET NULL,
    FOREIGN KEY (asset_id) REFERENCES assets(id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO users (username, email, password_hash, first_name, last_name) VALUES
('john_doe', 'john@example.com', '$2b$10$hashedpassword1', 'John', 'Doe'),
('jane_smith', 'jane@example.com', '$2b$10$hashedpassword2', 'Jane', 'Smith'),
('mike_wilson', 'mike@example.com', '$2b$10$hashedpassword3', 'Mike', 'Wilson');

INSERT INTO assets (name, symbol, type, current_price, daily_change_percent) VALUES
('Bitcoin', 'BTC', 'crypto', 45000.00000000, 2.5),
('Ethereum', 'ETH', 'crypto', 3200.00000000, -1.2),
('Apple Inc.', 'AAPL', 'stock', 175.50000000, 0.8),
('Tesla Inc.', 'TSLA', 'stock', 250.75000000, -2.1),
('S&P 500 ETF', 'SPY', 'fund', 420.25000000, 0.3),
('Cardano', 'ADA', 'crypto', 0.48000000, 8.91),
('Solana', 'SOL', 'crypto', 98.50000000, -3.45),
('Polkadot', 'DOT', 'crypto', 5.23000000, 3.75),
('Chainlink', 'LINK', 'crypto', 14.85000000, 1.23),
('Microsoft Corp.', 'MSFT', 'stock', 378.85000000, 1.45);

INSERT INTO portfolios (user_id, name, total_value, total_gain_loss, total_gain_loss_percent) VALUES
(1, 'Main Portfolio', 45678.90000000, 2345.67000000, 5.42),
(1, 'Crypto Only', 25000.00000000, 1200.50000000, 5.04),
(2, 'Conservative Mix', 78500.00000000, -890.25000000, -1.12);

INSERT INTO portfolio_items (asset_id, amount, avg_purchase_price, column_type) VALUES
(1, 0.5, 42000.00000000, 'portfolio'),
(2, 2.0, 3000.00000000, 'portfolio'),
(6, 15000, 0.35000000, 'portfolio'),
(7, 30, 95.00000000, 'portfolio'),
(3, 0.0, 0.00000000, 'watchlist'),
(4, 0.0, 0.00000000, 'watchlist'),
(8, 0.0, 0.00000000, 'suggestions'),
(9, 0.0, 0.00000000, 'suggestions');

INSERT INTO asset_history (asset_id, price, recorded_date) VALUES
(1, 44000.00000000, '2024-01-01'),
(1, 44500.00000000, '2024-01-02'),
(1, 45000.00000000, '2024-01-03'),
(2, 3150.00000000, '2024-01-01'),
(2, 3180.00000000, '2024-01-02'),
(2, 3200.00000000, '2024-01-03');

INSERT INTO portfolio_history (portfolio_id, total_value, total_gain_loss, total_gain_loss_percent, recorded_date) VALUES
(1, 43000.00000000, 1890.50000000, 4.59, '2024-01-01'),
(1, 44200.00000000, 2100.75000000, 4.99, '2024-01-02'),
(1, 45678.90000000, 2345.67000000, 5.42, '2024-01-03');

INSERT INTO transactions (portfolio_id, asset_id, transaction_type, quantity, price_per_unit, total_amount, fees) VALUES
(1, 1, 'buy', 0.25000000, 42500.00000000, 10625.00000000, 10.63),
(1, 2, 'buy', 1.50000000, 3100.00000000, 4650.00000000, 4.65),
(1, 6, 'buy', 5000.00000000, 0.35000000, 1750.00000000, 1.75),
(2, 1, 'buy', 0.15000000, 43000.00000000, 6450.00000000, 6.45),
(1, 2, 'sell', 0.20000000, 3200.00000000, 640.00000000, 0.64);