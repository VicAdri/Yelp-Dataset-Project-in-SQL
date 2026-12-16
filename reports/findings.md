# Yelp Dataset Project: Findings Report

**Prepared by:** Victor Adrian · **Tools:** SQL (SQLite, Coursera lab) · **Data:** Yelp sample, 11 tables × 10,000 rows

## 1. Summary

Profiling shows the sample is wide but thin: each table has 10,000 rows, yet most tables reference only a fraction of the businesses, and the `friend` table covers just 11 users. Ratings skew positive (average review 3.71★), open businesses rate slightly higher than closed ones (3.68 vs 3.52), and the number of reviews a user writes is only weakly related to their fan count (r = 0.29 among the top 25 reviewers).

## 2. Profiling results

| Table | Rows | Distinct key | Distinct count |
|---|---:|---|---:|
| business | 10,000 | id | 10,000 |
| review | 10,000 | id | 10,000 |
| user | 10,000 | id | 10,000 |
| photo | 10,000 | business_id | 6,493 |
| tip | 10,000 | business_id | 3,979 |
| elite_years | 10,000 | user_id | 2,780 |
| category | 10,000 | business_id | 2,643 |
| hours | 10,000 | business_id | 1,562 |
| attribute | 10,000 | business_id | 1,115 |
| checkin | 10,000 | business_id | 493 |
| friend | 10,000 | user_id | 11 |

- The `user` table has no null values.
- Review stars: min 1, max 5, mean 3.71. Business stars: mean 3.65. Tip likes: mean 0.01. Check-in count: mean 1.94. User review count: 0 to 2,000, mean 24.3.

## 3. Exploration

- **Businesses by city:** Las Vegas 1,561, Phoenix 1,001, Toronto 985, Scottsdale 497, Charlotte 468.
- **Top reviewers:** Gerald 2,000 reviews, Sara 1,629, Yuri 1,339.
- **Most fans:** Amy 503, Mimi 497, Harald 311, Gerald 253.
- **Reviews vs fans:** r = 0.29 across the top 25 reviewers, a weak relationship.
- **Keywords:** 1,780 reviews contain "love", 232 contain "hate".

## 4. Analysis

- **Toronto restaurants:** six restaurants appear in the joined data, three in each rating group. Review counts ranged from 5 to 47 for 2–3★ and from 8 to 89 for 4–5★. Six businesses are too few for a conclusion.
- **Open vs closed:** open businesses average 3.68★, closed businesses 3.52★.
- **Sentiment data:** review text, review stars, business ID, neighbourhood and categories form the dataset for a sentiment model; stars act as the label to validate text sentiment.

## 5. Limitations and corrections

- The Yelp data lives in the Coursera lab, so figures here come from the recorded query outputs.
- Four query issues were corrected (see README): city review totals, open/closed review averages, half-star rating groups, and dropped categories. Their new results still need to be re-run in the lab.
- The Toronto comparison rests on six businesses, so the differences are anecdotal.
