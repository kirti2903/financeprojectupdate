const db = require('./config/database');

async function testConnection() {
  try {
    console.log('Testing database connection...');
    const [rows] = await db.execute('SELECT 1 as test');
    console.log('Database connection successful:', rows);
    
    // Test if transactions table exists
    const [tables] = await db.execute("SHOW TABLES LIKE 'transactions'");
    console.log('Transactions table exists:', tables.length > 0);
    
    if (tables.length === 0) {
      console.log('Creating transactions table...');
      await db.execute(`
        CREATE TABLE transactions (
          id INT AUTO_INCREMENT PRIMARY KEY,
          asset_symbol VARCHAR(10) NOT NULL,
          transaction_type ENUM('buy', 'sell') NOT NULL,
          quantity DECIMAL(15, 8) NOT NULL,
          price_per_unit DECIMAL(15, 2) NOT NULL,
          total_amount DECIMAL(15, 2) NOT NULL,
          fees DECIMAL(15, 2) DEFAULT 0,
          transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
      `);
      console.log('Transactions table created successfully');
    }
    
  } catch (error) {
    console.error('Database test failed:', error);
  }
}

testConnection();