select *
from {{ source('gsc_powerbi', 'D_E2E_BOM_ITEMS') }}
