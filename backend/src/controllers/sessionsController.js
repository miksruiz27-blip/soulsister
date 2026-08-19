const db = require('../config/db');

// POST /api/sessions
// Record a completed or ongoing session (deep_work, workout, pit_stop)
exports.createSession = async (req, res) => {
  try {
    const {
      user_id,
      session_type,
      title,
      duration_seconds,
      result_status,
      focus_grip_percentage,
      started_at,
      ended_at,
    } = req.body;

    if (!user_id || !session_type || !title || duration_seconds === undefined) {
      return res.status(400).json({
        error: 'user_id, session_type, title, and duration_seconds are required',
      });
    }

    const queryText = `
      INSERT INTO sessions
        (user_id, session_type, title, duration_seconds, result_status, focus_grip_percentage, started_at, ended_at)
      VALUES ($1, $2, $3, $4, $5, $6, $7, $8)
      RETURNING *;
    `;
    const values = [
      user_id,
      session_type,
      title,
      duration_seconds,
      result_status || 'completed',
      focus_grip_percentage !== undefined ? focus_grip_percentage : null,
      started_at || new Date().toISOString(),
      ended_at || new Date().toISOString(),
    ];

    const { rows } = await db.query(queryText, values);
    return res.status(201).json({
      message: 'Session created successfully',
      data: rows[0],
    });
  } catch (error) {
    console.error('Error creating session:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};

// GET /api/sessions/today?user_id=...
// Retrieve today's sessions for a user
exports.getTodaySessions = async (req, res) => {
  try {
    const { user_id } = req.query;

    if (!user_id) {
      return res.status(400).json({ error: 'user_id query parameter is required' });
    }

    const queryText = `
      SELECT * FROM sessions
      WHERE user_id = $1 AND started_at::date = CURRENT_DATE
      ORDER BY started_at DESC;
    `;
    const { rows } = await db.query(queryText, [user_id]);

    return res.status(200).json({
      count: rows.length,
      data: rows,
    });
  } catch (error) {
    console.error('Error fetching today sessions:', error);
    return res.status(500).json({ error: 'Internal server error' });
  }
};
