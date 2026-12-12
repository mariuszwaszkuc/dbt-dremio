-- Popyt na wyroby gotowe: prognoza (Forecast) i zamówienia (Order) wg kraju, publikacji i roku popytu.
-- Źródło kanoniczne: F_E2E_DEMAND (GSC_RR_F_E2E_DEMAND to identyczna kopia).
select
    F_E2E_DEMAND_KEY                                    as demand_key,
    ITEM_CD                                             as item_cd,
    CNTRY_CD                                            as country_cd,
    cast(PUB_PERIOD_DT as date)                         as publication_period_dt,
    cast(DMND_YEAR as integer)                          as demand_year,
    lower(MEASUREX)                                     as measure,
    case IS_CMRCL_DMND when 'Y' then true when 'N' then false end  as is_commercial_demand,
    case GEM_MKT when 'Y' then true when 'N' then false end        as is_emerging_market,
    nullif(trim(ITEM_EXCLN_RSN), '-')                   as item_exclusion_reason,
    nullif(trim(ITEM_CNTRY_EXCLN_RSN), '-')             as item_country_exclusion_reason,
    CORP_DATA_OWNR_CD                                   as data_owner_cd,
    cast(QUANTITY as double)                            as quantity,
    cast(FINAL_FCST_QTY as double)                      as forecast_qty,
    cast(SALES_QTY as double)                           as order_qty,
    cast(SHIPPED_QTY as double)                         as shipped_qty,
    cast(AVG_SALES_PRICE_USD as double)                 as avg_sales_price_usd,
    cast(QUANTITY * AVG_SALES_PRICE_USD as double)      as sales_value_usd
from {{ ref('brz_gsc_powerbi__f_e2e_demand') }}
