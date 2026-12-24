from pathlib import Path
import duckdb
import sys

TESTS_DIR = Path("sql/tests")
def main():
    con = duckdb.connect("warehouse.duckdb", read_only= True)
    failed = 0

    for sql_path in sorted(TESTS_DIR.glob("*.sql")):
        sql = sql_path.read_text()
        rows = con.execute(sql).fetchall()
        if len(rows) == 0:
            print(f"PASS {sql_path.name}")
        else:
            print(f"FAIL {sql_path.name}")
            print(f"{   rows}")
            failed += 1
    
    con.close()

    if failed:
        sys.exit(1)

if __name__ == "__main__":
    main()