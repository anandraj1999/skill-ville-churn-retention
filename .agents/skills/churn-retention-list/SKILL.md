---
name: churn-retention-list
description: Build a correctly ranked retention call list from the BigQuery ML churn model. Use when asked which active customers to contact.
---
1. Check that model auraretail_ds.churn_boosted_tree_v1 exists.
2. Run: bq query --use_legacy_sql=false < .agents/skills/churn-retention-list/retention.sql
3. Report only the rows returned. Stop if the ASSERT fails.
