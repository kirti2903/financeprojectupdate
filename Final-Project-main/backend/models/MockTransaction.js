// Mock transaction model for when database is not available
class MockTransaction {
  static transactions = [];
  static nextId = 1;

  static async findAll() {
    return this.transactions;
  }

  static async create(data) {
    const transaction = {
      id: this.nextId++,
      ...data,
      transaction_date: new Date().toISOString()
    };
    this.transactions.unshift(transaction);
    console.log('Mock transaction created:', transaction);
    return transaction;
  }
}

module.exports = MockTransaction;