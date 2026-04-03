-- SESSION 31 – ORDER BY, GROUP BY, LIMIT, HAVING

-- Challenge 1 — Top Active Users
-- Sort users by number of posts (DESC) and LIMIT 5

SELECT user_id, COUNT(*) AS total_posts
FROM posts
GROUP BY user_id
ORDER BY total_posts DESC
LIMIT 5;


-- Challenge 2 — Group by Posts Per Day
-- Group posts by DATE(posted_at) and return date and total posts
-- Only show days with more than 10 posts (HAVING)

SELECT DATE(posted_at) AS post_date,
COUNT(*) AS total_posts
FROM posts
GROUP BY DATE(posted_at)
HAVING COUNT(*) > 10;
