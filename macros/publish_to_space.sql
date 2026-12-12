{#
  Consistent layout in Dremio: every model is visible in the project space in the same folder as in dbt
  (models/gold/x.sql -> <space>.gold.x), regardless of its materialization.

  - view                -> dbt already creates the view in the space (folder from +schema), the macro does nothing
  - table / incremental -> data lives in a catalog (e.g. nessie.<project>.gold.x) because spaces cannot hold
                           tables; the macro creates a view with the same name in the space: SELECT * FROM <table>
  - other (ephemeral, reflection, seed...) -> skipped

  Usage (dbt_project.yml):  models: <project>: +post-hook: "{{ publish_to_space() }}"
  Variables: dremio_branch (default main), dremio_versioned_sources (default ['nessie'])
#}
{% macro publish_to_space() -%}
  {%- if execute and model.resource_type == 'model' and config.get('materialized') in ('table', 'incremental') -%}
    {%- set folders = model.fqn[1:-1] -%}
    {%- set schema = folders | join('.') if folders else 'no_schema' -%}
    {%- set view_relation = api.Relation.create(database=target.database, schema=schema,
                                                identifier=this.identifier, type='view') -%}
    {%- if folders -%}
      {%- do adapter.create_schema(view_relation) -%}
    {%- endif -%}
    {%- set versioned = this.database in var('dremio_versioned_sources', ['nessie']) -%}
    create or replace view {{ view_relation }} as
    select * from {{ this }}{% if versioned %} at branch {{ var('dremio_branch', 'main') }}{% endif %}
  {%- endif -%}
{%- endmacro %}

{#
  Space folder = dbt folder: a view without an explicit +schema in models/<a>/<b>/x.sql goes to <space>.<a>.<b>.x
  (instead of the space root). An explicit +schema and tables (root_path) work as usual in dbt-dremio.
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
  {%- if custom_schema_name is none and node.resource_type == 'model' and node.fqn | length > 2
        and not is_datalake_node(node) -%}
    {{ generate_schema_name_impl(target.schema, node.fqn[1:-1] | join('.'), node) }}
  {%- else -%}
    {{ dremio__generate_schema_name(custom_schema_name, node) }}
  {%- endif -%}
{%- endmacro %}
