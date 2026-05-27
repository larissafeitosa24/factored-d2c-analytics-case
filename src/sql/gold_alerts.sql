-- View: public.gold_alerts

-- DROP VIEW public.gold_alerts;

CREATE OR REPLACE VIEW public.gold_alerts
 AS
 SELECT 'DATA_QUALITY'::text AS alert_type,
    'INVALID_STATE_VOLUME'::text AS alert_name,
    'More than 27 distinct state codes identified'::text AS alert_description,
    count(DISTINCT silver_customers.state_code)::numeric AS alert_value,
    'HIGH'::text AS severity
   FROM silver_customers
 HAVING count(DISTINCT silver_customers.state_code) > 27
UNION ALL
 SELECT 'DATA_QUALITY'::text AS alert_type,
    'DUPLICATED_CUSTOMER'::text AS alert_name,
    'Same customer identity appears with multiple customer IDs'::text AS alert_description,
    count(*)::numeric AS alert_value,
    'HIGH'::text AS severity
   FROM ( SELECT lower(TRIM(BOTH FROM silver_customers.customer_name)) AS customer_name,
            silver_customers.birth_date,
            silver_customers.state_code,
            count(DISTINCT silver_customers.customer_id) AS customers
           FROM silver_customers
          GROUP BY (lower(TRIM(BOTH FROM silver_customers.customer_name))), silver_customers.birth_date, silver_customers.state_code
         HAVING count(DISTINCT silver_customers.customer_id) > 1) x
UNION ALL
 SELECT 'BUSINESS_RISK'::text AS alert_type,
    'HIGH_REVENUE_LEAKAGE'::text AS alert_name,
    'Cancellation and return rate is above 33%'::text AS alert_description,
    round(sum(gold_revenue_retention_intelligence.cancelled_flag + gold_revenue_retention_intelligence.returned_flag)::numeric / NULLIF(count(gold_revenue_retention_intelligence.order_id), 0)::numeric, 4) AS alert_value,
    'CRITICAL'::text AS severity
   FROM gold_revenue_retention_intelligence
 HAVING (sum(gold_revenue_retention_intelligence.cancelled_flag + gold_revenue_retention_intelligence.returned_flag)::numeric / NULLIF(count(gold_revenue_retention_intelligence.order_id), 0)::numeric) > 0.33
UNION ALL
 SELECT 'RETENTION_RISK'::text AS alert_type,
    'CUSTOMERS_AT_CHURN_RISK'::text AS alert_name,
    'Customers without purchase for more than 60 days'::text AS alert_description,
    count(DISTINCT gold_revenue_retention_intelligence.customer_id)::numeric AS alert_value,
    'MEDIUM'::text AS severity
   FROM gold_revenue_retention_intelligence
  WHERE gold_revenue_retention_intelligence.churn_risk_flag = 1;

ALTER TABLE public.gold_alerts
    OWNER TO postgres;

