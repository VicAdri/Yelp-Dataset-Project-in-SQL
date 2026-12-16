# ⭐ Yelp Dataset Project in SQL

**SQL (SQLite) · Data profiling · Coursera capstone (UC Davis *SQL for Data Science*)**

Profiling a 10-table Yelp sample (10,000 rows per table) and using SQL to answer business questions: which cities and users dominate the data, whether reviewers with more reviews have more fans, how open and closed businesses differ, and how to prepare a dataset for review sentiment analysis.

📜 [Part 1 SQL: profiling](sql/part1_profiling.sql) · 📜 [Part 2 SQL: analysis](sql/part2_analysis.sql) · 📄 [Original submission with outputs](submission/yelp_peer_graded_assignment.txt) · 📝 [Findings report](reports/findings.md)

---

## Business questions

1. How complete is each table, and how do the tables link together?
2. Where are the businesses, and who are the most active and most followed users?
3. Do users who write more reviews have more fans?
4. Do highly rated (4–5★) and poorly rated (2–3★) Toronto restaurants differ?
5. How do open businesses differ from closed ones?
6. What data is needed for a review sentiment analysis?

## Key insights

**1. The sample is uneven across tables.** Every table has 10,000 rows, but most cover only part of the 10,000 businesses: photos reference 6,493 businesses, hours 1,562, check-ins only 493, and the friend table only 11 users. Any join to these tables drops most businesses, which shapes what the data can answer.

![Table coverage](images/table_coverage.png)

**2. Three cities hold a third of the businesses.** Las Vegas (1,561), Phoenix (1,001) and Toronto (985) lead the sample.

![Businesses by city](images/businesses_by_city.png)

**3. More reviews barely means more fans.** Among the top 25 reviewers the correlation is weak (r = 0.29): Gerald wrote 2,000 reviews and has 253 fans, while Mimi wrote 968 and has 497. Review quality and engagement likely matter more than volume.

![Reviews vs fans](images/reviews_vs_fans.png)

**4. Open businesses rate slightly higher.** Open businesses average 3.68 stars against 3.52 for closed ones.

**5. Reviews skew positive.** 1,780 reviews mention "love" against 232 that mention "hate", and the average review is 3.71 stars.

## Approach

| Part | What I did | SQL techniques |
|---|---|---|
| 1. Profiling | Row and key counts for 11 tables, null checks, min/max/mean of key fields, distributions | `COUNT(DISTINCT)`, `IS NULL`, aggregates, `GROUP BY` |
| 1. Exploration | Top users, cities, rating distributions, keyword counts | `ORDER BY … LIMIT`, `CASE WHEN … LIKE` |
| 2. Comparison | Toronto restaurants by rating group; open vs closed businesses | Multi-table joins, `CASE` grouping |
| 2. Data prep | Review-level dataset for sentiment analysis | Joins, `GROUP BY`, `GROUP_CONCAT` |

## Corrections in this version

Reviewing the original queries turned up four issues, now fixed in the `sql/` files (the original submission is kept unchanged in `submission/`):

- **"Cities with the most reviews"** used `COUNT(review_count)`, which counts businesses; `SUM(review_count)` totals reviews. The submitted city figures are business counts and are labelled that way above.
- **Open vs closed** selected `review_count` without an aggregate, so the reported 25 vs 19 reviews were single rows, not averages. The query now uses `AVG(review_count)`.
- **Toronto rating groups** used `stars IN (2,3,4,5)`, which silently skipped 2.5, 3.5 and 4.5-star businesses; it now uses `BETWEEN`.
- **Sentiment dataset** grouped by review but selected a single category, so other categories were dropped; it now uses `GROUP_CONCAT`.

The corrected queries need the Coursera Yelp lab to run, so their new results are not yet recorded.

## Repository structure

```
├── sql/                 Part 1 (profiling) and Part 2 (analysis) queries, corrected and commented
├── submission/          Original peer-graded write-up with query outputs
├── images/              Charts (drawn from the recorded outputs)
├── reports/             Findings report and metrics.json
└── scripts/             charts.py + vizstyle.py
```

## Reproduce the charts

```bash
pip install -r requirements.txt
python scripts/charts.py
```

---

**Victor Adrian**, Data Analyst · [GitHub](https://github.com/VicAdri)
