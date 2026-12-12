-- Wymiar zakładu (site) wyprowadzony z BOM: kod zakładu, kod plant i kraj.
with sites as (
    select distinct site_cd, plant_cd from {{ ref('slv_e2e__bom') }}
),
site_country as (
    select distinct site_cd, site_country_cd from {{ ref('slv_e2e__bom_demand') }}
),
fg_plants as (
    select distinct plant_cd, plant_name from {{ ref('slv_e2e__fg_items') }}
)
select
    s.site_cd,
    s.plant_cd,
    c.site_country_cd,
    fg_plants.plant_name,
    fg_plants.plant_cd is not null  as is_fg_plant
from sites s
left join site_country c on c.site_cd = s.site_cd
left join fg_plants on fg_plants.plant_cd = s.plant_cd
