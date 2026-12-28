CREATE TEMP TABLE scored AS
SELECT customer_id, net_lifetime_spend_usd, predicted_churned,
  IF(predicted_churned = 1, probability, 1 - probability) AS churn_probability,
  (SELECT a.feature FROM UNNEST(top_feature_attributions) AS a
   WHERE a.attribution > 0 ORDER BY a.attribution DESC LIMIT 1) AS top_factor
FROM ML.EXPLAIN_PREDICT(
  MODEL auraretail_ds.churn_boosted_tree_v1,
  (SELECT * FROM auraretail_ds.v_customer_churn_features
   WHERE churned = 0 AND net_lifetime_spend_usd >= 1000),
  STRUCT(10 AS top_k_features));

ASSERT (
  SELECT IFNULL(MAX(IF(predicted_churned = 0, churn_probability, NULL)), 0)
      <= IFNULL(MIN(IF(predicted_churned = 1, churn_probability, NULL)), 1)
  FROM scored
) AS 'A predicted stayer ranks above a predicted churner';

SELECT *,
  CASE top_factor
    WHEN 'escalated_tickets' THEN 'Follow up on support issues'
    WHEN 'recency_days' THEN 'Send a win-back offer'
    WHEN 'web_events_90d' THEN 'Send a tailored email'
    ELSE 'Manual account review'
  END AS suggested_action
FROM scored
WHERE predicted_churned = 1
ORDER BY churn_probability DESC
LIMIT 15;
