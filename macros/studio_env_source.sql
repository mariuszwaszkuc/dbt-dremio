{#
  dbt Studio - environments: maps dbt sources to environment-specific Dremio locations.
  var('studio_source_map') = {source_name: {database: ..., schema: ...}} is set per environment (dev/test/prod)
  in dbt Studio -> Environments. Without the variable the macro changes nothing.
  The dependency graph is unchanged (builtins.source registers the source as usual).
#}
{% macro source(source_name, table_name) %}
  {%- set rel = builtins.source(source_name, table_name) -%}
  {%- set m = var('studio_source_map', {}).get(source_name) -%}
  {%- if m -%}
    {%- set rel = rel.replace_path(database=m.get('database') or rel.database, schema=m.get('schema') or rel.schema) -%}
  {%- endif -%}
  {%- do return(rel) -%}
{% endmacro %}
