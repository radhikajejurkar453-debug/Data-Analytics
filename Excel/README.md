# 🚲 Bike Sales Analysis Dashboard – Excel Project

## 📌 Project Overview

This project focuses on analysing customer demographics and purchasing behaviour using Microsoft Excel.

The objective was to clean the bike buyers dataset, create PivotTables and PivotCharts, and develop an interactive dashboard to identify patterns associated with bike purchases.

## 🎯 Project Objectives

- Clean and organize raw customer data.
- Analyse customer income by gender and bike purchase status.
- Understand bike purchases across different age groups.
- Analyse the relationship between commute distance and bike purchases.
- Build an interactive Excel dashboard using PivotCharts and Slicers.

## 🛠️ Tools & Technologies

- Microsoft Excel
- Data Cleaning
- Find and Replace
- Remove Duplicates
- Excel IF Function
- PivotTables
- PivotCharts
- Slicers
- Data Visualization

## 📂 Dataset Description

The dataset contains customer information with the following columns:

- ID
- Marital Status
- Gender
- Income
- Children
- Education
- Occupation
- Home Owner
- Cars
- Commute Distance
- Region
- Age
- Purchased Bike

**Dataset size after cleaning:** 1,000 customer records.

## 🧹 Data Cleaning

The following operations were performed:

1. Removed duplicate records.
2. Replaced marital status abbreviations:
   - M → Married
   - S → Single
3. Replaced gender abbreviations:
   - M → Male
   - F → Female
4. Formatted income values to remove unnecessary decimal places.
5. Created a new column called `Age Brackets`.
6. Applied filters to make the data easier to explore.

### Age Brackets Formula

```excel
=IF(L2>54,"Old",IF(L2>=31,"Middle Age",IF(L2<31,"Adolescent","Invalid")))
```

Age groups:
- Below 31: Adolescent
- 31–54: Middle Age
- Above 54: Old

## 📊 PivotTables & Charts

### 1. Average Customer Income by Purchase Status

- Rows: Gender
- Columns: Purchased Bike
- Values: Average of Income
- Chart: Column Chart

This chart compares the average income of male and female customers based on their bike purchase status.

### 2. Bike Purchases by Age Group

- Rows: Age Brackets
- Columns: Purchased Bike
- Values: Count of Purchased Bike
- Chart: Line Chart

This chart compares the number of bike purchasers and non-purchasers across different age groups.

### 3. Bike Purchases by Commute Distance

- Rows: Commute Distance
- Columns: Purchased Bike
- Values: Count of Purchased Bike
- Chart: Line Chart

This chart explores purchasing patterns across different commute distances.

## 🔍 Key Findings

- The dataset contains 1,000 customer records.
- 481 customers purchased bikes, while 519 did not.
- Middle-aged customers recorded the highest number of bike purchases (383).
- Male customers who purchased bikes had the highest average income, approximately $60,124.
- The 0–1 mile commute group recorded the highest number of purchases (200).
- The 2–5 mile commute group had the highest purchase percentage (58.6%).
- Customers commuting 10 miles or more had the lowest purchase percentage (29.7%).

## 📈 Dashboard Features

The interactive dashboard includes:

- Average Customer Income by Purchase Status
- Bike Purchases by Age Group
- Bike Purchases by Commute Distance

### Interactive Slicers

- Marital Status
- Region
- Education
- Purchased Bike

Slicers allow users to filter the dashboard and explore different customer segments.

## 💡 Learning Outcomes

Through this project, I learned how to:

- Clean and prepare a dataset using Excel.
- Identify and remove duplicate records.
- Use Find and Replace for data standardization.
- Apply nested IF functions to create categories.
- Create and customize PivotTables.
- Build PivotCharts for data visualization.
- Add slicers to create an interactive dashboard.
- Interpret data and extract meaningful business insights.

## 🏁 Conclusion

This project helped me develop practical skills in Excel data cleaning, data analysis, PivotTables, PivotCharts, and dashboard creation.

The dashboard provides an interactive way to explore customer purchasing patterns based on income, age, and commute distance.

---

**Project Category:** Data Analytics | Excel Dashboard

**Created using:** Microsoft Excel
