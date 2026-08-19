const db = require('../config/db');

// POST /api/metrics
// Record a new physiological telemetry entry
exports.createMetricEntry = async (req, res) => {
  try {
    const {
      user_id,
      sleep_hours,
      energy_score,
      focus_score,
      stress_load,
      heart_rate_bpm,
    } = req.body;

    if (!user_id) {
      return res.status(400).json({ error: 'user_id is required' });
    }

    const queryText = `
      INSERT INTO metric_entries 
        (user_id, sleep_hours, energy_score, focus_score, stress_load, heart_rate_bpm, timestamp)
      VALUES ($1, $2, $3, $4, $5, $6, CURRENT_TIMESTAMP)
      RETURNING *;
    `;
    const values = [
      user_id,
      sleep_hours || null,
      energy_score !== undefined ? energy_score : null,
      focus_score !== undefined ? focus_score : null,
      stress_load !== undefined ? stress_load : null,
      heart_rate_bpm || null,
    ];

    const { rows } = await db.query(queryText, values);
    return res.status(201).json({
      message: 'Metric entry created successfully',
      data: rows[0],
    });
  } catch (error) {
    console.error('Error creating metric entry:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};

// GET /api/metrics/today?user_id=...
// Retrieve today's telemetry metric entries for a user
exports.getTodayMetrics = async (req, res) => {
  try {
    const { user_id } = req.query;

    if (!user_id) {
      return res.status(400).json({ error: 'user_id query parameter is required' });
    }

    const queryText = `
      SELECT * FROM metric_entries
      WHERE user_id = $1 AND timestamp::date = CURRENT_DATE
      ORDER BY timestamp DESC;
    `;
    const { rows } = await db.query(queryText, [user_id]);

    return res.status(200).json({
      count: rows.length,
      data: rows,
    });
  } catch (error) {
    console.error('Error fetching today metrics:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};
