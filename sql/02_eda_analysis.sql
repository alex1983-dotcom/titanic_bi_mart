-- 1. Общая статистика выживаемости на борту
SELECT 
    COUNT(*) AS total_people,
    COUNT(*) FILTER (WHERE survived = 1) AS survived_count,
    ROUND(100.0 * COUNT(*) FILTER (WHERE survived = 1) / COUNT(*), 2) AS survival_rate_pct
FROM titanic_passengers;

-- 2. Выживаемость в разрезе пола (Гендерный фактор)
SELECT 
    gender,
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE survived = 1) AS survived,
    ROUND(100.0 * COUNT(*) FILTER (WHERE survived = 1) / COUNT(*), 2) AS survival_rate_pct
FROM titanic_passengers
GROUP BY gender
ORDER BY survival_rate_pct DESC;

-- 3. Выживаемость по классам кают и должностям экипажа
SELECT 
    class,
    COUNT(*) AS total,
    COUNT(*) FILTER (WHERE survived = 1) AS survived,
    ROUND(100.0 * COUNT(*) FILTER (WHERE survived = 1) / COUNT(*), 2) AS survival_rate_pct,
    ROUND(AVG(fare)::numeric, 2) AS avg_fare
FROM titanic_passengers
GROUP BY class
ORDER BY survival_rate_pct DESC;

-- 4. Выживаемость детей (до 18 лет) в зависимости от класса
SELECT 
    class,
    COUNT(*) AS children_total,
    COUNT(*) FILTER (WHERE survived = 1) AS children_survived,
    ROUND(100.0 * COUNT(*) FILTER (WHERE survived = 1) / COUNT(*), 2) AS child_survival_pct
FROM titanic_passengers
WHERE age < 18
GROUP BY class
ORDER BY child_survival_pct DESC;

-- 5. Влияние размера семьи на выживаемость (с использованием CTE)
WITH family_stats AS (
    SELECT 
        survived,
        (COALESCE(sibsp, 0) + COALESCE(parch, 0) + 1) AS family_size
    FROM titanic_passengers
)
SELECT 
    CASE 
        WHEN family_size = 1 THEN '1. Одиночки (1 чел.)'
        WHEN family_size BETWEEN 2 AND 4 THEN '2. Малая семья (2-4 чел.)'
        ELSE '3. Большая семья (5+ чел.)'
    END AS family_group,
    COUNT(*) AS total,
    ROUND(100.0 * COUNT(*) FILTER (WHERE survived = 1) / COUNT(*), 2) AS survival_rate_pct
FROM family_stats
GROUP BY family_group
ORDER BY family_group;

-- 6. Доля каждой категории в общем числе спасшихся (Оконные функции)
SELECT 
    class,
    COUNT(*) FILTER (WHERE survived = 1) AS survived_in_group,
    SUM(COUNT(*) FILTER (WHERE survived = 1)) OVER () AS total_survived_all,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE survived = 1) / 
        SUM(COUNT(*) FILTER (WHERE survived = 1)) OVER (), 
        2
    ) AS share_of_all_survivors_pct
FROM titanic_passengers
GROUP BY class
ORDER BY survived_in_group DESC;

