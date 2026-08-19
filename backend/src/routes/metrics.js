const express = require('express');
const router = express.Router();
const metricsController = require('../controllers/metricsController');

router.post('/', metricsController.createMetricEntry);
router.get('/today', metricsController.getTodayMetrics);

module.exports = router;
