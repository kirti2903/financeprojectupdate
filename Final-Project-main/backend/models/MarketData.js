const db = require('../config/database');

class MarketData {
  static async findAll() {
    const [rows] = await db.execute('SELECT * FROM market_data ORDER BY marketCap DESC');
    return rows;
  }

  static async findById(id) {
    const [rows] = await db.execute('SELECT * FROM market_data WHERE id = ?', [id]);
    return rows[0];
  }

  static async create(data) {
    const { id, name, symbol, price, change24h, marketCap, volume24h } = data;
    const [result] = await db.execute(
      'INSERT INTO market_data (id, name, symbol, price, change24h, marketCap, volume24h) VALUES (?, ?, ?, ?, ?, ?, ?)',
      [id, name, symbol, price, change24h, marketCap, volume24h]
    );
    return { id, ...data };
  }

  static async update(id, data) {
    const { name, symbol, price, change24h, marketCap, volume24h } = data;
    await db.execute(
      'UPDATE market_data SET name = ?, symbol = ?, price = ?, change24h = ?, marketCap = ?, volume24h = ? WHERE id = ?',
      [name, symbol, price, change24h, marketCap, volume24h, id]
    );
    return this.findById(id);
  }

  static async delete(id) {
    const [result] = await db.execute('DELETE FROM market_data WHERE id = ?', [id]);
    return result.affectedRows > 0;
  }
}

module.exports = MarketData;