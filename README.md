## 📌 Project Overview
This project involves an end-to-end exploratory data analysis (EDA) and database architecture build for a hardware company's enterprise data warehouse. The goal was to extract actionable business insights regarding year-over-year sales growth, seasonal trends, product performance, and distribution channel profitability. 

By structuring the backend database and querying over **1.4 million rows** of transactional data, this analysis provides data-driven recommendations to optimize inventory during peak seasons and improve channel-specific discount strategies.

## 🛠️ Tech Stack & Tools
* **Database Engine:** MySQL
* **Programming Language:** Python
* **Libraries Used:** Pandas, NumPy, Matplotlib, SQLAlchemy, PyMySQL
* **Database Architecture:** CTEs, Database Views, Window Functions, Stored Procedures, Aggregations, Data Wrangling

## 📂 Repository Contents
* **`Enterprise_Views_and_Procedures.sql`**: The backend SQL architecture containing automated Views for Net Sales calculations, Stored Procedures for dynamic reporting, and advanced Window Functions for product ranking.
* **`8.15_eda-sql-atliq.ipynb`**: The frontend Python notebook that connects to the MySQL database, extracts the data, and visualizes the findings.
* **`images/`**: Directory containing visualizations generated from the analysis.

## 📊 Key Business Questions Answered
1. **Year-Over-Year Growth:** What is the total sold quantity for each fiscal year, and what is the growth trajectory?
2. **Seasonal Trends:** Which quarter in 2021 generated the maximum sold quantity?
3. **Product Performance:** What are the Top 5 products in each division based on total sold quantity in 2021?
4. **Channel Contribution:** Which distribution channels (Retailer, Direct, Distributor) brought in the most gross sales in 2021, and what is their percentage breakdown?

## 💡 Executive Insights & Recommendations

* **Exponential Sales Growth:** The business is experiencing >100% year-over-year growth in sold quantity. 
* **Q1 Peak Seasonality:** Quarter 1 drives the highest sales volume globally (aligned with major festive seasons). 
  * *Recommendation:* Supply chain and warehouse inventory must be aggressively stocked prior to Q1 to prevent stockouts of high-velocity items.
* **Retailers Dominate Revenue:** Retailers contribute **73.2%** of total gross sales ($1.2B+), while Direct (AtliQ Stores) lag significantly at **15.5%**.
  * *Recommendation:* Implement strategic, volume-based pre-invoice deductions (discounts) for top-performing retail partners to secure shelf space. Concurrently, conduct a root-cause analysis on Direct store underperformance to improve direct-to-consumer margins.
