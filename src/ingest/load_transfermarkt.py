from pathlib import Path
import duckdb

RAW_DIR = Path("data/raw/transfermarkt")

def main():
    con = duckdb.connect("warehouse.duckdb")
    con.execute("CREATE SCHEMA IF NOT EXISTS raw")

    for csv_path in sorted(RAW_DIR.glob("*.csv")):
        name = csv_path.stem
        con.execute(f"""
            CREATE OR REPLACE TABLE raw.{name} AS
            SELECT * FROM read_csv_auto('{csv_path}')
        """)
        count = con.execute(f"SELECT COUNT(*) FROM raw.{name}").fetchone()[0]
        print(f"{name}: {count:,} rows")
    
    con.close()

if __name__ == "__main__":
    main()