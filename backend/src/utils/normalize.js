/**
 * Normalizes physiological sleep hours to a 0-100 scale (8h = 100)
 * @param {number} hours 
 * @returns {number} 0-100 score
 */
function normalizeSleep(hours) {
  if (hours === undefined || hours === null || isNaN(hours)) {
    return 100; // Default to 8h (100) if not provided
  }
  return Math.min(100, Math.max(0, Math.round((hours / 8.0) * 100)));
}

/**
 * Normalizes stress (high stress is bad, so inverted: 100 - stressRaw)
 * @param {number} stressRaw 
 * @returns {number} 0-100 score
 */
function normalizeStress(stressRaw) {
  if (stressRaw === undefined || stressRaw === null || isNaN(stressRaw)) {
    return 50; // Default reasonable fallback if missing
  }
  return Math.min(100, Math.max(0, 100 - stressRaw));
}

module.exports = {
  normalizeSleep,
  normalizeStress,
};
