drop view if exists gold_leakage_analysis;

create view gold_leakage_analysis as
select
    reference_month,
    standardized_channel,
    product_category,
    state_code,
    utm_campaign,

    count(distinct order_id) as total_orders,
    sum(gross_revenue) as gross_revenue,
    sum(net_revenue) as net_revenue,
    sum(revenue_leakage) as revenue_leakage,
    sum(cancelled_flag) as cancelled_orders,
    sum(returned_flag) as returned_orders,

    round(sum(revenue_leakage)::numeric / nullif(sum(gross_revenue)::numeric, 0), 4) as leakage_rate,
    round(sum(cancelled_flag)::numeric / nullif(count(order_id), 0), 4) as cancellation_rate,
    round(sum(returned_flag)::numeric / nullif(count(order_id), 0), 4) as return_rate

from gold_revenue_retention_intelligence_v2
group by
    reference_month,
    standardized_channel,
    product_category,
    state_code,
    utm_campaign;