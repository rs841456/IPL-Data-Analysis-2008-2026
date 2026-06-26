# 🏏 IPL Data Analysis 2008–2026

<div align="center">

![IPL Banner](08_Images/Executive_Dashboard.png)
![IPL Banner](08_Images/Player_Analysis.png)
![IPL Banner](08_Images/Team_Analysis.png)
![IPL Banner](08_Images/Venue_City_Analysis.png)

[![SQL](https://img.shields.io/badge/SQL-Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/sql-server)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com)
[![Python](https://img.shields.io/badge/Python-Data%20Cleaning-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)](LICENSE)
[![GitHub Stars](https://img.shields.io/github/stars/yourusername/IPL-Data-Analysis-2008-2026?style=for-the-badge)](.)

**An end-to-end data analysis project on Indian Premier League (IPL) cricket data spanning 19 seasons (2008–2026), covering 1,243 matches, 19 teams, 38 cities, and 321 unique Player of the Match winners.**

[📊 View Dashboard](#-power-bi-dashboard) · [🗄️ SQL Queries](#️-sql-analysis) · [📁 Project Structure](#-project-structure) · [🚀 Getting Started](#-getting-started)

</div>

---

## 📌 Project Overview

This project performs a **complete data analysis pipeline** on IPL cricket data:

| Stage | Tool | Output |
|-------|------|--------|
| 🗂️ Data Collection | CSV files (2008–2026) | 1,243 raw match records |
| 🧹 Data Cleaning | Python / Excel | Cleaned & standardized CSVs |
| 🔗 Data Merging | Python / Excel | Single merged dataset |
| 🗄️ SQL Analysis | MS SQL Server | 75+ queries, 10 views, 8 stored procedures |
| 📊 Visualization | Power BI | Interactive 5-page dashboard |
| 📝 Documentation | PDF / PPTX | Full project report & presentation |

---

## 📊 Dataset Summary

| Metric | Value |
|--------|-------|
| 📅 Seasons Covered | 19 (2008 – 2026) |
| 🏏 Total Matches | 1,243 |
| 🏟️ Total Venues | 60 |
| 🌆 Total Cities | 38 |
| 🏆 Total Teams | 19 |
| 🎖️ Unique POTM Winners | 321 |
| 📋 Dataset Columns | 31 |
| 🔍 Duplicate Records | 0 |

---

## 🔑 Key Insights

1. **🥇 Mumbai Indians** dominate with **155 wins** — a 12.47% win rate across all seasons.
2. **📉 Field First Strategy** — 66.4% of toss winners choose to field first, showing modern T20 teams prefer chasing.
3. **📈 Score Inflation** — Highest team score jumped from **221 (2007/08)** to **287 (2024)**, a ~30% increase.
4. **🎖️ AB de Villiers** holds the POTM record with **25 awards** — the highest in IPL history.
5. **🏙️ Mumbai** is the most active host city with **187 matches** — 15% of all IPL games.
6. **📆 Season Growth** — IPL expanded from 58 matches in 2008 to a consistent 74–76 match format from 2022 onward.

---

## 🗄️ SQL Analysis

> **75+ SQL queries** across 4 complexity levels with window functions, CTEs, stored procedures, and database views.

### Query Sections

| Section | Queries | Topics Covered |
|---------|---------|----------------|
| 🟢 Basic | 20 | COUNT, MIN, MAX, DISTINCT aggregates |
| 🔵 Intermediate | 20 | GROUP BY, HAVING, SUM, AVG, ORDER BY |
| 🟣 Advanced | 20 | RANK(), DENSE_RANK(), ROW_NUMBER(), LAG(), LEAD(), CTEs |
| 🟡 Business Insights | 15 | Win %, performance KPIs, trend analysis |

### Window Functions Used

```sql
-- Example: RANK() to rank teams by total wins
SELECT
    winner,
    COUNT(*) AS Total_Wins,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS Team_Rank
FROM ipl_matches
WHERE winner IS NOT NULL
GROUP BY winner;
```

### Database Objects Created

| Object Type | Count | Details |
|-------------|-------|---------|
| 📋 SQL Scripts | 7 | Database setup, import, verification, analysis |
| 👁️ Views | 10 | `vw_Team_Wins`, `vw_Season_Matches`, `vw_Player_Of_Match`, etc. |
| ⚙️ Stored Procedures | 8 | `sp_GetSeasonMatches`, `sp_GetTeamMatches`, `sp_TeamWins`, etc. |

### Top 10 Teams by Wins

| Rank | Team | Wins | Win % |
|------|------|------|-------|
| 🥇 1 | Mumbai Indians | 155 | 12.47% |
| 🥈 2 | Chennai Super Kings | 148 | 11.91% |
| 🥉 3 | Kolkata Knight Riders | 140 | 11.26% |
| 4 | Rajasthan Royals | 123 | 9.90% |
| 5 | Royal Challengers Bangalore | 114 | 9.17% |
| 6 | Sunrisers Hyderabad | 102 | 8.21% |
| 7 | Kings XI Punjab | 85 | 6.84% |
| 8 | Delhi Daredevils | 67 | 5.39% |
| 9 | Delhi Capitals | 58 | 4.67% |
| 10 | Gujarat Titans | 47 | 3.78% |

---

## 📈 Power BI Dashboard

The interactive Power BI dashboard (`.pbix`) contains **5 analytical pages**:

| Page | Visuals |
|------|---------|
| 🏠 Executive Summary | KPI cards — matches, seasons, teams, cities |
| 🏆 Team Analysis | Win comparison, toss decisions, win margins |
| 🏟️ Venue & City | City-wise match count, venue rankings |
| 🎖️ Player Analysis | POTM leaderboard, top performers |
| 📅 Season Trends | Year-on-year match growth, score evolution |

**DAX Measures included:** Win percentage, running totals, season-over-season change, average scores.

---

## 📁 Project Structure

```
IPL-Data-Analysis-2008-2026/
│
├── 📂 01_Raw_Data/                    # Original season-wise CSV files
│   ├── IPL_2008.csv
│   ├── IPL_2009.csv
│   ├── ...
│   └── IPL_2026.csv
│
├── 📂 02_Cleaned_Data/                # Cleaned & standardized CSVs
│   ├── IPL_2008_Clean.csv
│   ├── IPL_2009_Clean.csv
│   ├── ...
│   └── IPL_2026_Clean.csv
│
├── 📂 03_Merged_Data/                 # Final merged dataset
│   ├── IPL_2008_2026_Merged_Clean.xlsx
│   └── IPL_2008_2026_Merged_Clean.csv
│
├── 📂 04_SQL/                         # All SQL scripts and reports
│   ├── 01_Database.sql
│   ├── 02_Import_Flat_File.md
│   ├── 03_Data_Verification.sql
│   ├── 04_Basic_SQL.sql
│   ├── 05_Intermediate_SQL.sql
│   ├── 06_Advanced_SQL.sql
│   ├── 09_Views.sql
│   ├── 10_Stored_Procedures.sql
│   ├── IPL_SQL_Analysis_Report_Only_Queries_Answers.pdf
│   └── IPL_SQL_Analysis_Report_with_Queries.pdf
│
├── 📂 05_PowerBI/                     # Power BI files
│   ├── IPL_Dashboard.pbix
│   ├── DAX_Measures.txt
│   └── IPL_PowerBI_Guide.md
│
├── 📂 06_Documentation/               # Project reports & presentation
│   ├── Project_Report.pdf
│   ├── Project_Presentation.pptx
│   └── Project_Workflow.png
│
├── 📂 07_Images/                      # Dashboard screenshots
│   ├── Executive_Dashboard.png
│   ├── Team_Analysis.png
│   ├── Venue_City_Analysis.png
│   └── Player_Analysis.png
│
├── README.md                          # This file
├── LICENSE                            # MIT License
└── .gitignore                         # Git ignore rules
```

---

## 🚀 Getting Started

### Prerequisites

- **MS SQL Server** 2019 or later (for SQL scripts)
- **SQL Server Management Studio (SSMS)** 18+
- **Power BI Desktop** (for `.pbix` file)
- **Excel / Python** (for cleaned data exploration)

### Steps to Run

**1. Clone the Repository**
```bash
git clone https://github.com/yourusername/IPL-Data-Analysis-2008-2026.git
cd IPL-Data-Analysis-2008-2026
```

**2. Set Up the Database**
```sql
-- Run in SSMS
-- Step 1: Create the database
-- File: 04_SQL/01_Database.sql

-- Step 2: Import the merged CSV
-- Follow: 04_SQL/02_Import_Flat_File.md

-- Step 3: Verify data
-- File: 04_SQL/03_Data_Verification.sql
```

**3. Run SQL Analysis**
```sql
-- Run files in this order:
-- 04_SQL/04_Basic_SQL.sql
-- 04_SQL/05_Intermediate_SQL.sql
-- 04_SQL/06_Advanced_SQL.sql
-- 04_SQL/09_Views.sql
-- 04_SQL/10_Stored_Procedures.sql
```

**4. Open Power BI Dashboard**
- Open `05_PowerBI/IPL_Dashboard.pbix` in Power BI Desktop
- Refer to `05_PowerBI/IPL_PowerBI_Guide.md` for setup instructions

---

## 📊 Sample Visualizations

| Dashboard | Preview |
|-----------|---------|
| Executive Summary | ![Executive](07_Images/Executive_Dashboard.png) |
| Team Analysis | ![Teams](07_Images/Team_Analysis.png) |
| Venue & City | ![Venue](07_Images/Venue_City_Analysis.png) |
| Player Analysis | ![Players](07_Images/Player_Analysis.png) |

---

## 🛠️ Tools & Technologies

<div align="center">

| Tool | Purpose | Version |
|------|---------|---------|
| ![SQL](https://img.shields.io/badge/-MS%20SQL%20Server-CC2927?logo=microsoftsqlserver&logoColor=white) | Database & querying | 2019+ |
| ![Power BI](https://img.shields.io/badge/-Power%20BI-F2C811?logo=powerbi&logoColor=black) | Data visualization | Latest |
| ![Excel](https://img.shields.io/badge/-Excel-217346?logo=microsoftexcel&logoColor=white) | Data merging & review | 2021+ |
| ![Python](https://img.shields.io/badge/-Python-3776AB?logo=python&logoColor=white) | Data cleaning | 3.10+ |
| ![Git](https://img.shields.io/badge/-Git-F05032?logo=git&logoColor=white) | Version control | Latest |

</div>

---

## 📋 SQL Quick Reference

### Stored Procedures

```sql
-- Get all matches for a season
EXEC sp_GetSeasonMatches @Season = '2024';

-- Get matches for a specific team
EXEC sp_GetTeamMatches @Team = 'Chennai Super Kings';

-- Get POTM matches for a player
EXEC sp_GetPlayerAwards @Player = 'V Kohli';

-- Summary reports
EXEC sp_TeamWins;
EXEC sp_SeasonSummary;
EXEC sp_VenueSummary;
```

### Useful Views

```sql
SELECT * FROM vw_Team_Wins;
SELECT * FROM vw_Season_Matches;
SELECT * FROM vw_Player_Of_Match;
SELECT * FROM vw_Team1_Performance;
SELECT * FROM vw_Toss_Decision;
```

---

## 📄 Documentation

| Document | Description |
|----------|-------------|
| 📑 `Project_Report.pdf` | Complete project documentation |
| 📊 `Project_Presentation.pptx` | 11-slide visual presentation |
| 🔄 `Project_Workflow.png` | End-to-end pipeline diagram |
| 🗄️ `IPL_SQL_Analysis_Report_with_Queries.pdf` | All 75+ queries with results |
| 📋 `IPL_PowerBI_Guide.md` | Power BI setup & usage guide |

---

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-analysis`)
3. Commit your changes (`git commit -m 'Add season 2027 data'`)
4. Push to the branch (`git push origin feature/new-analysis`)
5. Open a Pull Request

---

## 📜 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgements

- IPL match data sourced from publicly available cricket datasets
- Inspired by the passion for cricket analytics and data storytelling
- Built as a complete portfolio project showcasing SQL, Power BI, and data engineering skills

---

<div align="center">

**⭐ If you found this project useful, please give it a star!**

Made with ❤️ for Cricket & Data Analytics

</div>
