# 📊 Netflix Movies & TV Shows Data Analysis (SQL Project)

## 📌 Project Overview
This project analyzes the Netflix dataset using SQL to extract insights about content distribution, trends, and patterns.

The goal is to demonstrate strong SQL skills including:
- Data Cleaning
- Data Exploration
- Advanced Queries
- Business Insights

---

## 📁 Dataset Information
The dataset contains ~9000 records of Netflix content with the following columns:

- show_id
- type (Movie / TV Show)
- title
- director
- cast
- country
- date_added
- release_year
- rating
- duration
- listed_in (genre)
- description

---

## 🛠️ Data Cleaning Steps
- Handled NULL values using 'Unknown'
- Converted `date_added` to DATE format (`date_added_new`)
- Trimmed unwanted spaces
- Checked for duplicates

---

## 🔍 Key SQL Analysis

### ✅ Basic Analysis
- Total number of titles
- Movies vs TV Shows distribution
- Most common ratings
- Content added per year
- Top countries with most content

### ✅ Intermediate Analysis
- Movies released per year
- Top directors
- Most frequent actors (basic grouping)
- Popular genres
- Average movie duration
- Content added in last 5 years

### ✅ Advanced Analysis
- Country with most comedy movies
- Actor-director overlap
- Year with highest content addition
- Genre trends over time

---

## 📈 Business Insights

- Netflix has more **Movies than TV Shows**
- Content growth increased rapidly after **2015**
- **USA and India** contribute the most content
- Most content falls under **TV-MA / TV-14 ratings**
- Netflix is gradually increasing **TV Show production**

---

## ⚠️ Limitations
- `cast` and `listed_in` contain multiple values in a single column
- Proper normalization or splitting would improve accuracy

---

## 🚀 Tools Used
- MySQL (or any SQL RDBMS)

---

## 📌 Conclusion
This project showcases how SQL can be used to clean, analyze, and derive insights from real-world datasets, making it suitable for data analyst roles.