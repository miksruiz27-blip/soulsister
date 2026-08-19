const db = require('../config/db');
const { calculatePerformanceScore } = require('../services/performanceEngine');

// GET /api/performance/today?user_id=...
// Calculates or fetches today's performance score based on today's metric entries
exports.getTodayPerformance = async (req, res) => {
  try {
    const { user_id } = req.query;

    if (!user_id) {
      return res.status(400).json({ error: 'user_id query parameter is required' });
    }

    // 1. Query today's latest metric entry from database
    const entryQuery = `
      SELECT * FROM metric_entries 
      WHERE user_id = $1 AND timestamp::date = CURRENT_DATE
      ORDER BY timestamp DESC
      LIMIT 1;
    `;
    const { rows: entries } = await db.query(entryQuery, [user_id]);

    if (!entries || entries.length === 0) {
      return res.status(200).json({
        score: null,
        message: 'No hay datos capturados hoy',
      });
    }

    const latestEntry = entries[0];

    // 2. Compute performance score via pure service function
    const { score, breakdown } = calculatePerformanceScore({
      energy: latestEntry.energy_score !== null ? latestEntry.energy_score : 70,
      focus: latestEntry.focus_score !== null ? latestEntry.focus_score : 70,
      recovery: 78, // Default recovery metric until sensor integration
      sleepHours: latestEntry.sleep_hours !== null ? parseFloat(latestEntry.sleep_hours) : 8,
      stressRaw: latestEntry.stress_load !== null ? latestEntry.stress_load : 50,
    });

    const todayDate = new Date().toISOString().split('T')[0];

    // 3. Upsert calculated score into performance_scores table
    const saveQuery = `
      INSERT INTO performance_scores (user_id, calculated_score, breakdown, score_date, calculated_at)
      VALUES ($1, $2, $3, $4, CURRENT_TIMESTAMP)
      ON CONFLICT (user_id, score_date)
      DO UPDATE SET
        calculated_score = EXCLUDED.calculated_score,
        breakdown = EXCLUDED.breakdown,
        calculated_at = CURRENT_TIMESTAMP
      RETURNING *;
    `;
    await db.query(saveQuery, [user_id, score, JSON.stringify(breakdown), todayDate]);

    return res.status(200).json({
      score,
      breakdown,
      score_date: todayDate,
      calculated_at: new Date().toISOString(),
    });
  } catch (error) {
    console.error('Error in getTodayPerformance:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};

// POST /api/performance/calculate
// Manual trigger endpoint for testing score calculation
exports.calculateTodayPerformance = async (req, res) => {
  try {
    const { user_id, energy, focus, recovery, sleepHours, stressRaw } = req.body;

    if (!user_id) {
      return res.status(400).json({ error: 'user_id is required' });
    }

    const { score, breakdown } = calculatePerformanceScore({
      energy,
      focus,
      recovery,
      sleepHours,
      stressRaw,
    });

    const todayDate = new Date().toISOString().split('T')[0];

    const saveQuery = `
      INSERT INTO performance_scores (user_id, calculated_score, breakdown, score_date, calculated_at)
      VALUES ($1, $2, $3, $4, CURRENT_TIMESTAMP)
      ON CONFLICT (user_id, score_date)
      DO UPDATE SET
        calculated_score = EXCLUDED.calculated_score,
        breakdown = EXCLUDED.breakdown,
        calculated_at = CURRENT_TIMESTAMP
      RETURNING *;
    `;
    const { rows } = await db.query(saveQuery, [user_id, score, JSON.stringify(breakdown), todayDate]);

    return res.status(200).json({
      message: 'Performance score calculated successfully',
      score,
      breakdown,
      data: rows[0],
    });
  } catch (error) {
    console.error('Error calculating performance:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};
