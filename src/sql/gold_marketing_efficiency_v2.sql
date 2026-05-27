drop view if exists gold_marketing_efficiency_v2;

create view gold_marketing_efficiency_v2 as
with marketing as (
    select
        date_trunc('month', spend_date)::date as reference_month,

        case
            when upper(trim(channel)) like '%FACEBOOK%' 
              or upper(trim(channel)) like '%INSTAGRAM%'
              or upper(trim(channel)) like '%META%'
              or upper(trim(channel)) = 'FB'
                then 'SOCIAL_MEDIA'
            when upper(trim(channel)) like '%GOOGLE%'
                then 'PAID_SEARCH'
            when upper(trim(channel)) like '%EMAIL%'
              or upper(trim(channel)) like '%NEWSLETTER%'
                then 'EMAIL'
            else 'OTHER'
        end as standardized_channel,

        campaign_name,
        sum(daily_investment)::numeric as marketing_spend,
        sum(impressions)::numeric as impressions,
        sum(clicks)::numeric as clicks,
        sum(landing_page_views)::numeric as landing_page_views
    from silver_marketing
    group by 1,2,3
),

orders as (
    select
        date_trunc('month', order_date)::date as reference_month,

        case
            when upper(trim(utm_source)) like '%FACEBOOK%'
              or upper(trim(utm_source)) like '%INSTAGRAM%'
              or upper(trim(utm_source)) like '%META%'
              or upper(trim(utm_source)) = 'FB'
                then 'SOCIAL_MEDIA'
            when upper(trim(utm_source)) like '%GOOGLE%'
                then 'PAID_SEARCH'
            when upper(trim(utm_source)) like '%EMAIL%'
                then 'EMAIL'
            when upper(trim(utm_source)) = 'DIRECT'
                then 'DIRECT'
            else 'OTHER'
        end as standardized_channel,

        utm_campaign as campaign_name,

        sum(
            case 
                when lower(status) in ('cancelled', 'canceled', 'returned') then 0
                else amount - coalesce(discount_amount, 0)
            end
        )::numeric as attributed_net_revenue,

        sum(
            case 
                when lower(status) in ('cancelled', 'canceled', 'returned')
                then amount - coalesce(discount_amount, 0)
                else 0
            end
        )::numeric as revenue_leakage,

        count(distinct order_id) as total_orders
    from silver_orders
    group by 1,2,3
)

select
    m.reference_month,
    m.standardized_channel,
    m.campaign_name,

    m.marketing_spend,
    m.impressions,
    m.clicks,
    m.landing_page_views,

    coalesce(o.attributed_net_revenue, 0) as attributed_net_revenue,
    coalesce(o.revenue_leakage, 0) as revenue_leakage,
    coalesce(o.total_orders, 0) as total_orders,

    round(
        coalesce(o.attributed_net_revenue, 0)::numeric 
        / nullif(m.marketing_spend, 0),
        4
    ) as roas,

    round(
        m.clicks / nullif(m.impressions, 0),
        4
    ) as ctr,

    round(
        coalesce(o.revenue_leakage, 0)::numeric 
        / nullif(coalesce(o.attributed_net_revenue, 0), 0),
        4
    ) as leakage_over_revenue

from marketing m
left join orders o
    on m.reference_month = o.reference_month
    and m.standardized_channel = o.standardized_channel
    and lower(trim(m.campaign_name)) = lower(trim(o.campaign_name));