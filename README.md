# Olist Brazilian E-Commerce: End-to-End Business Intelligence & Customer Analytics

An end-to-end data analytics project analyzing 100,000+ orders from the Olist Brazilian E-Commerce dataset using **Python, SQLite, Statistical Hypothesis Testing, and Power BI**.

## Tech Stack
- **Data Engineering & SQL:** Python (Pandas, NumPy), SQLite (`olist.db`)
- **Statistical Analysis:** SciPy (Hypothesis testing on delivery delays vs. review scores)
- **Customer Analytics:** RFM Segmentation, Monthly Cohort Retention, Margin-Adjusted CLV
- **Business Intelligence:** Power BI Desktop (Custom Dark JSON Theme, DAX, Interactive Slicers)

## Project Architecture
1. **Phase 1 — Data Engineering & SQL:** Cleaned 9 raw relational CSV tables, built a normalized local SQLite database, and wrote business SQL queries.
2. **Phase 2 — EDA & Hypothesis Testing:** Analyzed revenue trends, payment mix, and statistically validated the impact of late deliveries on 1-star reviews.
3. **Phase 3 — Customer Analytics:** Engineered delivery SLA features, segmented buyers via RFM, built a 12-month cohort retention matrix, and estimated CLV.
4. **Phase 4 — 4-Page Power BI Dashboard:** Built an interactive obsidian-and-gold executive report with cross-filtering and dynamic inspector cards.

## Dashboard Overview (4-Page Power BI Report)

- **Page 1 — Executive Overview:** Tracks total GMV, order volume, AOV, payment mix, monthly revenue trends, and a 4-hour/day-of-week order heatmap.
- **Page 2 — Customer & RFM Analytics:** Breaks down buyer segments, repeat purchase rate, margin-adjusted CLV, and a 12-month cohort retention matrix with a dynamic segment inspector.
- **Page 3 — Logistics & SLA Performance:** Monitors on-time delivery (OTD) rate, transit duration vs. promised SLA, the 5-star delay cliff, and state-level delivery performance.
- **Page 4 — Products & Sellers (Pareto 80/20):** Highlights category revenue concentration, cumulative GMV share, active sellers, and a category focus inspector.

<!-- Uncomment these lines once screenshots are added to the images/ folder
### 1. Executive Overview
![Executive Overview](images/page1_executive.png)

### 2. Customer & RFM Analytics
![Customer & RFM](images/page2_customers_rfm.png)

### 3. Logistics & SLA Performance
![Logistics & SLA](images/page3_logistics_sla.png)

### 4. Products & Sellers (Pareto 80/20)
![Products & Sellers](images/page4_products_sellers.png)
-->

## How to Reproduce
1. Download the [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) from Kaggle and place the 9 CSVs in `data/raw/`.
2. Install dependencies: `pip install -r requirements.txt`
3. Run the Jupyter notebooks in `notebooks/` sequentially (`01` → `02` → `03`) to generate `olist.db` and the BI-ready CSVs in `data/processed/`.
4. Open `bi_and_excel/olist_dashboard.pbix` in Power BI Desktop and refresh the data source path.