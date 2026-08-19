const express = require('express');
const router = express.Router();
const sessionsController = require('../controllers/sessionsController');

router.post('/', sessionsController.createSession);
router.get('/today', sessionsController.getTodaySessions);

module.exports = router;
