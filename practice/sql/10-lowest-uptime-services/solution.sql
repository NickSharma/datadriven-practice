SELECT
    svc_name,
    MIN(uptime) AS min_uptime
FROM svc_health
WHERE uptime IS NOT NULL
GROUP BY svc_name
ORDER BY min_uptime ASC
LIMIT 10;
