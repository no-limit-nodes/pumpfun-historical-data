#!/usr/bin/env python3
"""Run the DuckDB recipes in ./queries against the sample (or your own files).

  python run.py                    run every recipe
  python run.py trade_price        run one recipe
  python run.py --data /my/export  use another folder that contains tables/*.parquet
  python run.py --schema           print every table and its columns as Markdown
"""
import argparse
import os
import pathlib
import sys

import duckdb

ROOT = pathlib.Path(__file__).resolve().parent


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("recipe", nargs="*", help="recipe names (file names in queries/ without .sql)")
    ap.add_argument("--data", default=str(ROOT / "sample"), help="folder that contains tables/*.parquet")
    ap.add_argument("--schema", action="store_true", help="print tables and columns as Markdown")
    args = ap.parse_args()

    data = pathlib.Path(args.data).resolve()
    if not (data / "tables").is_dir():
        print(f"No tables/ folder in {data}. Run: python download_sample.py", file=sys.stderr)
        return 1

    recipes = sorted((ROOT / "queries").glob("*.sql"))
    if args.recipe:
        wanted = {r.removesuffix(".sql") for r in args.recipe}
        recipes = [p for p in recipes if p.stem in wanted]
        missing = wanted - {p.stem for p in recipes}
        if missing:
            print(f"Unknown recipe: {', '.join(sorted(missing))}", file=sys.stderr)
            return 1

    os.chdir(data)  # recipes read 'tables/<name>.parquet'
    con = duckdb.connect()
    con.sql("SET TimeZone = 'UTC'")

    if args.schema:
        for f in sorted(pathlib.Path("tables").glob("*.parquet")):
            cols = con.sql(f"DESCRIBE SELECT * FROM '{f.as_posix()}'").fetchall()
            rows = con.sql(f"SELECT count(*) FROM '{f.as_posix()}'").fetchall()[0][0]
            print(f"\n### {f.stem}\n\n{len(cols)} columns, {rows} sample rows.\n")
            print("| Column | Type |\n| --- | --- |")
            for name, ctype, *_ in cols:
                print(f"| `{name}` | {ctype} |")
        return 0

    for path in recipes:
        print(f"\n== {path.stem} ==")
        con.sql(path.read_text()).show(max_width=220, max_rows=40)
    return 0


if __name__ == "__main__":
    sys.exit(main())
