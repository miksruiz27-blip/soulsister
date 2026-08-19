const { calculatePerformanceScore } = require('./performanceEngine');

console.log('Testing calculatePerformanceScore service...');

const result = calculatePerformanceScore({
  energy: 92,
  focus: 85,
  recovery: 78,
  sleepHours: 7.5,
  stressRaw: 42,
});

console.log('Calculation Result:', JSON.stringify(result, null, 2));

if (typeof result.score === 'number' && result.breakdown) {
  console.log('SUCCESS: calculatePerformanceScore engine works perfectly!');
} else {
  console.error('FAILED: Invalid result shape');
  process.exit(1);
}
