## ML Metadata Store

**Tech Stack:** MySQL, MySQL Workbench

A relational database designed to track machine learning experiments, models, training runs, hyperparameters, and evaluation metrics — modeled after real-world ML tracking platforms like MLflow and SageMaker.

In a real ML workflow, teams run dozens (or hundreds) of training experiments, each with different algorithms, hyperparameters, and datasets. Without a structured way to track this, it becomes nearly impossible to answer basic questions like "which run produced our best model?" or "did retraining on the newer dataset actually help?" This project builds a schema that answers exactly those kinds of questions using plain SQL.

## Schema

The database consists of 6 tables, structured around a central `training_runs` table that connects models, datasets, hyperparameters, and metrics.

| Table | Purpose |
|---|---|
| `experiments` | Top-level grouping for related model work (e.g., "Customer Churn Prediction") |
| `datasets` | Version-tracked data used for training, enabling comparison across dataset versions |
| `models` | A named model tied to a parent experiment, with its algorithm type |
| `training_runs` | A single execution/attempt of training a model — the central table linking everything together, including status and failure details |
| `hyperparameters` | Key-value pairs logged per run, since different algorithms require different parameters |
| `metrics` | Evaluation results (accuracy, precision, recall) logged per run |

**Relationships:**
- `experiments` → `models` (one experiment can have many models)
- `models` + `datasets` → `training_runs` (each run belongs to one model, trained on one dataset)
- `training_runs` → `hyperparameters` and `training_runs` → `metrics` (each run can have many of each)

## Design Decision: Why Hyperparameters Have Their Own Table

A common alternative design would store hyperparameters as a single JSON column inside `training_runs`. This project intentionally avoids that in favor of a separate `hyperparameters` table, for two reasons:

1. **Different algorithms need different parameters.** A random forest and a neural network don't use the same settings, so trying to fit them all into one column with fixed fields doesn't work well. A separate table lets each run log exactly the parameters it needs, without forcing every row into the same shape.
2. **This matches real-world MLOps platforms.** Tools like MLflow track hyperparameters as individual rows (run_id, key, value) rather than as a blob, precisely so they can be queried, filtered, and compared across runs directly in SQL.

Keeping hyperparameters normalized means queries like *"show me every hyperparameter used across all random forest runs"* are simple JOINs — no JSON parsing required.


## Design Decision: Tracking Failures with `status` and `error_message`

[#design-decision-tracking-failures](#design-decision-tracking-failures)

Every `training_runs` row includes a `status` field (`running`, `completed`, `failed`) and an `error_message` column (nullable `TEXT`). This mirrors how real-world MLOps pipelines handle failure — a run that doesn't succeed still gets logged, not discarded, so the failure itself becomes queryable data.

`error_message` is `TEXT` rather than a fixed-length field because failure causes (out-of-memory errors, timeouts, schema mismatches) vary widely in length and detail, and it's `NULL` by default so successful runs aren't cluttered with an unused field. Capturing *why* a run failed — not just *that* it failed — means the next step can be decided from the data itself instead of re-running blind.

**What a failed run looks like in this schema:**
- `status = 'failed'`
- `error_message` populated with the failure reason
- Downstream `metrics` rows are typically absent, since the run never completed

**Typical next steps in a real pipeline:** check `error_message` to identify the failure type, determine if it's a data issue, code issue, or infra issue, then retry, roll back to the last successful run, or fix and re-run.


## Sample Queries Highlight

The full query set is available in `queries.sql`. A couple worth calling out:

**Best-performing run per experiment**
```sql
SELECT 
    e.name AS experiment_name,
    m.model_name,
    mt.metric_value AS best_accuracy
FROM metrics mt
JOIN training_runs tr ON mt.run_id = tr.run_id
JOIN models m ON tr.model_id = m.model_id
JOIN experiments e ON m.experiment_id = e.experiment_id
WHERE mt.metric_name = 'accuracy'
  AND mt.metric_value = (
      SELECT MAX(mt2.metric_value)
      FROM metrics mt2
      JOIN training_runs tr2 ON mt2.run_id = tr2.run_id
      JOIN models m2 ON tr2.model_id = m2.model_id
      WHERE m2.experiment_id = e.experiment_id
        AND mt2.metric_name = 'accuracy'
  );
```
Uses a correlated subquery to find the top-accuracy run within each experiment — useful for quickly identifying which model to promote to production.


**Failed run tracking**
```sql
SELECT 
    tr.run_id,
    m.model_name,
    tr.status,
    tr.start_time,
    tr.end_time
FROM training_runs tr
JOIN models m ON tr.model_id = m.model_id
WHERE tr.status = 'failed';
```
Training pipelines fail regularly in real ML environments — bad data, memory errors, hyperparameters that don't converge. Tracking failed runs alongside successful ones means gaps in the pipeline get caught instead of going unnoticed.


## ER Diagram

![ER Diagram](er_diagram.png)


## How to Run This Project

1. Clone this repository
2. Open MySQL Workbench and connect to your local MySQL server
3. Run `schema.sql` to create the database and all six tables
4. Run `insert_data.sql` to load the sample data
5. Explore `queries.sql` to see the sample queries in action, or write your own against the schema
