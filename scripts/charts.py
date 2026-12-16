"""Charts for the Yelp project, drawn from the query outputs recorded in
submission/yelp_peer_graded_assignment.txt (the Yelp database is only
available inside the Coursera lab, so the numbers are typed in here).

Run from the repo root:  python scripts/charts.py
"""
import json
from pathlib import Path
from statistics import correlation

import matplotlib.pyplot as plt

import vizstyle as vs

ROOT = Path(__file__).resolve().parents[1]
IMG = ROOT / "images"
IMG.mkdir(exist_ok=True)

# Part 1 Q2: distinct businesses (or users) referenced by each table, out of 10,000 rows
coverage = {"photo": 6493, "tip": 3979, "elite_years (users)": 2780, "category": 2643,
            "hours": 1562, "attribute": 1115, "checkin": 493, "friend (users)": 11}

# Part 1 Q5 output: COUNT(review_count) per city = number of businesses per city
cities = {"Las Vegas": 1561, "Phoenix": 1001, "Toronto": 985, "Scottsdale": 497,
          "Charlotte": 468, "Pittsburgh": 353, "Montréal": 337, "Mesa": 304,
          "Henderson": 274, "Tempe": 261}

# Part 1 Q8 output: top 25 users by review count
users = [(2000, 253), (1629, 50), (1339, 76), (1246, 101), (1215, 126), (1153, 311),
         (1116, 16), (1039, 104), (968, 497), (930, 173), (904, 38), (864, 43),
         (862, 124), (861, 115), (842, 85), (836, 37), (834, 120), (813, 159),
         (775, 61), (754, 78), (702, 35), (696, 10), (694, 101), (676, 25), (675, 45)]
r = correlation([u[0] for u in users], [u[1] for u in users])

m = {"coverage_distinct_keys": coverage, "businesses_by_city_top10": cities,
     "corr_reviews_fans_top25": round(r, 2), "love_reviews": 1780, "hate_reviews": 232,
     "avg_stars_open": 3.679, "avg_stars_closed": 3.520,
     "avg_review_stars": 3.7082, "avg_business_stars": 3.6549}
(ROOT / "reports").mkdir(exist_ok=True)
(ROOT / "reports" / "metrics.json").write_text(json.dumps(m, indent=2, ensure_ascii=False))

fig, ax = plt.subplots(figsize=(8.5, 4.2))
vs.hbar(ax, list(coverage), list(coverage.values()), highlight={"checkin", "friend (users)"},
        xfmt=vs.thousands, title="Most tables cover only a slice of the businesses",
        sub="Distinct businesses or users referenced, out of 10,000 rows per table")
vs.save(fig, IMG / "table_coverage.png")

fig, ax = plt.subplots(figsize=(8.5, 4.2))
vs.hbar(ax, list(cities), list(cities.values()), highlight={"Las Vegas"},
        xfmt=vs.thousands, title="Las Vegas has the most businesses in the sample",
        sub="Businesses per city, top 10")
vs.save(fig, IMG / "businesses_by_city.png")

fig, ax = plt.subplots(figsize=(8.5, 4.2))
ax.scatter([u[0] for u in users], [u[1] for u in users], s=40, color=vs.ACCENT,
           edgecolors="white", linewidths=1.5)
ax.set_xlabel("Reviews written")
ax.set_ylabel("Fans")
ax.set_title("Writing more reviews does not bring more fans")
vs.subtitle(ax, f"Top 25 reviewers in the sample (correlation r = {r:.2f})")
vs.save(fig, IMG / "reviews_vs_fans.png")
print(json.dumps(m, indent=1, ensure_ascii=False))
