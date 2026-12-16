CREATE OR REPLACE VIEW v_titanic_bi_mart AS
SELECT 
    -- Основные атрибуты
    CASE gender 
        WHEN 'female' THEN 'Женщины'
        WHEN 'male' THEN 'Мужчины'
        ELSE 'Не указано'
    END AS gender_ru,
    
    -- Разделение на пассажиров и экипаж
    CASE 
        WHEN class IN ('1st', '2nd', '3rd') THEN 'Пассажиры'
        ELSE 'Экипаж'
    END AS person_role,
    
    -- Детальный класс или подразделение экипажа
    CASE class
        WHEN '1st' THEN '1-й класс'
        WHEN '2nd' THEN '2-й класс'
        WHEN '3rd' THEN '3-й класс'
        WHEN 'victualling crew' THEN 'Обслуживающий персонал'
        WHEN 'engineering crew' THEN 'Машинное отделение'
        WHEN 'deck crew' THEN 'Палубная команда'
        WHEN 'restaurant staff' THEN 'Персонал ресторана'
        ELSE class
    END AS class_or_dept,
    
    -- Возраст и возрастные сегменты
    ROUND(age::numeric, 1) AS age,
    CASE 
        WHEN age IS NULL THEN 'Возраст неизвестен'
        WHEN age < 12 THEN 'Дети (0–11)'
        WHEN age BETWEEN 12 AND 17 THEN 'Подростки (12–17)'
        WHEN age BETWEEN 18 AND 35 THEN 'Молодежь (18–35)'
        WHEN age BETWEEN 36 AND 59 THEN 'Взрослые (36–59)'
        ELSE 'Пожилые (60+)'
    END AS age_group,
    
    -- Порт посадки
    CASE embarked
        WHEN 'S' THEN 'Саутгемптон (Англия)'
        WHEN 'C' THEN 'Шербур (Франция)'
        WHEN 'Q' THEN 'Квинстаун (Ирландия)'
        ELSE 'Не указано'
    END AS embarked_port,
    
    ROUND(COALESCE(fare, 0)::numeric, 2) AS fare,
    (COALESCE(sibsp, 0) + COALESCE(parch, 0) + 1) AS family_size,
    
    -- Метрики выживаемости для BI
    CASE WHEN survived = 1 THEN 'Выжил' ELSE 'Погиб' END AS survival_status,
    survived::int AS is_survived
FROM titanic_passengers;

