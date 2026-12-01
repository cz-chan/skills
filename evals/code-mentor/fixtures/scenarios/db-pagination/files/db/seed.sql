INSERT INTO posts (title, body, created_at)
SELECT 'Post ' || n, 'Body ' || n, now() - (n || ' minutes')::interval
FROM generate_series(1, 10000) AS n;
