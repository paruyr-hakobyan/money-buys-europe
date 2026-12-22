from pathlib import Path
import duckdb

SEEDS_DIR = Path("data/seeds")
SQL_DIRS = [Path("sql/staging"), Path("sql/intermediate"), Path("sql/marts")]
def main():
    con = duckdb.connect("warehouse.duckdb")
    con.execute("CREATE SCHEMA IF NOT EXISTS seeds")

    for csv_path in sorted(SEEDS_DIR.glob("*.csv")):
        name = csv_path.stem
        con.execute(f"""
            CREATE OR REPLACE TABLE seeds.{name} AS
            SELECT * FROM read_csv_auto('{csv_path}')
        """)
        count = con.execute(f"SELECT COUNT(*) FROM seeds.{name}").fetchone()[0]
        print(f"{name}: {count:,} rows")
    
    for sql_dir in SQL_DIRS:
        for sql_path in sorted(sql_dir.glob("*.sql")):
            sql = sql_path.read_text()
            con.execute(sql)
            print(f"ran {sql_path}")
    con.close()

if __name__ == "__main__":
    main()