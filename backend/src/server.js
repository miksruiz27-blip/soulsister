const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
require('dotenv').config();

const metricsRoutes = require('./routes/metrics');
const sessionsRoutes = require('./routes/sessions');
const performanceRoutes = require('./routes/performance');

const app = express();
const PORT = process.env.PORT || 3000;

// Security & Middleware
app.use(helmet());
app.use(cors());
app.use(express.json());

// Healthcheck Route
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'online',
    service: 'Telemetry OS API',
    timestamp: new Date().toISOString(),
  });
});

// API Routes
app.use('/api/metrics', metricsRoutes);
app.use('/api/sessions', sessionsRoutes);
app.use('/api/performance', performanceRoutes);

// Root Route
app.get('/', (req, res) => {
  res.status(200).json({
    message: 'Telemetry OS Backend API Server Live',
    docs: {
      health: 'GET /health',
      metrics: ['POST /api/metrics', 'GET /api/metrics/today?user_id=UUID'],
      sessions: ['POST /api/sessions', 'GET /api/sessions/today?user_id=UUID'],
      performance: ['GET /api/performance/today?user_id=UUID', 'POST /api/performance/calculate'],
    },
  });
});

// Start Server
app.listen(PORT, () => {
  console.log(`Telemetry OS Backend API listening on port ${PORT}`);
});
