# 📊 Layoffs Data Cleaning & Exploratory Data Analysis (SQL)

## 📌 Project Overview
This project focuses on cleaning and analyzing a real-world layoffs dataset using SQL. The objective is to transform raw data into a clean, reliable dataset and perform exploratory data analysis (EDA) to uncover trends and insights across companies, industries, countries, and time periods.

## 🛠️ Technologies Used
- SQL (MySQL)
- Window Functions
- Common Table Expressions (CTEs)
- Aggregate Functions
- Data Cleaning Techniques

## 📂 Dataset
The dataset contains information about:
- Company Name
- Industry
- Location
- Country
- Total Employees Laid Off
- Percentage Laid Off
- Funding Raised
- Company Stage
- Date of Layoffs

## 🔹 Data Cleaning Process
### 1. Removing Duplicates
- Created a staging table.
- Used `ROW_NUMBER()` to identify duplicate records.
- Removed duplicate entries.

### 2. Standardizing Data
- Trimmed extra spaces.
- Standardized industry and country names.
- Converted dates into proper SQL date format.

### 3. Handling Missing Values
- Replaced blank values with NULL.
- Filled missing industry values where possible.
- Removed unusable records with insufficient data.

### 4. Final Dataset Preparation
- Removed temporary columns.
- Prepared a clean dataset for analysis.

## 🔍 Exploratory Data Analysis (EDA)
- Company-wise layoffs analysis
- Industry-wise layoffs analysis
- Country-wise layoffs analysis
- Yearly and monthly trends
- Funding and business stage analysis
- Ranking top companies using `DENSE_RANK()`

## 📈 Key SQL Concepts Used
- CTEs
- Window Functions (`ROW_NUMBER`, `DENSE_RANK`)
- Aggregate Functions (`SUM`, `MIN`, `MAX`)
- Date Functions
- Joins
- Data Standardization

## 📁 Project Structure
```
├── layoffs.csv
├── Data analysis.sql
├── EDA.sql
└── README.md
```

## 🚀 Learning Outcomes
- Data Cleaning using SQL
- Handling Missing Values
- Data Standardization
- Exploratory Data Analysis
- Advanced SQL Query Writing
- Window Functions and Ranking

## 👨‍💻 Author
**Mishti Kalra**

Electronics & Communication Engineering Student  
Interested in Data Analytics, SQL, and VLSI Design

---

⭐ If you found this project useful, consider giving it a star on GitHub.
