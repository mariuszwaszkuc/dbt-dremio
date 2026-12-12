-- Dostawcy komponentu w danym zakładzie (listy rozdzielone "; " pozostają jako tekst, dodana liczba dostawców).
select
    ITEM_SITE_KEY                                                       as item_site_key,
    ITEM_CD                                                             as item_cd,
    SITE                                                                as site_cd,
    RR_TYPE                                                             as rr_type,
    SPLR_CD_LIST                                                        as supplier_cd_list,
    SPLR_NAME_LIST                                                      as supplier_name_list,
    SPLR_CITY_LIST                                                      as supplier_city_list,
    SPLR_COUNTRY_LIST                                                   as supplier_country_list,
    trim(SUPPLIER_STANDARD)                                             as supplier_standard_name,
    length(SPLR_CD_LIST) - length(replace(SPLR_CD_LIST, ';', '')) + 1   as supplier_count,
    case
        when SPLR_CD_LIST is null then null
        else length(SPLR_CD_LIST) - length(replace(SPLR_CD_LIST, ';', '')) = 0
    end                                                                 as is_single_source
from {{ ref('brz_gsc_powerbi__d_e2e_splr') }}
