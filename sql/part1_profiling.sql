/*
==========================================================================================
 Yelp Dataset Project - Part 1: Profiling and understanding the data
 Author : Victor Adrian   |  Course: SQL for Data Science (UC Davis, Coursera)
 Engine : SQLite (Coursera Yelp sample: 10,000 rows per table)
 Results of each query are recorded in submission/yelp_peer_graded_assignment.txt
==========================================================================================
*/

-- 1. Total records per table (each returns 10,000)
SELECT COUNT(*) AS total_records FROM attribute;
SELECT COUNT(*) AS total_records FROM business;
SELECT COUNT(*) AS total_records FROM category;
SELECT COUNT(*) AS total_records FROM checkin;
SELECT COUNT(*) AS total_records FROM elite_years;
SELECT COUNT(*) AS total_records FROM friend;
SELECT COUNT(*) AS total_records FROM hours;
SELECT COUNT(*) AS total_records FROM photo;
SELECT COUNT(*) AS total_records FROM review;
SELECT COUNT(*) AS total_records FROM tip;
SELECT COUNT(*) AS total_records FROM user;

-- 2. Distinct primary / foreign keys per table
SELECT COUNT(DISTINCT id)          FROM business;     -- 10,000
SELECT COUNT(DISTINCT business_id) FROM hours;        -- 1,562
SELECT COUNT(DISTINCT business_id) FROM category;     -- 2,643
SELECT COUNT(DISTINCT business_id) FROM attribute;    -- 1,115
SELECT COUNT(DISTINCT id)          FROM review;       -- 10,000
SELECT COUNT(DISTINCT business_id) FROM checkin;      -- 493
SELECT COUNT(DISTINCT business_id) FROM photo;        -- 6,493
SELECT COUNT(DISTINCT business_id) FROM tip;          -- 3,979
SELECT COUNT(DISTINCT id)          FROM user;         -- 10,000
SELECT COUNT(DISTINCT user_id)     FROM friend;       -- 11
SELECT COUNT(DISTINCT user_id)     FROM elite_years;  -- 2,780

-- 3. Any NULLs in the user table? (returns no rows -> "No")
SELECT *
FROM user
WHERE name IS NULL OR review_count IS NULL OR yelping_since IS NULL OR useful IS NULL
   OR funny IS NULL OR cool IS NULL OR fans IS NULL OR average_stars IS NULL
   OR compliment_hot IS NULL OR compliment_more IS NULL OR compliment_profile IS NULL
   OR compliment_cute IS NULL OR compliment_list IS NULL OR compliment_note IS NULL
   OR compliment_plain IS NULL OR compliment_cool IS NULL OR compliment_funny IS NULL
   OR compliment_writer IS NULL OR compliment_photos IS NULL;

-- 4. Min / max / mean of key numeric fields
SELECT MIN(stars), MAX(stars), AVG(stars)               FROM review;    -- 1, 5, 3.7082
SELECT MIN(stars), MAX(stars), AVG(stars)               FROM business;  -- 1.0, 5.0, 3.6549
SELECT MIN(likes), MAX(likes), AVG(likes)               FROM tip;       -- 0, 2, 0.0144
SELECT MIN(count), MAX(count), AVG(count)               FROM checkin;   -- 1, 53, 1.9414
SELECT MIN(review_count), MAX(review_count), AVG(review_count) FROM user; -- 0, 2000, 24.2995

-- 5. Cities with the most reviews
--    Corrected: the original used COUNT(review_count), which counts businesses per city.
--    SUM(review_count) totals the reviews. The submitted output (Las Vegas 1,561 ...) is
--    therefore the number of BUSINESSES per city.
SELECT city, SUM(review_count) AS reviews
FROM business
GROUP BY city
ORDER BY reviews DESC;

-- 6. Star-rating distribution for Avon and Beachwood
SELECT stars, COUNT(stars) AS count
FROM business
WHERE city = 'Avon'
GROUP BY stars
ORDER BY stars DESC;

SELECT stars, COUNT(stars) AS count
FROM business
WHERE city = 'Beachwood'
GROUP BY stars
ORDER BY stars DESC;

-- 7. Top 3 users by number of reviews
SELECT name, review_count
FROM user
ORDER BY review_count DESC
LIMIT 3;

-- 8. Do more reviews mean more fans?
SELECT name, review_count, fans
FROM user
ORDER BY review_count DESC;

-- 9. Reviews containing "love" vs "hate"
SELECT COUNT(CASE WHEN text LIKE '%love%' THEN 1 END) AS love,
       COUNT(CASE WHEN text LIKE '%hate%' THEN 1 END) AS hate
FROM review;

-- 10. Top 10 users by fans
SELECT name, fans
FROM user
ORDER BY fans DESC
LIMIT 10;
