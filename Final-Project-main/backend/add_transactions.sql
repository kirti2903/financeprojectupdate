-- Add transactions table to frontend database
USE portfolio_finance_frontend;

CREATE TABLE IF NOT EXISTS transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT DEFAULT 1,
    asset_symbol VARCHAR(10) NOT NULL,
    transaction_type ENUM('buy', 'sell') NOT NULL,
    quantity DECIMAL(15, 8) NOT NULL,
    price_per_unit DECIMAL(15, 2) NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    fees DECIMAL(15, 2) DEFAULT 0,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample transactions
INSERT INTO transactions (asset_symbol, transaction_type, quantity, price_per_unit, total_amount, fees) VALUES
('BTC', 'buy', 0.1, 43250.00, 4325.00, 4.33),
('ETH', 'buy', 2.0, 2650.00, 5300.00, 5.30),
('ADA', 'sell', 1000, 0.48, 480.00, 0.48);