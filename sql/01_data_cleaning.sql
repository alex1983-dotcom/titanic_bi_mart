-- 1. Общее количество записей в таблице (ожидаем 2207)
SELECT COUNT(*) AS total_rows 
FROM titanic_passengers;

-- 2. Проверка пропущенных значений (NULL) по всем ключевым колонкам
SELECT 
    COUNT(*) FILTER (WHERE gender IS NULL) AS null_gender,
    COUNT(*) FILTER (WHERE age IS NULL) AS null_age,
    COUNT(*) FILTER (WHERE class IS NULL) AS null_class,
    COUNT(*) FILTER (WHERE embarked IS NULL) AS null_embarked,
    COUNT(*) FILTER (WHERE fare IS NULL) AS null_fare,
    COUNT(*) FILTER (WHERE survived IS NULL) AS null_survived
FROM titanic_passengers;

-- 3. Проверка уникальных категорий (классы, порты посадки, статус выживания)
SELECT class, COUNT(*) AS cnt 
FROM titanic_passengers 
GROUP BY class 
ORDER BY cnt DESC;

SELECT embarked, COUNT(*) AS cnt 
FROM titanic_passengers 
GROUP BY embarked 
ORDER BY cnt DESC;

SELECT survived, COUNT(*) AS cnt 
FROM titanic_passengers 
GROUP BY survived;

-- 4. Поиск аномалий: отрицательный возраст или стоимость билета
SELECT 
    MIN(age) AS min_age,
    MAX(age) AS max_age,
    MIN(fare) AS min_fare,
    MAX(fare) AS max_fare
FROM titanic_passengers;
