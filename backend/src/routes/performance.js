const express = require('express');
const router = express.Router();
const performanceController = require('../controllers/performanceController');

router.get('/today', performanceController.getTodayPerformance);
router.post('/calculate', performanceController.calculateTodayPerformance);

module.exports = router;
