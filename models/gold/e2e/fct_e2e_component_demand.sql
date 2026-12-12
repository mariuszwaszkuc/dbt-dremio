-- Fakt popytu zależnego na komponenty: popyt na wyrób rozbity przez BOM, z kosztem zakupu i dostawcami.
-- Grain: demand_key x root/parent/child item-site.
with latest as (
    select max(publication_period_dt) as publication_period_dt from {{ ref('slv_e2e__bom_demand') }}
)
select
    b.demand_key,
    b.root_item_site_key,
    b.parent_item_site_key,
    b.child_item_site_key,
    b.publication_period_dt,
    b.publication_period_dt = latest.publication_period_dt  as is_latest_publication,
    b.demand_year,
    d.measure,
    b.country_cd,
    b.root_item_cd,
    b.parent_item_cd,
    b.child_item_cd,
    comp.item_descr              as child_item_descr,
    comp.material_class_cd       as child_material_class_cd,
    b.parent_site_cd,
    b.site_cd,
    b.site_country_cd,
    b.bom_level,
    b.procurement_type,
    b.is_critical_path,
    b.is_primary,
    b.is_commercial_demand,
    b.is_emerging_market,
    s.supplier_standard_name,
    s.supplier_count,
    s.is_single_source,
    s.supplier_cd_list,
    s.supplier_country_list,
    b.rr_uom_cd,
    b.root_demand_qty,
    b.quantity_per,
    b.extended_quantity_per,
    b.component_demand_qty,
    b.avg_purchase_price_usd,
    b.component_spend_usd
from {{ ref('slv_e2e__bom_demand') }} b
cross join latest
left join {{ ref('slv_e2e__demand') }} d on d.demand_key = b.demand_key
left join {{ ref('slv_e2e__components') }} comp on comp.item_cd = b.child_item_cd
left join {{ ref('slv_e2e__component_suppliers') }} s
    on s.item_cd = b.child_item_cd and s.site_cd = b.site_cd
