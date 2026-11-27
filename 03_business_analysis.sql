
USE project_food;

-- Query 1: Average calories by restaurant
SELECT
    restaurant,
    COUNT(*) AS total_items,
    ROUND(AVG(calories), 2) AS average_calories
FROM food
GROUP BY restaurant
ORDER BY average_calories DESC;

-- Query 2: Average total fat by restaurant
SELECT
    restaurant,
    ROUND(AVG(total_fat), 2) AS average_total_fat
FROM food
GROUP BY restaurant
ORDER BY average_total_fat DESC;

-- Query 3: Average sugar by restaurant
SELECT
    restaurant,
    ROUND(AVG(sugar), 2) AS average_sugar
FROM food
GROUP BY restaurant
ORDER BY average_sugar DESC;

-- Query 4: Average protein by restaurant
SELECT
    restaurant,
    ROUND(AVG(CAST(protein AS UNSIGNED)), 2) AS average_protein
FROM food
WHERE protein <> 'NA'
GROUP BY restaurant
ORDER BY average_protein DESC;

-- Query 5: Average sodium by restaurant
SELECT
    restaurant,
    ROUND(AVG(sodium), 2) AS average_sodium
FROM food
GROUP BY restaurant
ORDER BY average_sodium DESC;

-- Query 6: Average cholesterol by restaurant
SELECT
    restaurant,
    ROUND(AVG(cholesterol), 2) AS average_cholesterol
FROM food
GROUP BY restaurant
ORDER BY average_cholesterol DESC;

-- Query 7: Average carbohydrates by restaurant
SELECT
    restaurant,
    ROUND(AVG(total_carb), 2) AS average_carbohydrates
FROM food
GROUP BY restaurant
ORDER BY average_carbohydrates DESC;

-- Query 8: Average saturated fat by restaurant
SELECT
    restaurant,
    ROUND(AVG(sat_fat), 2) AS average_saturated_fat
FROM food
GROUP BY restaurant
ORDER BY average_saturated_fat DESC;

-- Query 9: Average fiber by restaurant
SELECT
    restaurant,
    ROUND(AVG(CAST(fiber AS UNSIGNED)), 2) AS average_fiber
FROM food
WHERE fiber <> 'NA'
GROUP BY restaurant
ORDER BY average_fiber DESC;

-- Query 10: Average calories from fat by restaurant
SELECT
    restaurant,
    ROUND(AVG(cal_fat), 2) AS average_calories_from_fat
FROM food
GROUP BY restaurant
ORDER BY average_calories_from_fat DESC;

-- Query 11: Highest-calorie menu item by restaurant
SELECT
    restaurant,
    item,
    calories
FROM food
WHERE (restaurant, calories) IN (
    SELECT restaurant, MAX(calories)
    FROM food
    GROUP BY restaurant
)
ORDER BY calories DESC;

-- Query 12: Lowest-calorie menu item by restaurant
SELECT
    restaurant,
    item,
    calories
FROM food
WHERE (restaurant, calories) IN (
    SELECT restaurant, MIN(calories)
    FROM food
    GROUP BY restaurant
)
ORDER BY calories ASC;

-- Query 13: Menu items by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    COUNT(*) AS total_items
FROM food
GROUP BY calorie_category
ORDER BY total_items DESC;

-- Query 14: Calorie category distribution by restaurant
SELECT
    restaurant,
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    COUNT(*) AS total_items
FROM food
GROUP BY restaurant, calorie_category
ORDER BY restaurant, calorie_category;

-- Query 15: Percentage of high-calorie items by restaurant
SELECT
    restaurant,
    COUNT(*) AS total_items,
    SUM(CASE WHEN calories > 600 THEN 1 ELSE 0 END) AS high_calorie_items,
    ROUND(
        SUM(CASE WHEN calories > 600 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS high_calorie_percentage
FROM food
GROUP BY restaurant
ORDER BY high_calorie_percentage DESC;

-- Query 16: Average sugar by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    ROUND(AVG(sugar), 2) AS average_sugar
FROM food
GROUP BY calorie_category
ORDER BY average_sugar DESC;

-- Query 17: Average sodium by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    ROUND(AVG(sodium), 2) AS average_sodium
FROM food
GROUP BY calorie_category
ORDER BY average_sodium DESC;

-- Query 18: Average saturated fat by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    ROUND(AVG(sat_fat), 2) AS average_saturated_fat
FROM food
GROUP BY calorie_category
ORDER BY average_saturated_fat DESC;

-- Query 19: Average protein by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    ROUND(AVG(CAST(protein AS UNSIGNED)), 2) AS average_protein
FROM food
WHERE protein <> 'NA'
GROUP BY calorie_category
ORDER BY average_protein DESC;

-- Query 20: Average cholesterol by calorie category
SELECT
    CASE
        WHEN calories < 300 THEN 'Low'
        WHEN calories <= 600 THEN 'Medium'
        ELSE 'High'
    END AS calorie_category,
    ROUND(AVG(cholesterol), 2) AS average_cholesterol
FROM food
GROUP BY calorie_category
ORDER BY average_cholesterol DESC;
