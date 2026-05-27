drop view if exists gold_risk;

create view gold_risk as
select
    customer_id,
    customer_name,
    state_code,
    standardized_channel,
    income_bracket,

    max(order_date)::date as last_order_date,
    max(days_since_last_order) as days_since_last_order,
    count(distinct order_id) as total_orders,
    sum(net_revenue) as customer_net_revenue,
    sum(revenue_leakage) as customer_revenue_leakage,
    max(engagement_score) as engagement_score,

    case
        when max(days_since_last_order) > 120 
             and sum(net_revenue) > 5000 
            then 'HIGH_VALUE_CHURN_RISK'

        when max(days_since_last_order) > 90 
            then 'CHURN_RISK'

        when max(engagement_score) < 40 
            then 'LOW_ENGAGEMENT'

        else 'ACTIVE'
    end as retention_status

from gold_revenue_retention_intelligence_v2

group by
    customer_id,
    customer_name,
    state_code,
    standardized_channel,
    income_bracket;