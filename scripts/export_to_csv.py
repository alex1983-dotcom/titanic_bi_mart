import os
from pathlib import Path
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine

# Подгружаем настройки из .env
env_path = Path(__file__).resolve().parent.parent / ".env"
load_dotenv(dotenv_path=env_path)

DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_NAME = os.getenv("DB_NAME")

def export_all_to_csv():
    engine = create_engine(
        f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    )
    
    data_dir = Path(__file__).resolve().parent.parent / "data"
    data_dir.mkdir(exist_ok=True)

    # Список объектов базы данных для выгрузки
    objects_to_export = ["titanic_passengers", "v_titanic_bi_mart"]

    for obj_name in objects_to_export:
        print(f"Выгрузка '{obj_name}'...")
        df = pd.read_sql(f"SELECT * FROM public.{obj_name};", engine)
        file_path = data_dir / f"{obj_name}.csv"
        # encoding='utf-8-sig' гарантирует корректное отображение кириллицы в Google Sheets и Excel
        df.to_csv(file_path, index=False, encoding="utf-8-sig")
        print(f"  -> Сохранено в {file_path} ({len(df)} строк)")

if __name__ == "__main__":
    export_all_to_csv()
