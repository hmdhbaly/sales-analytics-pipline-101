# 📊 Sales Analytics Pipeline — From Kaggle to Power BI

> A complete end-to-end Data Analyst project: raw data ingestion, Python cleaning, PostgreSQL storage, SQL analysis, and interactive Power BI dashboarding.

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Tech Stack](#️-tech-stack)
- [Dataset](#-dataset)
- [Pipeline Architecture](#️-pipeline-architecture)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [Pipeline Phases](#-pipeline-phases)
- [SQL Views & KPIs](#-sql-views--kpis)
- [Power BI Dashboard](#-power-bi-dashboard)
- [Key Business Insights](#-key-business-insights)
- [Evaluation Criteria](#-evaluation-criteria)
- [Recommended Timeline](#-recommended-timeline)
- [Author](#-author)

---

## 🎯 Overview

This project simulates the daily work of a **Junior Data Analyst** joining a fictional retail company (Superstore). Starting from raw transactional data on Kaggle, the goal is to build a complete analytics pipeline — from data collection to an executive-level Power BI dashboard — covering all phases of the data lifecycle.

**Key skills demonstrated:**
- Data wrangling with Python & Pandas
- Relational database design with PostgreSQL
- Advanced SQL analysis (aggregations, CTEs, views)
- Business Intelligence dashboarding with Power BI & DAX
- Professional project versioning with Git/GitHub

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| Python | 3.11+ | Data exploration & cleaning |
| Pandas / NumPy | Latest | DataFrame manipulation |
| Jupyter Notebook | Latest | Interactive analysis environment |
| PostgreSQL | 16.x | Relational data storage |
| DBeaver | Community | SQL client & CSV import |
| Power BI Desktop | Latest | Interactive dashboarding |
| DAX | — | KPI measures & calculated fields |
| Git / GitHub | — | Version control & portfolio hosting |

---

## 📦 Dataset

**Source:** [Kaggle — Sample Superstore Sales](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

| Property | Value |
|----------|-------|
| Rows | ~9,994 transactions |
| Original columns | 21 |
| Enriched columns (after cleaning) | 31 |
| Coverage period | 2019 – 2022 |
| Geography | United States (4 regions, 49 states) |

**Core fields:** `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`, `Customer ID`, `Segment`, `Region`, `Category`, `Sub-Category`, `Sales`, `Quantity`, `Discount`, `Profit`

**Engineered features (added during cleaning):**

| New Column | Description |
|------------|-------------|
| `shipping_days` | Days between order and shipment |
| `order_year / month / quarter` | Temporal breakdowns |
| `profit_margin` | Profit ÷ Sales × 100 |
| `net_sales` | Sales after discount |
| `revenue_per_unit` | Sales ÷ Quantity |
| `is_profitable` | Boolean flag (Profit > 0) |
| `discount_tier` | Categorized discount range |

---

## 🏗️ Pipeline Architecture

```
┌─────────────────────────────────────────────┐
│  LAYER 1 — SOURCE (Kaggle)                  │
│  sample_superstore.csv  →  Raw data         │
└──────────────────────┬──────────────────────┘
                       │  Python / Pandas
┌──────────────────────▼──────────────────────┐
│  LAYER 2 — PREPARATION (Jupyter Notebook)   │
│  Cleaning · Transformation · Enrichment     │
│  sales_cleaned.csv  →  Structured data      │
└──────────────────────┬──────────────────────┘
                       │  CSV Import
┌──────────────────────▼──────────────────────┐
│  LAYER 3 — STORAGE (PostgreSQL)             │
│  Table: public.sales                        │
│  Views: v_sales_kpis, v_sales_by_region…    │
└──────────────────────┬──────────────────────┘
                       │  DirectQuery / Import
┌──────────────────────▼──────────────────────┐
│  LAYER 4 — VISUALIZATION (Power BI)         │
│  5-page dashboard · KPI Cards · DAX Measures│
└──────────────────────┬──────────────────────┘
                       │  Git push
┌──────────────────────▼──────────────────────┐
│  LAYER 5 — PUBLICATION (GitHub)             │
│  Portfolio repository · README · Docs       │
└─────────────────────────────────────────────┘
```

---

## 📁 Project Structure

```
sales-analytics-pipeline/
│
├── data/
│   ├── raw/                        # Original Kaggle dataset (read-only)
│   │   └── sample_superstore.csv
│   └── processed/                  # Python-cleaned dataset
│       └── sales_cleaned.csv
│
├── notebooks/                      # Jupyter Notebooks
│   ├── 01_exploration.ipynb        # EDA — structure, stats, missing values
│   └── 02_cleaning.ipynb           # Cleaning, transformation, export
│
├── sql/                            # SQL scripts
│   ├── 01_create_table.sql         # Table creation & indexes
│   ├── 02_analysis_queries.sql     # 10 business analysis queries
│   └── 03_views.sql                # 8 reusable analytical views
│
├── powerbi/                        # Power BI files
│   └── sales_dashboard.pbix
│
├── docs/                           # Documentation & screenshots
│   ├── architecture.png
│   └── dashboard_preview.png
│
├── .gitignore
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- Python 3.11+
- PostgreSQL 16.x (port 5432, password: `admin123`)
- DBeaver Community
- Power BI Desktop (Windows only)
- Git

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/YourUsername/sales-analytics-pipeline.git
cd sales-analytics-pipeline

# 2. Install Python dependencies
pip install pandas numpy openpyxl sqlalchemy psycopg2-binary jupyter

# 3. Launch Jupyter
jupyter notebook
```

### Database Setup

```bash
# Connect to PostgreSQL and create the database
psql -U postgres
CREATE DATABASE sales_analytics WITH ENCODING='UTF8';
```

Then run the SQL scripts in order from DBeaver:
1. `sql/01_create_table.sql`
2. Import `data/processed/sales_cleaned.csv` into `public.sales`
3. `sql/02_analysis_queries.sql`
4. `sql/03_views.sql`

### Power BI Connection

In Power BI Desktop:
> Home → Get Data → PostgreSQL Database
> Server: `localhost` | Database: `sales_analytics` | Mode: Import

---

## 🔄 Pipeline Phases

| Phase | Step | Tool | Output |
|-------|------|------|--------|
| 1 | Data Collection | Kaggle | Raw CSV (~9,994 rows) |
| 2 | Exploration & Cleaning | Python / Pandas / Jupyter | Cleaned CSV (31 columns) |
| 3 | Relational Storage | PostgreSQL / DBeaver | Structured database |
| 4 | SQL Analysis | SQL / DBeaver | Queries & analytical views |
| 5 | Visualization | Power BI Desktop | 5-page interactive dashboard |
| 6 | Business Insights | Business analysis | Insight report |
| 7 | Publication | Git / GitHub | Professional portfolio |

---

## 🗄️ SQL Views & KPIs

The following views are created in `public` schema for use in Power BI:

| View | Description |
|------|-------------|
| `v_global_kpis` | Total revenue, profit, margin %, order count, customer count |
| `v_sales_by_region` | KPIs broken down by geographic region |
| `v_sales_by_category` | Revenue, profit, and avg discount by category/sub-category |
| `v_monthly_trends` | Monthly revenue & profit evolution |
| `v_sales_by_segment` | Consumer / Corporate / Home Office performance |
| `v_sales_by_state` | State-level geographic analysis |
| `v_top_customers` | Lifetime value, order count, first/last order per customer |
| `v_discount_analysis` | Impact of discount tiers on margin by category |

---

## 📊 Power BI Dashboard

The dashboard is structured across **5 thematic pages**:

| Page | Focus | Key Visuals |
|------|-------|-------------|
| **Executive Overview** | Global performance summary | KPI cards, Revenue by year, Trend line, Region donut |
| **Sales Analysis** | Time-series trends | Monthly trend, YoY comparison, Quarterly performance |
| **Product Analysis** | Category & sub-category profitability | Treemap, Margin bar chart, Discount impact curve |
| **Customer Analysis** | Segment & customer value | Segment donut, Top 10 customers table, Avg order value |
| **Region Analysis** | Geographic performance | USA choropleth map, Region bars, State table |

### DAX Measures

Key measures implemented in Power BI:

```dax
Total Revenue     = SUM(sales[sales])
Total Profit      = SUM(sales[profit])
Profit Margin %   = DIVIDE([Total Profit], [Total Revenue], 0) * 100
Avg Order Value   = DIVIDE([Total Revenue], [Total Orders], 0)
Revenue YoY %     = DIVIDE([Total Revenue] - [Revenue Prev Year], [Revenue Prev Year], 0) * 100
Profitable Orders = DIVIDE(CALCULATE([Total Orders], sales[is_profitable]=TRUE()), [Total Orders], 0) * 100
```

---

## 📈 Key Business Insights

> *(To be updated with actual dashboard findings)*

| Finding | Category | Impact |
|---------|----------|--------|
| 🔴 Discounts > 20% systematically generate losses in Furniture and Office Supplies | Pricing | High |
| 🔴 Sub-category **Tables** has a negative profit margin despite significant revenue | Product | High |
| 🟡 **West** region leads in both revenue and profitability | Geography | Medium |
| 🟢 **Technology** category has the highest profit margin | Product | Medium |
| 🟢 Q4 consistently peaks — seasonal patterns confirmed across all years | Seasonality | Medium |
| 🟢 **Home Office** segment shows the best margin-to-revenue ratio | Segment | Medium |

### Business Recommendations

1. **Cap discounts at 15%** on low-margin product lines — estimated 30–40% loss reduction
2. **Review Tables pricing strategy** or discontinue chronically unprofitable SKUs
3. **Invest in the West region** — replicate its sales practices in Central and South
4. **Develop dedicated B2B offers** for the Corporate segment to capture higher-order-value potential

---

## 📋 Evaluation Criteria

| Criterion | Points |
|-----------|--------|
| Python data cleaning quality | 20 |
| SQL scripts & views | 20 |
| Power BI dashboard (5 pages, DAX, design) | 25 |
| Business analysis depth | 15 |
| GitHub documentation | 10 |
| Project organization | 10 |
| **Total** | **100** |

---

## 📅 Recommended Timeline

| Week | Objective | Sections |
|------|-----------|----------|
| Week 1 | Environment setup & EDA | Sections 5–8 |
| Week 2 | Data cleaning & export | Sections 9–10 |
| Week 3 | PostgreSQL pipeline | Sections 11–17 |
| Week 4 | Power BI dashboard | Sections 18–21 |
| Week 5 | Analysis & recommendations | Sections 22–23 |
| Week 6 | GitHub & final polish | Sections 24–29 |

---

## ✅ Pre-Submission Checklist

- [ ] Python notebooks run without errors (Restart & Run All)
- [ ] `sales_cleaned.csv` has zero null values
- [ ] PostgreSQL `public.sales` table matches cleaned dataset row count
- [ ] All SQL queries and views execute successfully
- [ ] Power BI dashboard has 5 pages with working slicers
- [ ] DAX measures are created and formatted correctly
- [ ] At least 5 business insights documented
- [ ] At least 3 concrete recommendations written
- [ ] GitHub repository is **public** with complete README
- [ ] Minimum 5 descriptive commits in history
- [ ] Dashboard screenshot saved in `docs/`

---

## 👤 Author


📧 hamoudehbaly@gmail.com


---

> *This project is part of a Data Analytics & Business Intelligence course.
> Level: Intermediate | Duration: 2 weeks | Stack: Python · PostgreSQL · SQL · Power BI · GitHub*