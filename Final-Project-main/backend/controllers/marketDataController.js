const MarketData = require('../models/MarketData');

const marketDataController = {
  async getAll(req, res, next) {
    try {
      const marketData = await MarketData.findAll();
      res.json(marketData);
    } catch (error) {
      next(error);
    }
  },

  async getById(req, res, next) {
    try {
      const data = await MarketData.findById(req.params.id);
      if (!data) {
        return res.status(404).json({ error: 'Market data not found' });
      }
      res.json(data);
    } catch (error) {
      next(error);
    }
  },

  async create(req, res, next) {
    try {
      const data = await MarketData.create(req.body);
      res.status(201).json(data);
    } catch (error) {
      next(error);
    }
  },

  async update(req, res, next) {
    try {
      const data = await MarketData.update(req.params.id, req.body);
      if (!data) {
        return res.status(404).json({ error: 'Market data not found' });
      }
      res.json(data);
    } catch (error) {
      next(error);
    }
  }
};

module.exports = marketDataController;