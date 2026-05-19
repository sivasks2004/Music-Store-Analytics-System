#  Music Store Analytics System

A SQL-based Music Store Analytics project developed using **MySQL** to analyze customer behavior, sales performance, music trends, and artist popularity from a fictional music database.

This project demonstrates real-world SQL concepts including joins, aggregations, subqueries, Common Table Expressions (CTEs), and window functions to solve business problems using data analytics.

---

#  Project Overview

The Music Store Analytics System is designed to analyze music store data and generate valuable business insights related to:

- Customer purchasing behavior
- Popular music genres
- Artist performance
- Sales trends
- Revenue analysis
- Country-wise customer insights

The project focuses on improving SQL problem-solving skills through real-time analytical scenarios.

---

#  Features

## 👥 Customer Analytics
- Identify top customers
- Analyze customer spending
- Country-wise customer insights

##  Sales Analytics
- Total revenue generation
- Highest invoice totals
- Best-performing cities and countries

##  Music Analytics
- Most popular genres
- Top rock artists
- Longest tracks analysis

##  Business Insights
- Best city for promotional events
- Genre popularity by country
- Top spending customers by country

---

#  Technologies Used

| Technology | Description |
|---|---|
| MySQL | Database Management |
| SQL | Query Language |
| MySQL Workbench | Database Modeling & Query Execution |

---

#  Database Tables

| Table Name | Description |
|---|---|
| employee | Employee information |
| customer | Customer details |
| invoice | Invoice and billing details |
| invoice_line | Invoice item details |
| track | Track information |
| album | Album details |
| artist | Artist information |
| genre | Music genres |
| media_type | Media type details |
| playlist | Playlist information |
| playlist_track | Playlist-track mapping |

---

#  Database Relationships

- One customer can have multiple invoices
- One invoice contains multiple invoice lines
- One artist can have multiple albums
- One album contains multiple tracks
- Tracks belong to genres and media types
- Playlists can contain multiple tracks

---

#  SQL Concepts Used

- Joins
- Aggregate Functions
- Group By & Having
- Subqueries
- CTEs (Common Table Expressions)
- Window Functions
- Ranking Functions
- Sorting & Filtering

---

#  Business Problems Solved

The project includes SQL queries for:

##  Easy Level Queries
- Most senior employee
- Countries with the most invoices
- Top 3 invoice totals
- Best city for promotional events
- Highest spending customer

##  Moderate Level Queries
- Customers who listen to Rock music
- Top 10 Rock artists
- Tracks longer than average duration

##  Advanced Level Queries
- Customer spending on each artist
- Most popular genre by country
- Top-spending customer by country

The project instructions and objectives were defined as part of the SQL analytics assignment. :contentReference[oaicite:0]{index=0}

---

# 📌 Sample SQL Queries

## 1️ Find the Most Senior Employee

```sql
SELECT *
FROM employee
ORDER BY levels DESC
LIMIT 1;
```

---

## 2️ Countries with the Most Invoices

```sql
SELECT billing_country,
       COUNT(*) AS total_invoices
FROM invoice
GROUP BY billing_country
ORDER BY total_invoices DESC;
```

---

## 3️ Top 3 Invoice Totals

```sql
SELECT total
FROM invoice
ORDER BY total DESC
LIMIT 3;
```

---

## 4️ Customer Who Spent the Most Money

```sql
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(i.total) AS total_spent
FROM customer c
JOIN invoice i
ON c.customer_id = i.customer_id
GROUP BY c.customer_id,
         c.first_name,
         c.last_name
ORDER BY total_spent DESC
LIMIT 1;
```

---

## 5️ Top 10 Rock Artists

```sql
SELECT ar.name,
       COUNT(t.track_id) AS total_tracks
FROM artist ar
JOIN album al
ON ar.artist_id = al.artist_id
JOIN track t
ON al.album_id = t.album_id
JOIN genre g
ON t.genre_id = g.genre_id
WHERE g.name = 'Rock'
GROUP BY ar.name
ORDER BY total_tracks DESC
LIMIT 10;
```

---

#  Database Schema

Add your schema image here:

```markdown
![Music Database Schema](project-images/MusicDatabaseSchema.png)
```

---

#  Project Structure

```bash
Music-Store-Analytics/
│
├── SQL Queries/
│   ├── Easy_Level_Queries.sql
│   ├── Moderate_Level_Queries.sql
│   └── Advanced_Level_Queries.sql
│
├── Dataset/
│   ├── album.csv
│   ├── artist.csv
│   ├── customer.csv
│   └── ...
│
├── project-images/
│   └── MusicDatabaseSchema.png
│
├── README.md
└── MusicStoreAnalytics.sql
```

---

#  Learning Outcomes

This project helped improve:

- Advanced SQL Query Writing
- Database Analytics
- Query Optimization
- Business Intelligence Concepts
- Data Analysis Skills
- Relational Database Understanding

---

#  Future Enhancements

- Power BI Dashboard Integration
- Real-time Music Recommendation Analysis
- Customer Segmentation
- Genre Trend Prediction
- Web Dashboard Integration

---

#  How to Run the Project

## Step 1: Install MySQL

Install:
- MySQL Server
- MySQL Workbench

---

## Step 2: Create Database

```sql
CREATE DATABASE Music_Store_Analytics;
USE Music_Store_Analytics;
```

---

## Step 3: Import SQL File

Import the provided `.sql` file into MySQL Workbench.

---

## Step 4: Execute Queries

Run SQL queries and analyze business insights.

---

#  Author

## Siva K

- MCA Student – Kongu Engineering College
- Interested in SQL, Power BI, Data Analytics, and Full Stack Development

---

#  Conclusion

The Music Store Analytics System is a real-world SQL analytics project focused on extracting meaningful business insights from music sales data. The project demonstrates strong SQL skills, analytical thinking, and database management concepts suitable for internships, placements, and professional portfolios.

---
