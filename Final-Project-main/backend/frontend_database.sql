-- Database schema matching frontend requirements

CREATE DATABASE IF NOT EXISTS portfolio_finance_frontend;
USE portfolio_finance_frontend;

-- Drop existing tables
DROP TABLE IF EXISTS portfolio_assets;
DROP TABLE IF EXISTS market_data;
DROP TABLE IF EXISTS chart_data;
DROP TABLE IF EXISTS users;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Market data table (matches mockMarketData structure)
CREATE TABLE market_data (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    symbol VARCHAR(10) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    change24h DECIMAL(8, 4) NOT NULL,
    marketCap BIGINT NOT NULL,
    volume24h BIGINT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Portfolio assets table (matches mockPortfolio structure)
CREATE TABLE portfolio_assets (
    id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    symbol VARCHAR(10) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    change24h DECIMAL(8, 4) NOT NULL,
    marketCap BIGINT NOT NULL,
    volume24h BIGINT NOT NULL,
    holdings DECIMAL(15, 8) DEFAULT 0,
    value DECIMAL(15, 2) DEFAULT 0,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Chart data table (matches mockChartData structure)
CREATE TABLE chart_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    date DATE NOT NULL,
    value DECIMAL(15, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert market data (matches frontend mockMarketData)
INSERT INTO market_data (id, name, symbol, price, change24h, marketCap, volume24h) VALUES
('bitcoin', 'Bitcoin', 'BTC', 43250.00, 2.45, 847000000000, 15600000000),
('ethereum', 'Ethereum', 'ETH', 2650.00, -1.23, 318000000000, 8900000000),
('tether', 'Tether', 'USDT', 1.00, 0.01, 91000000000, 24000000000),
('binancecoin', 'BNB', 'BNB', 315.80, 1.87, 47000000000, 890000000),
('solana', 'Solana', 'SOL', 98.50, -3.45, 42000000000, 1200000000),
('cardano', 'Cardano', 'ADA', 0.48, 8.91, 17000000000, 450000000);

-- Insert portfolio assets (matches frontend mockPortfolio)
INSERT INTO portfolio_assets (id, name, symbol, price, change24h, marketCap, volume24h, holdings, value) VALUES
('bitcoin', 'Bitcoin', 'BTC', 43250.00, 2.45, 847000000000, 15600000000, 0.5, 21625.00),
('ethereum', 'Ethereum', 'ETH', 2650.00, -1.23, 318000000000, 8900000000, 5.2, 13780.00),
('cardano', 'Cardano', 'ADA', 0.48, 8.91, 17000000000, 450000000, 15000, 7200.00),
('solana', 'Solana', 'SOL', 98.50, -3.45, 42000000000, 1200000000, 30, 2955.00);

-- Insert chart data (matches frontend mockChartData)
INSERT INTO chart_data (date, value) VALUES
('2024-01-01', 42000),
('2024-01-02', 43200),
('2024-01-03', 41800),
('2024-01-04', 44500),
('2024-01-05', 45200),
('2024-01-06', 44800),
('2024-01-07', 45678);

-- Insert sample user
INSERT INTO users (username, email) VALUES
('demo_user', 'demo@example.com');