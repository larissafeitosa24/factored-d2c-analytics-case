from sqlalchemy import create_engine
from dotenv import load_dotenv
from datetime import datetime
import os

load_dotenv()

DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")

DATABASE_URL = (
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}"
    f"@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

engine = create_engine(DATABASE_URL)


def load_to_postgres(df, table_name, load_type="full"):
    df["dt_carga"] = datetime.now()

    if load_type == "full":
        if_exists_mode = "replace"
    elif load_type == "incremental":
        if_exists_mode = "append"
    else:
        raise ValueError("load_type deve ser 'full' ou 'incremental'")

    df.to_sql(
        name=table_name,
        con=engine,
        if_exists=if_exists_mode,
        index=False
    )

    print(f"Tabela {table_name} carregada com sucesso.")