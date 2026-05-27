Revenue & Retention Intelligence Platform – D2C Analytics Case
Overview

This project was developed as an end-to-end analytics engineering solution for a Direct-to-Consumer (D2C) business scenario, focusing on revenue leakage, marketing efficiency, customer retention risks, and operational monitoring.

The solution combines:

Data Engineering
ETL orchestration
Data Modeling
Analytical Gold Layer
Business KPIs
Continuous Monitoring
Executive Dashboards
Business Problem

The company faced challenges related to:

Revenue leakage caused by cancellations and returns
Low visibility into marketing efficiency
Difficulty identifying retention risks
Lack of operational monitoring and alert prioritization
Fragmented analytical views across teams

The objective was to centralize and structure the analytical process into a scalable architecture capable of generating business insights and operational monitoring.

Proposed Solution

The solution was designed using a layered analytics architecture:

Raw Data → ETL → Processed Layer → Gold Analytical Layer → Power BI Dashboards

The project delivers:

Automated ETL pipeline
Structured analytical data marts
Revenue leakage analysis
Marketing attribution and efficiency analysis
Customer retention risk analysis
Operational alerting layer
Executive dashboards for business decision-making
Architecture
Main Components
Python ETL pipelines
PostgreSQL analytical database
Dockerized environment
Airflow orchestration
Power BI dashboards
Gold analytical views
Project Structure
PROJECT_FACTORED/

├── dags/
│   └── etl_pipeline.py
│
├── src/
│   ├── extract_data.py
│   ├── transform_data.py
│   ├── load_data.py
│   ├── run_transform.py
│   └── sql/
│       ├── gold_alerts.sql
│       ├── gold_growth_kpis.sql
│       ├── gold_leakage_analysis.sql
│       ├── gold_marketing_efficiency_v2.sql
│       ├── gold_revenue_retention_intelligence.sql
│       └── gold_risk.sql
│
├── data/
│   └── raw/
│
├── Dashboard.pbix
├── Dashboard.pdf
├── docker-compose.yml
├── requirements.txt
└── README.md
ETL Pipeline

The ETL process was built using Python scripts orchestrated by Airflow.

Main Steps
Extract

Raw CSV files ingestion:

Customers
Orders
Marketing Spend
Transform

Data standardization and enrichment:

Channel normalization
KPI calculations
Revenue leakage calculations
Retention metrics
Alert generation
Load

Processed datasets loaded into PostgreSQL analytical tables and Gold views.

Gold Layer

The analytical layer was structured using dedicated Gold views.

Main Gold Views
gold_growth_kpis

Executive KPI aggregation:

Gross Revenue
Net Revenue
Revenue Leakage
Cancellation Rate
Return Rate
gold_leakage_analysis

Revenue leakage analytical layer:

Leakage by channel
Leakage by category
Leakage over time
Leakage rates
gold_marketing_efficiency_v2

Marketing efficiency and attribution:

ROAS
Spend vs Revenue
Revenue attribution
Channel normalization
Leakage over Revenue
gold_revenue_retention_intelligence

Customer retention analytical layer:

Customer engagement
Churn risk indicators
Revenue retention metrics
Retention segmentation
gold_alerts

Operational monitoring layer:

Data quality alerts
Revenue risk alerts
Retention alerts
Severity classification
gold_risk

Customer operational risk segmentation:

High churn risk customers
Revenue impact
Retention prioritization
Dashboard Pages
1. Executive Revenue Overview

Focus:

Revenue performance
Leakage evolution
Revenue concentration
Revenue by acquisition channel
Revenue by product category

Main Insight:
Identification of revenue leakage concentration and performance degradation over time.

2. Marketing Efficiency & Attribution

Focus:

Marketing spend efficiency
ROAS by channel
Revenue attribution
Leakage over revenue
Spend vs Revenue analysis

Main Insight:
High revenue channels are not necessarily the most efficient acquisition channels.

3. Operational Monitoring & Alerts

Focus:

Alert prioritization
Operational monitoring
Risk distribution
Alert severity
Investigation queue

Main Insight:
The platform enables continuous monitoring and prioritization of operational and business risks.

Key Insights
Revenue Leakage

Revenue leakage remains consistently high across acquisition channels and product categories.

Marketing Efficiency

Email marketing showed the highest ROAS efficiency despite lower total attributed revenue.

Retention Risks

Customer churn risks represent significant operational impact and require proactive monitoring.

Operational Monitoring

The alerting layer improves investigation prioritization and business visibility.

Technologies Used
Python
PostgreSQL
Docker
Apache Airflow
Power BI
SQL
Pandas
Future Improvements

Potential future enhancements:

Real-time ingestion pipelines
Cloud migration (AWS)
Automated alert notifications
Machine learning churn prediction
Incremental processing
CI/CD integration
Data quality framework
How to Run
1. Clone Repository
git clone https://github.com/larissafeitosa24/factored-d2c-analytics-case.git
2. Install Dependencies
pip install -r requirements.txt
3. Start Docker Environment
docker-compose up
4. Run ETL
python src/run_transform.py
Final Considerations

This project was designed not only as a dashboard solution, but as a complete analytics engineering platform capable of supporting scalable business monitoring and operational decision-making.

The focus was to combine:

Engineering robustness
Analytical consistency
Business storytelling
Operational monitoring
Executive visibility
