-- ============================================================
-- Churn Prediction Model Comparison (v1 vs v2)
-- ML Metadata Store Project
-- ============================================================
-- Goal: Compare training run accuracy across two versions of the
-- churn_training_set dataset by joining datasets -> training_runs -> metrics.
-- ============================================================

-- Step 1: Find the dataset(s) by name
SELECT dataset_id, version, row_count
FROM datasets
WHERE name = 'churn_training_set';

-- Step 2: Inspect dataset structure and confirm source/version
DESCRIBE datasets;

SELECT name, source, version
FROM datasets
WHERE name = 'churn_training_set';

-- Step 3: Join datasets to training_runs
-- (dataset_id links a dataset to each training run performed on it)
SELECT datasets.dataset_id, training_runs.run_id, training_runs.status
FROM datasets
JOIN training_runs ON datasets.dataset_id = training_runs.dataset_id
WHERE datasets.name = 'churn_training_set';

-- Step 4: Inspect training_runs to find the link into metrics
DESCRIBE training_runs;

-- ============================================================
-- Final Query: v1 vs v2 accuracy comparison
-- ============================================================
-- Joins all three tables to pull the accuracy metric for every
-- training run tied to the churn_training_set dataset, across
-- both dataset versions (v1 and v2).
SELECT
    datasets.version,
    training_runs.run_id,
    training_runs.status,
    metrics.metric_value AS accuracy
FROM datasets
JOIN training_runs ON datasets.dataset_id = training_runs.dataset_id
JOIN metrics ON training_runs.run_id = metrics.run_id
WHERE metrics.metric_name = 'accuracy'
  AND datasets.name = 'churn_training_set'
ORDER BY datasets.version;
