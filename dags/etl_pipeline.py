from airflow import DAG
from airflow.operators.bash import BashOperator

from datetime import datetime


with DAG(
    dag_id="etl_pipeline",
    start_date=datetime(2026, 1, 1),
    schedule=None,
    catchup=False
) as dag:

    extract_task = BashOperator(
        task_id="extract_bronze",
        bash_command="python /opt/airflow/src/extract_data.py"
    )

    transform_task = BashOperator(
        task_id="transform_silver",
        bash_command="python /opt/airflow/src/run_transform.py"
    )

    extract_task >> transform_task