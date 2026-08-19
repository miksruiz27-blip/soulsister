utterconst { normalizeSleep, normalizeStress } = require('../utils/normalize');

/**
 * Pure calculation engine for Telemetry OS Readiness Score
 * @param {Object} metrics 
 * @param {number} metrics.energy 
 * @param {number} metrics.focus 
 * @param {number} metrics.recovery 
 * @param {number} metrics.sleepHours 
 * @param {number} metrics.stressRaw 
 * @returns {Object} { score, breakdown }
 */
function calculatePerformanceScore({
  energy = 70,
  focus = 70,
  recovery = 70,
  sleepHours = 8,
  stressRaw = 50,
}) {
  const sleep = normalizeSleep(sleepHours);
  const stress = normalizeStress(stressRaw);

  const score =
    energy * 0.25 +
    focus * 0.25 +
    recovery * 0.20 +
    sleep * 0.15 +
    stress * 0.15;

  return {
    score: Math.round(score),
    breakdown: {
      energy: Math.round(energy),
      focus: Math.round(focus),
      recovery: Math.round(recovery),
      sleep,
      stress,
    },
  };
}

module.exports = {
  calculatePerformanceScore,
};
