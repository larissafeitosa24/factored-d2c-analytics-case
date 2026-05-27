-- View: public.gold_growth_kpis

-- DROP VIEW public.gold_growth_kpis;

CREATE OR REPLACE VIEW public.gold_growth_kpis
 AS
 SELECT reference_month,
    count(DISTINCT order_id) AS total_orders,
    count(DISTINCT customer_id) AS total_customers,
    sum(gross_revenue) AS gross_revenue,
    sum(net_revenue) AS net_revenue,
    sum(revenue_leakage) AS revenue_leakage,
    sum(cancelled_flag) AS cancelled_orders,
    sum(returned_flag) AS returned_orders,
    round(sum(cancelled_flag)::numeric / NULLIF(count(order_id), 0)::numeric, 4) AS cancellation_rate,
    round(sum(returned_flag)::numeric / NULLIF(count(order_id), 0)::numeric, 4) AS return_rate
   FROM gold_revenue_retention_intelligence
  GROUP BY reference_month;

ALTER TABLE public.gold_growth_kpis
    OWNER TO postgres;

