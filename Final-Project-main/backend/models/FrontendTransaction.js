const db = require('../config/database');

class FrontendTransaction {
  static async findAll() {
    try {
      const [rows] = await db.execute('SELECT * FROM transactions ORDER BY transaction_date DESC');
      return rows;
    } catch (error) {
      console.error('Database error in findAll:', error);
      throw error;
    }
  }

  static async create(data) {
    try {
      const { asset_symbol, transaction_type, quantity, price_per_unit, total_amount, fees } = data;
      console.log('Creating transaction with data:', data);
      
      const [result] = await db.execute(
        'INSERT INTO transactions (asset_symbol, transaction_type, quantity, price_per_unit, total_amount, fees) VALUES (?, ?, ?, ?, ?, ?)',
        [asset_symbol, transaction_type, quantity, price_per_unit, total_amount, fees || 0]
      );
      
      console.log('Transaction created with ID:', result.insertId);
      return { id: result.insertId, ...data };
    } catch (error) {
      console.error('Database error in create:', error);
      throw error;
    }
  }
}

module.exports = FrontendTransaction;