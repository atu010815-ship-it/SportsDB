SELECT 'trainers' AS "table_name", COUNT(*) AS "row_count"
FROM "trainers"
 
UNION ALL
 
SELECT 'members', COUNT(*)
FROM "members"
 
UNION ALL
 
SELECT 'classes', COUNT(*)
FROM "classes"
 
UNION ALL
 
SELECT 'visits', COUNT(*)
FROM "visits"
 
UNION ALL
 
SELECT 'payments', COUNT(*)
FROM "payments";
 
SELECT
    COUNT(*) AS "members_count"
FROM "members";
 
SELECT
    COUNT(*) AS "classes_count"
FROM "classes";
 
SELECT
    COUNT(*) AS "visits_count"
FROM "visits";
 
SELECT
    COUNT(*) AS "payments_count"
FROM "payments";