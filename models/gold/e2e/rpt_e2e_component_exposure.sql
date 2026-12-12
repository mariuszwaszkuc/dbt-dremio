-- Ekspozycja na ryzyko dostaw: dla komponentu w zakładzie (per publikacja i rok popytu)
-- ile wyrobów gotowych i jaka wartość sprzedaży od niego zależy, ile wydajemy i czy jest single-source.
with component_demand as (
    select * from {{ ref('fct_e2e_component_demand') }}
),
-- wartość sprzedaży wyrobu liczona raz na wiersz popytu, nawet gdy komponent występuje w kilku gałęziach BOM
demand_per_component as (
    select distinct
        cd.publication_period_dt, cd.demand_year, cd.child_item_cd, cd.site_cd, cd.demand_key, cd.root_item_cd
    from component_demand cd
),
fg_value as (
    select
        dpc.publication_period_dt, dpc.demand_year, dpc.child_item_cd, dpc.site_cd,
        count(distinct dpc.root_item_cd)    as dependent_fg_count,
        sum(d.sales_value_usd)              as dependent_fg_sales_value_usd
    from demand_per_component dpc
    join {{ ref('slv_e2e__demand') }} d on d.demand_key = dpc.demand_key
    group by 1, 2, 3, 4
),
agg as (
    select
        publication_period_dt,
        max(case when is_latest_publication then 1 else 0 end) = 1             as is_latest_publication,
        demand_year,
        child_item_cd,
        site_cd,
        max(child_item_descr)                                                   as child_item_descr,
        max(child_material_class_cd)                                            as child_material_class_cd,
        max(site_country_cd)                                                    as site_country_cd,
        max(supplier_standard_name)                                             as supplier_standard_name,
        max(supplier_count)                                                     as supplier_count,
        max(case when is_single_source then 1 else 0 end) = 1                   as is_single_source,
        max(case when is_critical_path then 1 else 0 end) = 1                   as is_critical_path,
        sum(case when measure = 'forecast' then component_demand_qty else 0 end) as forecast_component_qty,
        sum(case when measure = 'order' then component_demand_qty else 0 end)    as order_component_qty,
        sum(component_demand_qty)                                               as total_component_qty,
        sum(component_spend_usd)                                                as component_spend_usd
    from component_demand
    group by publication_period_dt, demand_year, child_item_cd, site_cd
)
select
    agg.*,
    v.dependent_fg_count,
    v.dependent_fg_sales_value_usd,
    agg.is_single_source and agg.is_critical_path   as is_high_risk
from agg
left join fg_value v
    on  v.publication_period_dt = agg.publication_period_dt
    and v.demand_year = agg.demand_year
    and v.child_item_cd = agg.child_item_cd
    and v.site_cd = agg.site_cd
