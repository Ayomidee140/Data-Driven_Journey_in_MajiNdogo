# 💧 Data-Driven Journey in Maji Ndogo

### Exploring, auditing and cleaning water-access data with SQL

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Focus](https://img.shields.io/badge/Focus-Data%20Exploration%20%26%20Cleaning-orange)

---

## 📌 Project Overview

**Maji Ndogo** is a fictional country facing a serious water-access crisis. Field surveyors visited thousands of water sources (wells, taps, rivers and more) and recorded details such as location, queue times, water quality and pollution test results.

This project is my first deep dive into that database. Using **SQL**, I:

- Explored the structure of the database and understood each table
- Investigated water sources, queue times and quality scores
- **Audited the data for errors and inconsistencies**
- **Cleaned the `well_pollution` table** so its records can be trusted for decision-making

The goal: turn raw survey data into reliable information that can help decide where to focus water-improvement efforts.

---

## 🎯 Objectives

1. Understand the database schema and the meaning of each column
2. Identify the different types of water sources in the country
3. Find sources with extreme queue times (500+ minutes)
4. Validate water quality records for suspicious entries
5. Detect and fix inconsistencies in the well pollution data
6. Apply safe data-cleaning practices (test on a copy before touching the original)

---

## 🗂️ Database Tables

| Table | Description |
|---|---|
| `location` | Geographic details of each surveyed site |
| `visits` | Records of each visit to a water source, including queue times |
| `water_source` | Type and population served for each water source |
| `water_quality` | Subjective quality score recorded for each visit |
| `well_pollution` | Lab results for well contamination (biological and chemical) |
| `well_pollution_copy` | A backup copy used to safely test the cleaning queries |
| `data_dictionary` | Explains the meaning of every column in the database |

---

## 🔍 What the Analysis Covers

### 1. Database Exploration
- Listed all tables with `SHOW TABLES`
- Previewed each table with `SELECT *`
- Used the `data_dictionary` to understand every column before writing queries

### 2. Understanding Water Source Types
```sql
SELECT DISTINCT type_of_water_source AS Unique_type_of_water_source
FROM water_source;
```

### 3. Identifying Extreme Queue Times
Found visits where people waited **500 minutes or more**, then looked up the matching water sources to see where the longest waits happen.
```sql
SELECT *
FROM visits
WHERE time_in_queue >= 500;
```

### 4. Auditing Water Quality Scores
Checked for records that look inconsistent: sources with a perfect score (`10`) on a **second visit** (`visit_count = 2`), which deserve a closer look.
```sql
SELECT *
FROM water_quality
WHERE subjective_quality_score = 10
  AND visit_count = 2;
```

### 5. Cleaning the Well Pollution Data 🧹
This was the most important part of the project. I found two kinds of errors in `well_pollution`:

| Problem | Example | Fix |
|---|---|---|
| Wrong description text | `Clean Bacteria: E. coli` (contradictory) | Changed to `Bacteria: E. coli` |
| Wrong description text | `Clean Bacteria: Giardia Lamblia` | Changed to `Bacteria: Giardia Lamblia` |
| Wrong result label | `results = 'Clean'` but `biological > 0.01` | Changed to `Contaminated: Biological` |

```sql
-- Fix contradictory descriptions
UPDATE well_pollution
SET description = 'Bacteria: E. coli'
WHERE description = 'Clean Bacteria: E. coli';

UPDATE well_pollution
SET description = 'Bacteria: Giardia Lamblia'
WHERE description = 'Clean Bacteria: Giardia Lamblia';

-- Fix wells wrongly labelled as clean
UPDATE well_pollution
SET results = 'Contaminated: Biological'
WHERE biological > 0.01 AND results = 'Clean';
```

**Why it matters:** a well labelled "Clean" while containing harmful bacteria is a public-health risk. Fixing these records means no unsafe source is mistaken for a safe one.

### 6. Safe Data-Cleaning Practice ✅
- Wrote and tested each `UPDATE` on **`well_pollution_copy`** first
- Used `SELECT` queries before and after every update to verify the changes
- Temporarily disabled `SQL_SAFE_UPDATES` only when needed for the cleaning statements

---

## 🛠️ Skills Demonstrated

- **Data exploration:** `SELECT`, `DISTINCT`, aliases
- **Filtering:** `WHERE`, `IN`, `LIKE`, `AND`, comparison operators
- **Data cleaning:** `UPDATE ... SET ... WHERE`
- **Data validation:** verifying changes with before/after queries
- **Data integrity:** spotting contradictory and illogical records
- **Good practice:** testing on a backup table, documenting steps with comments

---

## 🚀 How to Run This Project

1. Install **MySQL** and **MySQL Workbench** (or any MySQL client).
2. Load the Maji Ndogo database into your MySQL server.
3. Create a backup copy of the pollution table before cleaning:
   ```sql
   CREATE TABLE well_pollution_copy AS
   SELECT * FROM well_pollution;
   ```
4. Open `Data-Driven_journey_in_Maji_Ndogo_sql.sql` and run the queries in order.

> ⚠️ The script contains `UPDATE` statements that modify data. Run them on the copy first.

---

## 📁 Repository Structure

```
├── Data-Driven_journey_in_Maji_Ndogo_sql.sql   # All queries with comments
└── README.md                                   # Project documentation
```

---

## 💡 Key Takeaways

- Raw data is rarely clean. Auditing before analysing prevents misleading conclusions.
- Contradictory labels (such as "Clean" with bacteria present) can be caught with simple, targeted SQL logic.
- Testing changes on a copy protects the original data.

---

## 🔮 Possible Next Steps

- Join `visits`, `water_source` and `location` to rank towns by queue time
- Calculate average queue times by day of the week and time of day
- Build a dashboard (Power BI or Tableau) to visualise the findings
- Add a view that combines pollution and source data for quicker reporting

---

## 👤 Author

**[Nwobi Ayomide]**
📍 Lagos, Nigeria
🔗 [LinkedIn](www.linkedin.com/in/ayomide-nwobi-analytics)

 · 💻 [GitHub](https://github.com/your-username) · 📧 nwobi140@gmail.com

---

⭐ If you found this project useful, feel free to star the repo!
