## Churn Prediction

This addition compares model accuracy across two versions of the `churn_training_set` dataset, extending the metadata store from basic run tracking into actual model evaluation.

**v1 vs v2 comparison** (`churn_prediction_v1_vs_v2.sql`)
Joins three tables — `datasets`, `training_runs`, and `metrics` — to trace a training run back to the dataset version it was trained on, then pull its recorded accuracy. Working through it meant building the JOIN chain one connection at a time: first confirming the dataset existed and pulling its version info, then linking it to `training_runs` via `dataset_id`, then linking `training_runs` to `metrics` via `run_id` to reach the actual accuracy value. The final query filters for `metric_name = 'accuracy'` and orders results by version, making it easy to see whether v2 improved on v1.

**Above-average accuracy runs** (`above_average_accuracy_runs.sql`)
Builds on the comparison above with a correlated subquery: for each training run, the inner query recalculates the average accuracy of all runs belonging to that *same* dataset version, and the outer query keeps only the runs that beat their own version's average. This surfaces the standout runs within each version rather than just the raw numbers.

**Files:**
- `churn_prediction_v1_vs_v2.sql`
- `above_average_accuracy_runs.sql`
