# Churn retention list

## The problem
`ML.EXPLAIN_PREDICT` returns the probability of the predicted class. The lab's list showed it as churn probability, so customers predicted to stay appeared with values up to 0.85.

## The fix
    IF(predicted_churned = 1, probability, 1 - probability)

The script also keeps only active customers with spend of $1,000 or more, and checks the ranking.

## My results (synthetic data)
Top 15 churn probabilities ranged from 0.51 to 0.68. Strongest positive factor: recency (7), escalated tickets (6), web activity (2).

## Limits
Suggested actions are hand-written rules. Factors explain the model, not causes. Scored customers may have been used in training.
