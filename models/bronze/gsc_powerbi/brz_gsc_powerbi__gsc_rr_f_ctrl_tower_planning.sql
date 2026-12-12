select *
from {{ source('gsc_powerbi', 'GSC_RR_F_CTRL_TOWER_PLANNING') }}
