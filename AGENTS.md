# AGENTS.md

## Snowflake environment
- Database: DEMO_DB
- Schema: TPCH_TRANSFORMED
- Warehouse: DEMO_WH
- Role: DEMO_ROLE

## dbt commands
- Build the whole project: `dbt build --project-dir dbt/`
- Build a single model: `dbt build --select <model_name> --project-dir dbt/`

## Conventions
- Model files use snake_case naming.
- Source data is TPCH_SF1 in SNOWFLAKE_SAMPLE_DATA. All raw tables must be referenced through dbt sources (`source()`), never hard-coded.

## Git workflow
- Feature branches follow the pattern: `feature/<description>`
- Pull requests are required before merging to main.

## Tooling
- This project uses CoCo Desktop. Do not use the `cortex` CLI command.
