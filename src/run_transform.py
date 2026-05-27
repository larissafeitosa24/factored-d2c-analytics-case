import pandas as pd

from load_data import engine, load_to_postgres
from transform_data import (
    transform_orders,
    transform_customers,
    transform_marketing
)


tables = {
    "orders": transform_orders,
    "customers": transform_customers,
    "marketing": transform_marketing
}


for table_name, transform_function in tables.items():

    bronze_table = f"bronze_{table_name}"
    silver_table = f"silver_{table_name}"

    print(f"Lendo {bronze_table}")

    df_bronze = pd.read_sql(
        f"SELECT * FROM {bronze_table}",
        con=engine
    )

    print(f"Transformando {bronze_table}")

    df_silver = transform_function(df_bronze)

    print(f"Carregando {silver_table}")

    load_to_postgres(
        df_silver,
        silver_table,
        load_type="full"
    )