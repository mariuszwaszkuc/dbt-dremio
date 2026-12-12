select *
from {{ source('gsc_powerbi', 'D_SUPLIER') }}
