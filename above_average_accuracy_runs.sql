-- ============================================================
-- Above-Average Accuracy Runs (Correlated Subquery)
-- ML Metadata Store Project
-- ============================================================
-- Goal: Identify training runs whose accuracy beats the average
-- accuracy of all runs for that SAME dataset version.
-- This is a correlated subquery: the inner query re-runs for
-- every row of the outer query, using that row's version to
-- filter which runs it averages.
-- ============================================================

SELECT
    datasets.version,
    training_runs.run_id,
    metrics.metric_value AS accuracy
FROM datasets
JOIN training_runs ON datasets.dataset_id = training_runs.dataset_id
JOIN metrics ON training_runs.run_id = metrics.run_id
WHERE metrics.metric_name = 'accuracy'
  AND datasets.name = 'churn_training_set'
  AND metrics.metric_value > (
      -- Correlated subquery: average accuracy for THIS SAME version
      SELECT AVG(m2.metric_value)
      FROM datasets d2
      JOIN training_runs tr2 ON d2.dataset_id = tr2.dataset_id
      JOIN metrics m2 ON tr2.run_id = m2.run_id
      WHERE m2.metric_name = 'accuracy'
        AND d2.name = 'churn_training_set'
        AND d2.version = datasets.version   -- correlation to outer query
  )
ORDER BY datasets.version, accuracy DESC;
