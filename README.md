# Enterprise Sales & Financial Analytics (AtliQ Hardware)
End-to-end enterprise data analytics project analyzing 1.4M+ rows of sales data using Advanced SQL (CTEs, Stored Procedures, Window Functions) and Python to drive business and channel strategy.

**The SQL script for enterprise views and stored procedures is available here:**  [Enterprise_Views_and_Procedures.sql](Enterprise_Views_and_Procedures.sql)

**You can view the notebook here** : [eda-sql.ipynb](eda-sql.ipynb)


---

## 📌 Project Overview
This project involves an end-to-end exploratory data analysis (EDA) and database architecture build for a hardware company's enterprise data warehouse. The goal was to extract actionable business insights regarding year-over-year sales growth, seasonal trends, product performance, and distribution channel profitability. 

By structuring the backend database and querying over **1.4 million rows** of transactional data, this analysis provides data-driven recommendations to optimize inventory during peak seasons and improve channel-specific discount strategies.

---

## 🛠️ Tech Stack & Tools
* **Database Engine:** MySQL
* **Programming Language:** Python
* **Libraries Used:** Pandas, NumPy, Matplotlib, SQLAlchemy, PyMySQL
* **Database Architecture:** CTEs, Database Views, Window Functions, Stored Procedures, Aggregations, Data Wrangling

---

## 📂 Repository Contents
* **`Enterprise_Views_and_Procedures.sql`**: The backend SQL architecture containing automated Views for Net Sales calculations, Stored Procedures for dynamic reporting, and advanced Window Functions for product ranking.
* **`eda-sql.ipynb`**: The frontend Python notebook that connects to the MySQL database, extracts the data, and visualizes the findings.
* **`images/`**: Directory containing visualizations generated from the analysis.

---

## 📊 Key Business Questions Answered
1. **Year-Over-Year Growth:** What is the total sold quantity for each fiscal year, and what is the growth trajectory?
2. **Seasonal Trends:** Which quarter in 2021 generated the maximum sold quantity?
3. **Product Performance:** What are the Top 5 products in each division based on total sold quantity in 2021?
4. **Channel Contribution:** Which distribution channels (Retailer, Direct, Distributor) brought in the most gross sales in 2021, and what is their percentage breakdown?

---

## 💡 Executive Insights & Recommendations

* **Exponential Sales Growth:** The business is experiencing >100% year-over-year growth in sold quantity.
  <img width="630" height="422" alt="Image" src="https://github.com/user-attachments/assets/fdeabc82-7488-4e60-976b-3133de8ce2f9" />
  
* **Q1 Peak Seasonality:** Quarter 1 drives the highest sales volume globally (aligned with major festive seasons).
<img width="665" height="425" alt="Image" src="https://github.com/user-attachments/assets/b56eaa97-15a6-4948-9f46-8b60407d8dd9" />

  * *Recommendation:* Supply chain and warehouse inventory must be aggressively stocked prior to Q1 to prevent stockouts of high-velocity items.

* **Retailers Dominate Revenue:** Retailers contribute **73.2%** of total gross sales ($1.2B+), while Direct (AtliQ Stores) lag significantly at **15.5%**.
  <img width="539" height="362" alt="Image" src="https://github.com/user-attachments/assets/9e1efd20-56ec-4651-8b5c-a4f72c463d40" />

  * *Recommendation:* Implement strategic, volume-based pre-invoice deductions (discounts) for top-performing retail partners to secure shelf space. Concurrently, conduct a root-cause analysis on Direct store underperformance to improve direct-to-consumer margins.
