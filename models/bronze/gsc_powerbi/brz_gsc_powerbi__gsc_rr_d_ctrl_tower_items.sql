select *
from {{ source('gsc_powerbi', 'GSC_RR_D_CTRL_TOWER_ITEMS') }}
