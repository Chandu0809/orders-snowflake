# Orders on Snowflake (dbt)

Synthetic order data showing incremental loads and SCD Type 2 history.

## Run it
1. Run `setup/01_load_raw.sql` in Snowflake.
2. `pip install dbt-snowflake`
3. Set up key-pair authentication for your user (see Snowflake docs), copy `profiles.example.yml` to `~/.dbt/profiles.yml` and set the three environment variables.
4. `dbt build`
5. Run `setup/02_simulate_changes.sql`, then `dbt build` again.
6. Check: `fct_orders` gains 1,000 rows, and `customers_history` keeps both Silver and Gold rows for 100 customers.
