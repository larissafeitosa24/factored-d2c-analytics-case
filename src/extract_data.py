import pandas as pd
from load_data import load_to_postgres


def extract_data(file_path):
    """
    Lê um arquivo CSV e retorna um DataFrame.
    """

    try:
        data = pd.read_csv(file_path)

        print(f"Dados extraídos com sucesso: {file_path}")

        return data

    except Exception as e:
        print(f"Erro ao extrair os dados: {e}")

        return None


def extract_multiple_files(file_paths):
    """
    Extrai múltiplos arquivos CSV.
    """

    dataframes = {}

    for name, path in file_paths.items():

        df = extract_data(path)

        if df is not None:

            dataframes[name] = df

    return dataframes


if __name__ == "__main__":

    files = {
        "customers": "/opt/airflow/data/raw/raw_customers.csv",
        "marketing": "/opt/airflow/data/raw/raw_marketing_spend.csv",
        "orders": "/opt/airflow/data/raw/raw_orders.csv"
    }

    extracted_data = extract_multiple_files(files)

    for name, df in extracted_data.items():

        print(f"\n{name}")

        print(df.head())

        table_name = f"bronze_{name}"

        print(f"Carregando tabela: {table_name}")
        
        load_to_postgres(df, table_name,load_type = "full")