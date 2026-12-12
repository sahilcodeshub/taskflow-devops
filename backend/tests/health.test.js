const test = require('node:test');
const assert = require('node:assert/strict');
const Task = require('../src/models/Task');

test('Task model requires a title', () => {
  const task = new Task({});
  const validationError = task.validateSync();
  assert.ok(validationError.errors.title, 'Expected validation error for missing title');
});

test('Task model defaults status to Pending and rejects invalid status', () => {
  const validTask = new Task({ title: 'CI/CD Pipeline Test' });
  assert.equal(validTask.status, 'Pending');
  assert.equal(validTask.validateSync(), undefined);

  const invalidTask = new Task({ title: 'Bad Status Task', status: 'Archived' });
  const err = invalidTask.validateSync();
  assert.ok(err.errors.status, 'Expected validation error for invalid status');
});