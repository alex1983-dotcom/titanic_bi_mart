import os
import dalex as dx
from dotenv import load_dotenv
from sqlalchemy import create_engine

# Загружаем переменные из файла .env
load_dotenv()

DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME")


def run_etl():
    print("1. Загрузка полного датасета Titanic (2207 записей)...")
    df = dx.datasets.load_titanic()

    # Сохраняем локальную копию в папку data/
    os.makedirs("data", exist_ok=True)
    df.to_csv("data/titanic_raw.csv", index=False)

    print("2. Подключение к PostgreSQL...")
    connection_url = (
        f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    )
    engine = create_engine(connection_url)

    print("3. Запись данных в таблицу 'titanic_passengers'...")
    df.to_sql(
        name="titanic_passengers", con=engine, if_exists="replace", index=False
    )

    print(f"Готово! Успешно загружено строк: {len(df)}")


if __name__ == "__main__":
    run_etl()
