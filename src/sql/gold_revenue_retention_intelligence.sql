-- 4) Gold consolidada
create or replace view gold_revenue_retention_intelligence as
select
    o.order_id,
    o.order_date,
    date_trunc('month', o.order_date)::date as reference_month,

    o.customer_id,
    c.customer_name,
    c.state_code,
    c.acquisition_channel,
    c.income_bracket,
    c.engagement_score,

    o.product_category,
    o.device_type,
    o.utm_source,
    o.utm_medium,
    o.utm_campaign,

    o.amount as gross_revenue,
    coalesce(o.discount_amount, 0) as discount_amount,

    case 
        when lower(o.status) in ('cancelled', 'canceled', 'returned') then 0
        else o.amount - coalesce(o.discount_amount, 0)
    end as net_revenue,

    case when lower(o.status) in ('cancelled', 'canceled') then 1 else 0 end as cancelled_flag,
    case when lower(o.status) = 'returned' then 1 else 0 end as returned_flag,

    case 
        when lower(o.status) in ('cancelled', 'canceled', 'returned')
        then o.amount - coalesce(o.discount_amount, 0)
        else 0
    end as revenue_leakage,

    current_date - max(o.order_date) over(partition by o.customer_id)::date as days_since_last_order,

    case 
        when current_date - max(o.order_date) over(partition by o.customer_id)::date > 60
        then 1 else 0
    end as churn_risk_flag

from silver_orders o
left join silver_customers c
    on o.customer_id = c.customer_id;