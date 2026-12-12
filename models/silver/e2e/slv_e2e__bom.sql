-- Rozwinięcie BOM: wyrób (root) -> rodzic -> komponent w zakładzie, z ilościami i kosztami.
-- Źródło kanoniczne: F_E2E_BOM_EXPLOSION (F_E2E_BOM i GSC_RR_F_E2E_BOM_EXPLOSION to identyczne kopie).
select
    ROOT_ITEM_BP_KEY                                    as root_item_site_key,
    PARENT_ITEM_BP_KEY                                  as parent_item_site_key,
    CHILD_ITEM_BP_KEY                                   as child_item_site_key,
    ROOT_ITEM_CD                                        as root_item_cd,
    PARENT_ITEM_CD                                      as parent_item_cd,
    CHILD_ITEM_CD                                       as child_item_cd,
    PARENT_SITE                                         as parent_site_cd,
    SITE                                                as site_cd,
    substr(CHILD_ITEM_BP_KEY, position('|' in CHILD_ITEM_BP_KEY) + 1)  as plant_cd,
    -- PART ma postać "  . KOD": liczba kropek = poziom w drzewie BOM
    length(PART) - length(replace(PART, '.', ''))       as bom_level,
    case HAS_CHILD when 'Y' then true when 'N' then false end          as has_child,
    coalesce(CRITICAL_PATH = 'Yes', false)              as is_critical_path,
    coalesce(IS_PRIMARY = 'Yes', false)                 as is_primary,
    PRODUCT_TYPE                                        as procurement_type,
    BOM_PRODUCT_TYPE                                    as bom_product_type,
    RR_DB_SRC                                           as source_system_cd,
    PARENT_IPIUOM_CD                                    as parent_uom_cd,
    CHILD_IPIUOM_CD                                     as child_uom_cd,
    PARENT_PRUOM_CD                                     as parent_purchase_uom_cd,
    CHILD_PRUOM_CD                                      as child_purchase_uom_cd,
    RR_UOM                                              as rr_uom_cd,
    cast(QUANTITY_PER as double)                        as quantity_per,
    cast(EXTENDED_QUANTITY_PER as double)               as extended_quantity_per,
    cast(EFF_UNIT_COST as double)                       as effective_unit_cost,
    cast(RR_STD_UNIT_COST as double)                    as standard_unit_cost,
    cast(EXTENDED_QUANTITY_PER * EFF_UNIT_COST as double)  as extended_cost
from {{ ref('brz_gsc_powerbi__f_e2e_bom_explosion') }}
