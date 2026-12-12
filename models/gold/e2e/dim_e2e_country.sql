-- Wymiar kraju popytu z hierarchią regionalną.
select * from {{ ref('slv_e2e__countries') }}
