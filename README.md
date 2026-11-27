# Fast Food Analysis – Subway Nutritional Analysis

## Project Overview

This project analyses nutritional information from eight fast-food restaurant chains and performs a detailed diagnostic analysis of Subway menu items.

The project uses MySQL for SQL-based data exploration and business analysis, Python (Pandas) and Power Query for data cleaning and preparation, and Power BI for interactive data visualisation.

## Project Objectives

- Explore fast-food nutritional data.
- Identify duplicate records and missing values.
- Clean and prepare the dataset.
- Compare nutritional values across restaurants.
- Analyse Subway menu items.
- Build an interactive Power BI dashboard.
- Present meaningful findings and recommendations.

## Dataset Overview

- Original records: 515
- Exact duplicate records removed: 2
- Cleaned records: 513
- Subway menu-item records: 96
- Project dataset fields: 17

### Main Nutritional Fields

- Restaurant
- Item
- Calories
- Calories from Fat
- Total Fat
- Saturated Fat
- Trans Fat
- Cholesterol
- Sodium
- Total Carbohydrates
- Dietary Fibre
- Sugar
- Protein
- Vitamin A
- Vitamin C
- Calcium
- Salad

## Technology Stack

- **MySQL:** Database exploration and SQL analysis.
- **Python (Pandas):** Data cleaning and processing.
- **Power Query:** Data transformation and preparation.
- **Power BI:** Interactive dashboard development.
- **GitHub:** Project documentation and version control.

## Project Structure

```text
Fast_Food_Analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│       └── fast_food_cleaned.csv
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_data_quality_checks.sql
│   ├── 03_business_analysis.sql
│   └── 04_data_cleaning.sql
│
├── powerbi/
│   └── Fast_Food_Analysis.pbix
│
├── docs/
│   └── FAST_FOOD_ANALYSIS.docx
│
└── README.md
```

## Data Cleaning and Preparation

The following data preparation activities were performed:

1. Inspected the dataset structure and column names.
2. Identified duplicate records.
3. Removed two exact duplicate records.
4. Identified missing values represented by the text `NA`.
5. Replaced invalid `NA` entries with null values.
6. Prepared the cleaned dataset for analysis.
7. Loaded the cleaned dataset into Power BI.

Missing nutritional values were retained as null rather than incorrectly treating them as zero.

## SQL Analysis

SQL was used to perform data exploration, quality checks and business analysis.

The following activities were performed:

- Inspected database and table structures.
- Checked total records and distinct restaurant names.
- Identified duplicate records and missing values.
- Compared average calories across restaurants.
- Analysed average nutritional values.
- Identified highest- and lowest-calorie menu items.
- Categorised menu items by calorie levels.
- Compared nutritional values across calorie categories.

## Subway Nutritional Analysis Results

| Metric | Result |
|---|---:|
| Total menu items | 96 |
| Average calories | 503.02 kcal |
| Average total fat | 18.48 g |
| Average sodium | 1,272.97 mg |
| Average sugar | 10.09 g |
| Average protein | 30.31 g |
| Average dietary fibre | 6.56 g |

### Additional Findings

- Highest-calorie item: Footlong Big Hot Pastrami – 1,160 kcal.
- Lowest-calorie item: Veggie Delite Salad – 50 kcal.

## Power BI Dashboard

An interactive Power BI dashboard was developed with the following components:

- Restaurant selection slicer.
- Six KPI cards showing menu-item count and average nutritional values.
- Top 10 menu items by average calories.
- Top 10 menu items by average total fat.
- Top 10 menu items by average sodium.
- Top 10 menu items by average sugar.
- Top 10 menu items by average protein.
- Scatter chart comparing calories and total fat.

The restaurant slicer allows users to select Subway and explore its nutritional information.

## Key Findings

- Subway has 96 menu-item records in the cleaned dataset.
- Average calories are 503.02 kcal.
- Average total fat is 18.48 g.
- Average sodium is 1,272.97 mg.
- Average sugar is 10.09 g.
- Average protein is 30.31 g.
- Calorie values vary across Subway menu items.

## Recommendations

- Review menu items with comparatively high calorie values.
- Monitor sodium and total fat levels across menu offerings.
- Provide clear nutritional information to customers.
- Use nutritional comparisons to support menu-planning decisions.
- Continue monitoring nutritional information as menu items change.

These recommendations are based on descriptive analysis and are not medical or dietary advice.

## Project Limitations

- The dataset does not contain menu prices, so price comparisons could not be performed.
- Some nutritional fields contain missing values.
- The analysis is based on the available dataset and does not represent every possible Subway menu item.
- The dataset does not provide sufficient information to establish changes in nutritional values over time.

## Conclusion

This project analysed Subway menu items using nutritional data, SQL and Power BI.

The analysis covered calories, total fat, sodium, sugar, protein and dietary fibre. The interactive dashboard provides a clear way to compare menu items and identify differences in nutritional composition.

The project demonstrates the use of data exploration, data quality checking, data cleaning, SQL-based analysis and Power BI visualisation to generate useful business insights.

## Project Outcome

An interactive Power BI dashboard and diagnostic analysis of Subway menu-item nutrition.