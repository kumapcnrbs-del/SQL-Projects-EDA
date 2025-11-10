# 🧠 Exploratory Data Analysis (EDA) — MS SQL Server + Python

## 📋 Project Overview
This project demonstrates **Exploratory Data Analysis (EDA)** on a retail dataset using:
- **MS SQL Server** for data extraction and aggregation
- **Python (Pandas, Seaborn, Matplotlib)** for cleaning, visualization, and insights

---

## ⚙️ Tech Stack
| Tool / Language | Purpose |
|------------------|----------|
| **MS SQL Server** | Querying and aggregation |
| **Python** | Data manipulation |
| **Pandas, NumPy** | Data analysis |
| **Matplotlib, Seaborn** | Visualization |
| **Jupyter Notebook** | Analysis environment |

---

## 📊 Dataset
**Dataset name:** `OnlineRetail.csv`

| Column | Description |
|---------|-------------|
| `InvoiceNo` | Unique invoice number |
| `StockCode` | Product code |
| `Description` | Product description |
| `Quantity` | Quantity purchased |
| `InvoiceDate` | Date of purchase |
| `UnitPrice` | Unit price |
| `CustomerID` | Customer identifier |
| `Country` | Country of purchase |

---

## 🧩 SQL Analysis (MS SQL Server)
All queries are available in `sql/EDA_SQL_Queries_MSSQL.sql`.

Example:
```sql
-- Monthly revenue trend
SELECT 
    FORMAT(InvoiceDate, 'yyyy-MM') AS Month,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM RetailSales
GROUP BY FORMAT(InvoiceDate, 'yyyy-MM')
ORDER BY Month;
```

---

## 🐍 Python Analysis
Notebook: `notebooks/EDA_Retail_Python.ipynb`

Steps performed:
1. Connect to MS SQL Server using `pyodbc`
2. Load data into Pandas
3. Clean data (remove nulls, invalid records)
4. Perform EDA & visualizations
5. Customer segmentation (RFM analysis)

Example:
```python
import pandas as pd
import seaborn as sns
import matplotlib.pyplot as plt

sns.histplot(df['TotalAmount'], bins=50, kde=True)
plt.title('Distribution of Transaction Amounts')
plt.show()
```

---

## 📈 Key Insights
- Sales peaked during **Q4 (holiday season)**
- **Top 5% of customers** generated ~40% of total revenue
- **UK** contributed 90% of total sales
- Detected **negative quantities** (possible returns/refunds)

---

## 🧾 Reports
All reports are in `reports/`:
- `EDA_Report.docx` — Word summary
- `EDA_Report.pdf` — PDF version with insights and next steps

---

## 📦 Deliverables
| File | Description |
|------|--------------|
| `EDA_SQL_Queries_MSSQL.sql` | SQL EDA scripts |
| `EDA_Retail_Python.ipynb` | Jupyter Notebook |
| `EDA_Report.docx` | Word summary |
| `EDA_Report.pdf` | PDF summary |

---

## 🧭 Future Enhancements
- Automate SQL → Python → Power BI pipeline
- Build predictive models for sales forecasting
- Add customer segmentation dashboard

---

## 🧑‍💻 Author
**Pradeep Kumar**  
📍 Delhi, India  
📧 kumapcnrbs@gmail.com  
🔗 [Tableau Public](https://public.tableau.com/app/profile/pradeep.kumar1408/vizzes)  
🔗 [GitHub Projects](https://github.com/kumapcn/Tableau-Projects)

---

## 🪄 How to Run
1. Clone this repository  
   ```bash
   git clone https://github.com/yourusername/EDA_MSSQL_Python_Project.git
   cd EDA_MSSQL_Python_Project
   ```

2. Create virtual environment and install dependencies  
   ```bash
   pip install -r requirements.txt
   ```

3. Update SQL connection in notebook:  
   ```python
   conn = pyodbc.connect('Driver={SQL Server};Server=YOUR_SERVER;Database=YOUR_DB;Trusted_Connection=yes;')
   ```

4. Run the notebook:  
   ```bash
   jupyter notebook notebooks/EDA_Retail_Python.ipynb
   ```

---

## 📚 Requirements
```
pandas
numpy
matplotlib
seaborn
pyodbc
```

---

## 🏁 Conclusion
This project demonstrates how **MS SQL Server and Python** together can perform powerful, scalable **Exploratory Data Analysis (EDA)** for data-driven business insights.
