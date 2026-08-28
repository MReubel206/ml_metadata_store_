## Churn Prediction

This addition compares model accuracy across two versions of the `churn_training_set` dataset, extending the metadata store from basic run tracking into actual model evaluation.

The query joins three tables — `datasets`, `training_runs`, and `metrics` — to trace a training run back to the dataset version it was trained on, then pull its recorded accuracy. Working through it meant building the JOIN chain one connection at a time: first confirming the dataset existed and pulling its version info, then linking it to `training_runs` via `dataset_id`, then linking `training_runs` to `metrics` via `run_id` to reach the actual accuracy value.

The final query filters for `metric_name = 'accuracy'` and orders the results by dataset version, making it easy to see whether v2 of the training set improved model performance over v1.

**File:** `churn_prediction_v1_vs_v2.sql`
