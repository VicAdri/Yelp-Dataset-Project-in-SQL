/*
==========================================================================================
 Yelp Dataset Project - Part 2: Inferences and analysis
 Author : Victor Adrian   |  Course: SQL for Data Science (UC Davis, Coursera)
==========================================================================================
*/

-- 1. Toronto restaurants: 2-3 star vs 4-5 star businesses
--    Corrected: stars IN (2,3,4,5) skipped half-star ratings (2.5, 3.5, 4.5).
--    BETWEEN keeps them, and the CASE labels each group.
SELECT b.name,
       b.stars,
       b.review_count,
       h.hours,
       CASE WHEN b.stars BETWEEN 2 AND 3 THEN '2-3 stars'
            WHEN b.stars BETWEEN 4 AND 5 THEN '4-5 stars' END AS rating_group
FROM business b
JOIN category c ON b.id = c.business_id
LEFT JOIN hours h ON b.id = h.business_id
WHERE b.city = 'Toronto'
  AND c.category = 'Restaurants'
  AND (b.stars BETWEEN 2 AND 3 OR b.stars BETWEEN 4 AND 5)
ORDER BY b.stars, b.name;

-- Review volume per group
SELECT CASE WHEN b.stars BETWEEN 2 AND 3 THEN '2-3 stars' ELSE '4-5 stars' END AS rating_group,
       COUNT(DISTINCT b.id)   AS businesses,
       MIN(b.review_count)    AS min_reviews,
       MAX(b.review_count)    AS max_reviews,
       AVG(b.review_count)    AS avg_reviews
FROM business b
JOIN category c ON b.id = c.business_id
WHERE b.city = 'Toronto'
  AND c.category = 'Restaurants'
  AND (b.stars BETWEEN 2 AND 3 OR b.stars BETWEEN 4 AND 5)
GROUP BY rating_group;

-- Location fields for both groups
SELECT b.name, b.address, b.latitude, b.longitude, b.stars, b.review_count
FROM business b
JOIN category c ON b.id = c.business_id
WHERE b.city = 'Toronto' AND c.category = 'Restaurants'
ORDER BY b.stars DESC, b.review_count DESC;

-- 2. Open vs closed businesses
--    Corrected: the original selected review_count without an aggregate, so SQLite
--    returned one arbitrary row's value per group. AVG(review_count) gives the group mean.
SELECT is_open,
       COUNT(*)           AS businesses,
       AVG(stars)         AS avg_stars,      -- open 3.679, closed 3.520 (submitted)
       AVG(review_count)  AS avg_reviews
FROM business
GROUP BY is_open;

-- 3. Dataset for review sentiment analysis
--    One row per review with its business; categories aggregated so no row is dropped.
SELECT r.id          AS review_id,
       r.text,
       r.stars       AS review_stars,
       b.id          AS business_id,
       b.neighborhood,
       GROUP_CONCAT(c.category, ', ') AS categories
FROM review r
JOIN business b ON r.business_id = b.id
LEFT JOIN category c ON c.business_id = b.id
GROUP BY r.id;
