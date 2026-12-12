select *
from {{ source('gsc_powerbi', 'F_E2E_BOM_EXPLOSION') }}
