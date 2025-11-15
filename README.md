# 🍽️ Zomato Sales Analysis — Python · MySQL · Power BI


## ✨ Why this project

Data without structure is noise. This project demonstrates the full lifecycle of a small-but-real dataset:

* Clean & transform raw CSV with Python
* Store and query the cleaned data in a relational store (MySQL)
* Build a production-feel dashboard in Power BI with KPIs, charts and filters
* Package everything in a neat GitHub repo so recruiters and hiring managers can review your code and visuals

---

## 📁 Repository Structure

```
Zomato-Sales-Analysis-Python-MySQL-PowerBI/
│
├── data/
│   └── zomato_raw.csv                # Raw file (small sample or link)
│
├── notebooks/
│   └── Zomato_Cleaning_EDA.ipynb     # EDA & visuals used during exploration
│
├── sql/
│   ├── create_database.sql           # DB creation script
│   └── create_table.sql              # Table schema
│
├── src/
│   ├── cleaning.py                   # Functions to clean & transform data
│   └── load_to_mysql.py              # Script to push cleaned data to MySQL
│
├── powerbi/
│   └── Zomato_Dashboard.pbix         # Power BI file (screenshots in README)
│
├── images/
│   └── dashboard_preview.png         # Dashboard preview screenshot
│
├── README.md                         # This file
└── requirements.txt
```



## 🧩 What’s included (high level)

* `cleaning.py` — robust cleaning for the `rate` column, trimming, normalizing `Yes`/`No`, handling missing values, and saving a final CSV
* `load_to_mysql.py` — idempotent loader that creates the table if absent, and inserts/updates rows safely
* `create_table.sql` — a production-like schema (auto-increment id, proper types) that matches cleaning.py outputs
* `Zomato_Cleaning_EDA.ipynb` — exploratory analysis used to discover features and visuals
* `Zomato_Dashboard.pbix` — a professional dashboard layout with KPIs, charts and slicers

---

## 📊 Dashboard highlights (what recruiters see at a glance)

* Top KPIs: Total Restaurants, Avg Rating, % Online Order, % Table Booking, Avg Cost, Total Votes
* Visuals: Rating vs Cost scatter, Avg Rating by Type, Online/Offline donut, Top 10 restaurants table
* Slicers: Restaurant Type, Online Order, Table Booking

---

## 🛠 How to reproduce the dataset cleaning (summary)

1. Remove `/5` suffix and convert `rate` to numeric
2. Normalize `online_order` and `book_table` to `Yes`/`No` (trim, upper/lower)
3. Rename `approx_cost(for two people)` → `approx_cost`
4. Save cleaned CSV as `data/zomato_cleaned.csv`


## 🧾 SQL queries included

* Average rating by `listed_in_type`
* Top 10 restaurants by votes
* % restaurants with `online_order = 'Yes'`
  (See `sql/` for the full set of queries used in analysis)



## 🤝 Contributing

Contributions, suggestions, and PRs welcome — feel free to open an issue or pull request.



## ✉️ Contact

**Your Name** — Adarsh Bardele

* Email: (mailto:adarsh626265@gmai.com)
* LinkedIn: (https:www.linkedin.com/in/adarsh-bardele-12a128253)

---


