select *
from {{ source('gsc_powerbi', 'GSC_RR_D_E2E_DMND_ITEMS') }}
