const express = require('express');
const router = express.Router();
const marketDataController = require('../controllers/marketDataController');

router.get('/', marketDataController.getAll);
router.get('/:id', marketDataController.getById);
router.post('/', marketDataController.create);
router.put('/:id', marketDataController.update);

module.exports = router;