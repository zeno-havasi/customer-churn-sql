# Customer Churn – SQL analysis

SQL queries that explore why customers leave, written for the
[IBM Telco Customer Churn](https://www.kaggle.com/datasets/blastchar/telco-customer-churn) dataset.
They complement my Python churn prediction model: SQL answers *who* churns and *where*,
the model predicts *which* customers will churn next.

## Files

| File | Contents |
| --- | --- |
| `schema.sql` | The `customers` table |
| `sample_data.sql` | 12 made-up customers for a quick test |
| `queries.sql` | 7 analysis queries |

## Queries

1. Overall churn rate
2. Churn rate by contract type
3. Churn rate by tenure band
4. Average monthly charges, churned vs. stayed
5. Churn by internet service and payment method
6. Monthly revenue lost to churn
7. Active customers at high risk of churning

## Run it

```bash
sqlite3 churn.db < schema.sql
sqlite3 churn.db < sample_data.sql
sqlite3 -header -column churn.db < queries.sql
```

To use the full dataset, import the Kaggle CSV into the `customers` table
(column names in `schema.sql` are snake_case versions of the CSV headers).

## Note

Practice project, written with the help of an AI assistant while learning SQL.
