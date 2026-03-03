🏏 Cricket Match Data Analysis

SQL + Power BI End-to-End Data Analytics Project

📖 Project Overview
This project focuses on analyzing professional cricket match data using:

Power Query (Data Cleaning & Transformation)

MySQL (Data Exploration & SQL Analysis)
Power BI (Interactive Dashboard & Insights)

The objective was to transform raw match-level data into meaningful business insights using industry-standard analytics workflow.

🛠 Tools & Technologies Used

Power BI Desktop

Power Query Editor

MySQL

DAX (Data Analysis Expressions)

CSV Dataset

🔄 Project Workflow

1️⃣ Data Cleaning (Power Query)
Removed null and blank records

Standardized column names

Corrected data types (Date, Whole Number, Text)

Validated match results consistency
Removed unnecessary columns

Ensured no duplicate match IDs
Handled missing toss decisions and match results

Final Output: Cleaned dataset ready for SQL & Power BI

2️⃣ SQL Data Analysis

After cleaning, the dataset was imported into MySQL for analytical querying.

Key SQL Analysis Performed:

Total matches played per season

Season-wise top performing team

Toss impact on match outcome

Most successful teams overall

Venue-wise match distribution

Batting first vs chasing win analysis

Season ranking using GROUP BY and ORDER BY

Top team per season using ranking logic

These queries helped validate trends before dashboard development.

3️⃣ Power BI Dashboard Development

The cleaned dataset was loaded into Power BI to build an interactive dashboard.

Key Measures Created (DAX)

Total Matches

Total Seasons

Total Cities

Total Venues

Toss Win %

Total Wins

Season-wise Team Ranking (RANKX logic)

📊 Dashboard Pages

📍 Page 1 — Overview Dashboard

KPI Cards (Matches, Seasons, Cities, Venues)

Toss Win Percentage

Matches Played per Season (Trend Analysis)

Total Wins by Team (Bar Chart)

📍 Page 2 — Team & Toss Analysis

Toss Decision Distribution (Bat vs Field)

Toss Winner vs Match Winner Comparison
Venue-wise Match Distribution

Team Performance by Venue (Matrix)

📈 Key Insights Generated

Toss win does not significantly guarantee match victory (close to ~50% impact).

Teams often prefer fielding after winning the toss.

Certain teams dominate specific seasons consistently.

Match distribution varies significantly across venues.

Both batting first and chasing wins are nearly balanced, showing competitive formats.

Some venues host a significantly higher number of matches.

🎯 Business Understanding

This project demonstrates:

End-to-end data analytics workflow

Data cleaning & validation

SQL analytical thinking

Advanced DAX ranking logic

Interactive dashboard storytelling

Insight-driven reporting
