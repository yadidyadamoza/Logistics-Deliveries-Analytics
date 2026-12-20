# Logistics-Deliveries-Analytics

End-to-end data analytics and Data QA project combining **MySQL** (relational dumps, routines/views, and validation checks) with **Power BI** (`.pbix` report) to track delivery volume, fees, and duration.

## Key Metrics (Validated View)
- **Validated Deliveries:** 815
- **Total Delivery Fees:** 23.34K
- **Average Delivery Duration:** 39.14 min

## Repository Contents
- `Logistics Deliveries Analytics.pbix` — Power BI report connected to the cleaned data layer
- `Logistics Deliveries Analytics .png` — Dashboard snapshot preview
- `logistics_couriers_logistics_couriers.sql` — Couriers schema and data dump
- `logistics_deliveries_logistics_deliveries.sql` — Deliveries schema and data dump
- `logistics_deliveries_routines.sql` — Database routines and views (including `vw_clean_deliveries`)

## Data Quality Checks (SQL)
Audit query used to classify anomalies in raw delivery records before BI reporting:

```sql
SELECT
    CASE
        WHEN delivery_fee < 0 THEN 'Negative Fee'
        WHEN city IS NULL OR city = '' THEN 'Missing City'
        WHEN dropoff_time < pickup_time THEN 'Invalid Time'
        ELSE 'Valid'
    END AS data_quality_status,
    COUNT(*) AS total_deliveries,
    SUM(delivery_fee) AS total_fee
FROM logistics_deliveries
GROUP BY data_quality_status;
