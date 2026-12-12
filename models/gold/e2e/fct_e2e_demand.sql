-- Fakt popytu na wyroby gotowe (prognoza + zamówienia) z atrybutami kraju i produktu.
with latest as (
    select max(publication_period_dt) as publication_period_dt from {{ ref('slv_e2e__demand') }}
)
select
    d.demand_key,
    d.publication_period_dt,
    d.publication_period_dt = latest.publication_period_dt  as is_latest_publication,
    d.demand_year,
    d.measure,
    d.item_cd,
    i.item_descr,
    i.plant_cd,
    i.prod_hier_lvl2_descr,
    i.prod_hier_lvl3_descr,
    i.global_division_descr,
    d.country_cd,
    c.country_name,
    c.region_cd,
    c.area_cd,
    d.is_commercial_demand,
    d.is_emerging_market,
    d.item_exclusion_reason,
    d.item_country_exclusion_reason,
    d.data_owner_cd,
    d.quantity,
    d.forecast_qty,
    d.order_qty,
    d.shipped_qty,
    d.avg_sales_price_usd,
    d.sales_value_usd
from {{ ref('slv_e2e__demand') }} d
cross join latest
left join {{ ref('slv_e2e__fg_items') }} i on i.item_cd = d.item_cd
left join {{ ref('slv_e2e__countries') }} c on c.country_cd = d.country_cd
