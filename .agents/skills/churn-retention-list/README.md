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

## Before and after
Original lab list (likely stayers shown with high values):

![Before](before.png)

Corrected list (also excludes customers who already churned):

![After](after.png)

## Prompt used to start the skill
![Prompt](skill-prompt.png)

## Lab run (synthetic data)
![Row counts](row-counts.png)
![Data audit](data-audit.png)
![Exploratory charts](eda-charts.png)
![Net revenue by region](region-chart.png)

## Models
BigQuery DataFrames (`auto_class_weights` removed to fix an error):

![BigFrames metrics](metrics-bigframes.png)

BigQuery ML:

![BigQuery ML metrics](metrics-bqml.png)
![Feature importance](feature-importance.png)

## 30-day revenue forecast (not tested against held-out days)
![Forecast](forecast.png)
