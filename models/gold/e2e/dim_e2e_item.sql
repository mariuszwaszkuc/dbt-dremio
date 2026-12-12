-- Wymiar pozycji: wyroby gotowe (FG) + komponenty BOM w jednej tabeli.
with fg as (
    select
        item_cd, item_descr, 'finished_good' as item_role, material_class_cd, uom_cd,
        plant_cd, plant_name, data_owner_cd,
        cast(null as varchar) as primary_supplier_cd, cast(null as varchar) as primary_supplier_name,
        prod_hier_lvl2_cd, prod_hier_lvl2_descr, prod_hier_lvl3_cd, prod_hier_lvl3_descr,
        prod_hier_lvl4_cd, prod_hier_lvl4_descr, prod_hier_lvl5_cd, prod_hier_lvl5_descr,
        prod_hier_lvl6_cd, prod_hier_lvl6_descr, prod_hier_lvl7_cd, prod_hier_lvl7_descr,
        global_gbu_descr, global_sbu_descr, global_sub_sbu_descr, global_division_descr
    from {{ ref('slv_e2e__fg_items') }}
),
components as (
    select
        item_cd, item_descr, 'component' as item_role, material_class_cd, uom_cd,
        cast(null as varchar) as plant_cd, cast(null as varchar) as plant_name, data_owner_cd,
        primary_supplier_cd, primary_supplier_name,
        prod_hier_lvl2_cd, prod_hier_lvl2_descr, prod_hier_lvl3_cd, prod_hier_lvl3_descr,
        prod_hier_lvl4_cd, prod_hier_lvl4_descr, prod_hier_lvl5_cd, prod_hier_lvl5_descr,
        prod_hier_lvl6_cd, prod_hier_lvl6_descr, prod_hier_lvl7_cd, prod_hier_lvl7_descr,
        global_gbu_descr, global_sbu_descr, global_sub_sbu_descr, global_division_descr
    from {{ ref('slv_e2e__components') }}
)
select * from fg
union all
select * from components
