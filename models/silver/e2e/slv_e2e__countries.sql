-- Kraje popytu z hierarchią regionalną (kraj -> klaster -> region -> obszar).
select
    CNTRY_CD            as country_cd,
    CNTRY_LVL2_DESCR    as country_name,
    CNTRY_LVL3_CD       as cluster_cd,
    CNTRY_LVL3_DESCR    as cluster_name,
    CNTRY_LVL4_CD       as region_cd,
    CNTRY_LVL4_DESCR    as region_name,
    CNTRY_LVL5_CD       as area_cd,
    CNTRY_LVL5_DESCR    as area_name
from {{ ref('brz_gsc_powerbi__d_e2e_dmnd_cntry') }}
