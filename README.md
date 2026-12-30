# Instacart Market Basket Analysis (MySQL)

## Business question
What do customers reorder and buy together, and how could a grocery app use that to increase orders?

## Dataset
[Instacart Market Basket Analysis (Kaggle)](https://www.kaggle.com/datasets/psparks/instacart-market-basket-analysis). About 3.4 million orders and 1.38 million order items. Product analysis uses the "train" order items (131,209 orders, each a customer's later order), not the much larger "prior" file. The data is not included here.

## Tools
MySQL: multi-table joins, self-join, CTEs, CASE, RANK, window functions and indexes. Built with AI assistance.

## Key findings
- Produce is the largest department (409,087 items). Dairy and eggs has the highest reorder rate (67.5%), ahead of produce (66.5%). Pantry is low at 36.3%.
- The most common pair among the top 100 products is Bag of Organic Bananas with Organic Strawberries (3,074 orders).
- Day 0 afternoon is the busiest slot (303,014 orders). The dataset does not name the weekdays.
- Loyal customers (40+ orders) are 9.1% of users but place 32.5% of orders, about every 6.2 days. Occasional customers are 63.6% of users and place 29.0%.

### Departments
![Department results](department_insights.png)

### Busiest order times
![Busiest order times](busy_times.png)

### Customer segments
![Customer segments](customer_segments.png)

### Most common product pairs
![Most common product pairs](product_pairs.png)

## Recommendations
- Suggest strawberries, avocado or spinach when bananas are added to a basket, and test whether this raises basket size.
- Plan delivery capacity around afternoon peaks.
- Test reminders that encourage occasional customers to order again.

## Limitations
Pairs that are often bought together may simply both be popular; lift would be a useful next step. Customer segment limits were chosen for this analysis. The data has no prices, so revenue is not measured.
