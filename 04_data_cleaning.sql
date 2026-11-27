
USE project_food;

-- Data Cleaning: Retrieve distinct records
SELECT DISTINCT
    restaurant,
    item,
    calories,
    cal_fat,
    total_fat,
    sat_fat,
    trans_fat,
    cholesterol,
    sodium,
    total_carb,
    fiber,
    sugar,
    protein,
    vit_a,
    vit_c,
    calcium,
    salad
FROM food;
