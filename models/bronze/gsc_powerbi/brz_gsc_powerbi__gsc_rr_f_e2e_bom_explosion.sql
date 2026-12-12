select *
from {{ source('gsc_powerbi', 'GSC_RR_F_E2E_BOM_EXPLOSION') }}
