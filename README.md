# demo

Projekt dbt dla Dremio utworzony w dbt Studio.

- `models/staging` - widoki w space `demo.staging` (lekkie przekształcenia źródeł)
- `models/marts` - tabele Iceberg w `nessie.demo`
- źródła z Dremio dodajesz w dbt Studio: zakładka **Dremio** -> zaznacz tabele -> **Dodaj jako źródła**
