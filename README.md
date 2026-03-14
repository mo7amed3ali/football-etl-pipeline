# Football Analytics ETL Pipeline 🏆

A data engineering project that extracts, transforms, and loads football match data from 11 European leagues into SQL Server for analysis.

##  Dataset
- 25,979 matches across 11 European leagues
- Seasons from 2008/2009 to 2015/2016
- Source: [European Soccer Database - Kaggle](https://www.kaggle.com/datasets/hugomathien/soccer)

## 🛠️ Tech Stack
- **Python** - ETL Pipeline
- **Pandas** - Data cleaning and transformation
- **SQL Server** - Data warehouse
- **SQLAlchemy** - Python to SQL Server connection
- **Jupyter Notebook** - Analysis and documentation

##  Pipeline Architecture
```
Extract → Transform → Load → Analyze
SQLite CSV → Python/Pandas → SQL Server → SQL Queries
```

##  Key Insights
- 🇳🇱 Dutch Eredivisie has the highest average goals per match (3.08)
- 󠁧󠁢󠁥 Manchester United leads Premier League home wins (116 wins)
-  Home advantage is real: 45.87% of matches won by home team
-  Season 2013/2014 had the highest average goals (2.77)

##  Project Structure
```
Football Analytics ETL Pipeline/
│
├── notebooks/
│   └── football_analysis.ipynb
│
├── sql/
│   └── analysis.sql
│
├── src/
│
└── README.md
```

##  How to Run
1. Download dataset from Kaggle
2. Open `notebooks/football_analysis.ipynb`
3. Update the database path
4. Run all cells
5. Open SQL Server and run queries from `sql/analysis.sql`