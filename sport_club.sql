-- 1. Участники с активным абонементом
 
SELECT
    "id",
    "first_name",
    "last_name",
    "phone",
    "email",
    "registration_date",
    "status"
FROM "members"
WHERE "status" = 'active'
ORDER BY
    "last_name",
    "first_name";
 
 
-- 2. Количество людей, записанных на занятия по датам
 
SELECT
    c."class_date",
    COUNT(DISTINCT v."member_id") AS "registered_people"
FROM "classes" AS c
LEFT JOIN "visits" AS v
    ON v."class_id" = c."id"
   AND v."attendance_status" IN ('registered', 'attended')
GROUP BY
    c."class_date"
ORDER BY
    c."class_date";
 
 
-- 3. Тренеры и их классы
 
SELECT
    t."id" AS "trainer_id",
    t."first_name" || ' ' || t."last_name" AS "trainer_name",
    c."class_name",
    c."class_date",
    c."start_time",
    c."duration_minutes",
    c."room"
FROM "trainers" AS t
LEFT JOIN "classes" AS c
    ON c."trainer_id" = t."id"
ORDER BY
    "trainer_name",
    c."class_date",
    c."start_time";
 
 
-- 4. Участники, которые давно не посещали клуб
-- "Давно" определяется как более 30 дней
-- с момента последнего фактического посещения.
-- Участники без посещений также включаются в результат.
 
SELECT
    m."id",
    m."first_name",
    m."last_name",
    m."phone",
    MAX(v."visit_date") AS "last_visit_date"
FROM "members" AS m
LEFT JOIN "visits" AS v
    ON v."member_id" = m."id"
   AND v."attendance_status" = 'attended'
GROUP BY
    m."id",
    m."first_name",
    m."last_name",
    m."phone"
HAVING
    MAX(v."visit_date") IS NULL
    OR MAX(v."visit_date") < date('now', '-30 days')
ORDER BY
    "last_visit_date";
 
 
-- 5. Топ-3 самых популярных занятий
-- Популярность определяется по числу фактических посещений.
 
SELECT
    c."id" AS "class_id",
    c."class_name",
    COUNT(v."id") AS "attendance_count"
FROM "classes" AS c
JOIN "visits" AS v
    ON v."class_id" = c."id"
WHERE v."attendance_status" = 'attended'
GROUP BY
    c."id",
    c."class_name"
ORDER BY
    "attendance_count" DESC,
    c."class_name"
LIMIT 3;
 
 
-- 6. Доход клуба по видам абонементов
 
SELECT
    "payment_type",
    COUNT(*) AS "payments_count",
    SUM("amount") AS "total_income"
FROM "payments"
WHERE "payment_status" = 'paid'
GROUP BY
    "payment_type"
ORDER BY
    "total_income" DESC;
 
 
-- 7. Конфликты в расписании
-- Конфликт возникает, если один участник записан
-- на два занятия в один день с пересекающимся временем.
 
SELECT DISTINCT
    m."id" AS "member_id",
    m."first_name" || ' ' || m."last_name" AS "member_name",
    c1."class_date",
    c1."class_name" AS "first_class",
    c1."start_time" AS "first_start_time",
    c1."duration_minutes" AS "first_duration_minutes",
    c2."class_name" AS "second_class",
    c2."start_time" AS "second_start_time",
    c2."duration_minutes" AS "second_duration_minutes"
FROM "visits" AS v1
JOIN "visits" AS v2
    ON v1."member_id" = v2."member_id"
   AND v1."id" < v2."id"
   AND v1."attendance_status" IN ('registered', 'attended')
   AND v2."attendance_status" IN ('registered', 'attended')
JOIN "members" AS m
    ON m."id" = v1."member_id"
JOIN "classes" AS c1
    ON c1."id" = v1."class_id"
JOIN "classes" AS c2
    ON c2."id" = v2."class_id"
WHERE c1."class_date" = c2."class_date"
  AND datetime(
        c1."class_date" || ' ' || c1."start_time"
      ) < datetime(
        c2."class_date" || ' ' || c2."start_time",
        '+' || c2."duration_minutes" || ' minutes'
      )
  AND datetime(
        c2."class_date" || ' ' || c2."start_time"
      ) < datetime(
        c1."class_date" || ' ' || c1."start_time",
        '+' || c1."duration_minutes" || ' minutes'
      )
ORDER BY
    c1."class_date",
    "member_name";
 
 
-- 8. Дополнительный запрос:
-- загрузка тренеров по количеству проводимых занятий
 
SELECT
    t."id" AS "trainer_id",
    t."first_name" || ' ' || t."last_name" AS "trainer_name",
    COUNT(c."id") AS "classes_count"
FROM "trainers" AS t
LEFT JOIN "classes" AS c
    ON c."trainer_id" = t."id"
GROUP BY
    t."id",
    t."first_name",
    t."last_name"
ORDER BY
    "classes_count" DESC,
    "trainer_name";