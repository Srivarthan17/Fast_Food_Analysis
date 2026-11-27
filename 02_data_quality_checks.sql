SELECT COUNT(*) AS total_records
FROM food;

SELECT *
FROM food
LIMIT 10;

SELECT DISTINCT restaurant
FROM food
ORDER BY restaurant;

SELECT
    restaurant,
    item,
    COUNT(*) AS duplicate_count
FROM food
GROUP BY restaurant, item
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

SELECT
    COUNT(*) AS total_records,
    SUM(calories IS NULL) AS missing_calories,
    SUM(cal_fat IS NULL) AS missing_cal_fat,
    SUM(satish IS NULL) AS missing_satish
FROM food;

SELECT
    SUM(restaurant IS NULL) AS missing_restaurant,
    SUM(item IS NULL) AS missing_item,
    SUM(calories IS NULL) AS missing_calories,
    SUM(cal_fat IS NULL) AS missing_cal_fat,
    SUM(total_fat IS NULL) AS missing_total_fat,
    SUM(sat_fat IS NULL) AS missing_sat_fat,
    SUM(trans_fat IS NULL) AS missing_trans_fat,
    SUM(cholesterol IS NULL) AS missing_cholesterol,
    SUM(sodium IS NULL) AS missing_sodium,
    SUM(total_carb IS NULL) AS missing_total_carb,
    SUM(fiber IS NULL) AS missing_fiber,
    SUM(sugar IS NULL) AS missing_sugar,
    SUM(protein IS NULL) AS missing_protein,
    SUM(vit_a IS NULL) AS missing_vit_a,
    SUM(vit_c IS NULL) AS missing_vit_c,
    SUM(calcium IS NULL) AS missing_calcium,
    SUM(salad IS NULL) AS missing_salad
FROM food;

SELECT
    DISTINCT fiber, protein, vit_a, vit_c, calcium, salad
FROM food
ORDER BY fiber;

SELECT
    SUM(fiber = 'NA') AS fiber_NA,
    SUM(protein = 'NA') AS protein_NA,
    SUM(vit_a = 'NA') AS vit_a_NA,
    SUM(vit_c = 'NA') AS vit_c_NA,
    SUM(calcium = 'NA') AS calcium_NA,
    SUM(salad = 'NA') AS salad_NA
FROM food;

SELECT item, vit_a, vit_c, calcium
FROM food
WHERE
    CAST(vit_a AS UNSIGNED) > 100
    OR CAST(vit_c AS UNSIGNED) > 100
    OR CAST(calcium AS UNSIGNED) > 100;
    
    SELECT
    vit_a,
    COUNT(*) AS total
FROM food
GROUP BY vit_a
ORDER BY total DESC;

SELECT
    vit_c,
    COUNT(*) AS total
FROM food
GROUP BY vit_c
ORDER BY total DESC;

SELECT
    calcium,
    COUNT(*) AS total
FROM food
GROUP BY calcium
ORDER BY total DESC;

SELECT
    fiber,
    protein,
    COUNT(*) AS total
FROM food
GROUP BY fiber, protein
ORDER BY fiber, protein;

SELECT
    restaurant,
    item,
    fiber,
    protein
FROM food
WHERE CAST(protein AS UNSIGNED) > 100
ORDER BY CAST(protein AS UNSIGNED) DESC;

SELECT
    salad,
    COUNT(*) AS total
FROM food
GROUP BY salad;

SELECT *
FROM food
WHERE restaurant = 'Taco Bell'
AND item IN (
    'Chili Cheese Burrito',
    'Express Taco Salad w/ Chips'
)
ORDER BY item;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT CONCAT_WS('|',
        restaurant, item, calories, cal_fat,
        total_fat, sat_fat, trans_fat,
        cholesterol, sodium, total_carb,
        fiber, sugar, protein, vit_a,
        vit_c, calcium, salad, satish, age
    )) AS unique_records
FROM food;

SELECT
    restaurant,
    COUNT(*) AS total_items
FROM food
GROUP BY restaurant
ORDER BY total_items DESC;