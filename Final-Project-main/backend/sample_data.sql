-- Sample data for Portfolio Finance Database

USE portfolio_finance;

-- Insert sample users
INSERT INTO users (username, email, password_hash, first_name, last_name) VALUES
('john_doe', 'john@example.com', '$2b$10$hashedpassword1', 'John', 'Doe'),
('jane_smith', 'jane@example.com', '$2b$10$hashedpassword2', 'Jane', 'Smith'),
('mike_wilson', 'mike@example.com', '$2b$10$hashedpassword3', 'Mike', 'Wilson');

-- Insert more assets
INSERT INTO assets (name, symbol, type, current_price, daily_change_percent) VALUES
('Cardano', 'ADA', 'crypto', 0.48000000, 8.91),
('Solana', 'SOL', 'crypto', 98.50000000, -3.45),
('Polkadot', 'DOT', 'crypto', 5.23000000, 3.75),
('Chainlink', 'LINK', 'crypto', 14.85000000, 1.23),
('Microsoft Corp.', 'MSFT', 'stock', 378.85000000, 1.45),
('Google Inc.', 'GOOGL', 'stock', 2875.50000000, -0.67),
('NASDAQ ETF', 'QQQ', 'fund', 385.75000000, 0.89);

-- Insert sample portfolios
INSERT INTO portfolios (user_id, name, total_value, total_gain_loss, total_gain_loss_percent) VALUES
(1, 'Main Portfolio', 45678.90000000, 2345.67000000, 5.42),
(1, 'Crypto Only', 25000.00000000, 1200.50000000, 5.04),
(2, 'Conservative Mix', 78500.00000000, -890.25000000, -1.12),
(3, 'Growth Portfolio', 32100.00000000, 4567.89000000, 16.60);

-- Insert portfolio items for different columns
INSERT INTO portfolio_items (asset_id, amount, avg_purchase_price, column_type) VALUES
-- Portfolio items
(1, 0.25000000, 42500.00000000, 'portfolio'),
(2, 1.50000000, 3100.00000000, 'portfolio'),
(6, 5.00000000, 0.45000000, 'portfolio'),
(7, 15.00000000, 95.00000000, 'portfolio'),
(5, 25.00000000, 405.00000000, 'portfolio'),
-- Watchlist items
(3, 0.00000000, 0.00000000, 'watchlist'),
(4, 0.00000000, 0.00000000, 'watchlist'),
(8, 0.00000000, 0.00000000, 'watchlist'),
(9, 0.00000000, 0.00000000, 'watchlist'),
-- Suggestion items
(10, 0.00000000, 0.00000000, 'suggestions'),
(11, 0.00000000, 0.00000000, 'suggestions'),
(12, 0.00000000, 0.00000000, 'suggestions');

-- Insert asset history data
INSERT INTO asset_history (asset_id, price, recorded_date) VALUES
-- Bitcoin history
(1, 44000.00000000, '2024-01-01'),
(1, 44500.00000000, '2024-01-02'),
(1, 43800.00000000, '2024-01-03'),
(1, 45200.00000000, '2024-01-04'),
(1, 45000.00000000, '2024-01-05'),
-- Ethereum history
(2, 3150.00000000, '2024-01-01'),
(2, 3180.00000000, '2024-01-02'),
(2, 3120.00000000, '2024-01-03'),
(2, 3220.00000000, '2024-01-04'),
(2, 3200.00000000, '2024-01-05'),
-- Apple history
(3, 174.00000000, '2024-01-01'),
(3, 175.20000000, '2024-01-02'),
(3, 173.80000000, '2024-01-03'),
(3, 176.10000000, '2024-01-04'),
(3, 175.50000000, '2024-01-05');

-- Insert portfolio history
INSERT INTO portfolio_history (portfolio_id, total_value, total_gain_loss, total_gain_loss_percent, recorded_date) VALUES
(1, 43000.00000000, 1890.50000000, 4.59, '2024-01-01'),
(1, 44200.00000000, 2100.75000000, 4.99, '2024-01-02'),
(1, 43800.00000000, 1950.25000000, 4.66, '2024-01-03'),
(1, 45100.00000000, 2280.90000000, 5.33, '2024-01-04'),
(1, 45678.90000000, 2345.67000000, 5.42, '2024-01-05'),
(2, 24500.00000000, 1050.25000000, 4.48, '2024-01-01'),
(2, 24800.00000000, 1150.75000000, 4.87, '2024-01-02'),
(2, 25000.00000000, 1200.50000000, 5.04, '2024-01-03');

-- Insert sample transactions
INSERT INTO transactions (portfolio_id, asset_id, transaction_type, quantity, price_per_unit, total_amount, fees) VALUES
(1, 1, 'buy', 0.25000000, 42500.00000000, 10625.00000000, 10.63),
(1, 2, 'buy', 1.50000000, 3100.00000000, 4650.00000000, 4.65),
(1, 6, 'buy', 5.00000000, 0.45000000, 2.25000000, 0.01),
(2, 1, 'buy', 0.15000000, 43000.00000000, 6450.00000000, 6.45),
(2, 7, 'buy', 10.00000000, 96.00000000, 960.00000000, 0.96),
(1, 2, 'sell', 0.20000000, 3200.00000000, 640.00000000, 0.64),
(3, 3, 'buy', 20.00000000, 174.50000000, 3490.00000000, 3.49),
(3, 4, 'buy', 5.00000000, 248.75000000, 1243.75000000, 1.24);