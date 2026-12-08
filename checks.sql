PRAGMA foreign_keys = ON;
 
 
-- 1. Проверка количества таблиц
 
SELECT
    'Количество основных таблиц' AS "check_name",
    COUNT(*) AS "result"
FROM "sqlite_master"
WHERE "type" = 'table'
  AND "name" IN (
      'trainers',
      'members',
      'classes',
      'visits',
      'payments'
  );
 
 
-- 2. Проверка обязательных полей в trainers
 
SELECT
    'NULL в обязательных полях trainers' AS "check_name",
    COUNT(*) AS "errors"
FROM "trainers"
WHERE "id" IS NULL
   OR "first_name" IS NULL
   OR "last_name" IS NULL;
 
 
-- 3. Проверка обязательных полей в members
 
SELECT
    'NULL в обязательных полях members' AS "check_name",
    COUNT(*) AS "errors"
FROM "members"
WHERE "id" IS NULL
   OR "first_name" IS NULL
   OR "last_name" IS NULL
   OR "birth_date" IS NULL
   OR "registration_date" IS NULL
   OR "status" IS NULL;
 
 
-- 4. Проверка обязательных полей и CHECK-условий в classes
 
SELECT
    'Ошибки в classes' AS "check_name",
    COUNT(*) AS "errors"
FROM "classes"
WHERE "id" IS NULL
   OR "trainer_id" IS NULL
   OR "class_name" IS NULL
   OR "class_date" IS NULL
   OR "start_time" IS NULL
   OR "duration_minutes" IS NULL
   OR "duration_minutes" <= 0
   OR "capacity" IS NULL
   OR "capacity" <= 0
   OR "room" IS NULL;
 
 
-- 5. Проверка обязательных полей в visits
 
SELECT
    'NULL в обязательных полях visits' AS "check_name",
    COUNT(*) AS "errors"
FROM "visits"
WHERE "id" IS NULL
   OR "member_id" IS NULL
   OR "class_id" IS NULL
   OR "visit_date" IS NULL
   OR "attendance_status" IS NULL;
 
 
-- 6. Проверка обязательных полей в payments
 
SELECT
    'Ошибки в payments' AS "check_name",
    COUNT(*) AS "errors"
FROM "payments"
WHERE "id" IS NULL
   OR "member_id" IS NULL
   OR "payment_date" IS NULL
   OR "amount" IS NULL
   OR "payment_type" IS NULL
   OR "payment_status" IS NULL;
 
 
-- 7. Проверка возраста участников
 
SELECT
    'Участники младше 14 лет' AS "check_name",
    COUNT(*) AS "errors"
FROM "members"
WHERE "birth_date" > '2012-12-08';
 
 
-- 8. Проверка ссылок classes.trainer_id
 
SELECT
    'Ошибочные ссылки classes.trainer_id' AS "check_name",
    COUNT(*) AS "errors"
FROM "classes" AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM "trainers" AS t
    WHERE t."id" = c."trainer_id"
);
 
 
-- 9. Проверка ссылок visits.member_id
 
SELECT
    'Ошибочные ссылки visits.member_id' AS "check_name",
    COUNT(*) AS "errors"
FROM "visits" AS v
WHERE NOT EXISTS (
    SELECT 1
    FROM "members" AS m
    WHERE m."id" = v."member_id"
);
 
 
-- 10. Проверка ссылок visits.class_id
 
SELECT
    'Ошибочные ссылки visits.class_id' AS "check_name",
    COUNT(*) AS "errors"
FROM "visits" AS v
WHERE NOT EXISTS (
    SELECT 1
    FROM "classes" AS c
    WHERE c."id" = v."class_id"
);
 
 
-- 11. Проверка ссылок payments.member_id
 
SELECT
    'Ошибочные ссылки payments.member_id' AS "check_name",
    COUNT(*) AS "errors"
FROM "payments" AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM "members" AS m
    WHERE m."id" = p."member_id"
);
 
 
-- 12. Проверка индексов
 
SELECT
    'Количество созданных индексов' AS "check_name",
    COUNT(*) AS "result"
FROM "sqlite_master"
WHERE "type" = 'index'
  AND "name" IN (
      'idx_visits_member_id',
      'idx_visits_class_id',
      'idx_payments_member_id',
      'idx_classes_trainer_id'
  );
 
 
-- 13. Встроенная проверка внешних ключей
 
PRAGMA foreign_key_check;
 
