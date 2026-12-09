#!/usr/bin/env python3
"""Builds assets/data/cities.json (the bundled city list used by the city
picker in Complete Profile / Edit Profile) from GeoNames dumps.

One-time setup (run on your own computer, it needs internet):
  1. Download https://download.geonames.org/export/dump/cities15000.zip
     and unzip it -> cities15000.txt   (cities with 15,000+ inhabitants)
  2. Download https://download.geonames.org/export/dump/CO.zip
     and unzip it -> CO.txt            (every Colombian place; used to add
     the municipality seats that are smaller than 15,000)
  3. From the repo root:
       python tools/build_cities.py cities15000.txt CO.txt

Output: assets/data/cities.json  ->  {"CO": ["Bogotá", ...], "US": [...]}
The file replaces the small starter list that ships with the app. Commit it.
GeoNames data is CC-BY 4.0 (credit: geonames.org).
"""
import json
import sys
import unicodedata

# GeoNames' main name differs from how people usually write a few cities.
RENAMES = {
    ("US", "New York City"): "New York",
    ("US", "Washington, D.C."): "Washington",
    ("MX", "Mexico City"): "Ciudad de México",
}

# Feature codes in CO.txt that mark a municipality seat or higher.
CO_CODES = {"PPLC", "PPLA", "PPLA2", "PPLA3"}


def clean(name: str) -> str:
    return unicodedata.normalize("NFC", name.strip())


def main() -> None:
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    cities: dict[str, set[str]] = {}

    def add(cc: str, name: str) -> None:
        name = RENAMES.get((cc, name), name)
        name = clean(name)
        if name:
            cities.setdefault(cc, set()).add(name)

    with open(sys.argv[1], encoding="utf-8") as f:
        for line in f:
            cols = line.rstrip("\n").split("\t")
            if len(cols) < 15:
                continue
            add(cols[8], cols[1])

    if len(sys.argv) >= 3:
        with open(sys.argv[2], encoding="utf-8") as f:
            for line in f:
                cols = line.rstrip("\n").split("\t")
                if len(cols) < 15:
                    continue
                if cols[6] == "P" and cols[7] in CO_CODES:
                    add("CO", cols[1])

    out = {cc: sorted(v) for cc, v in sorted(cities.items())}
    with open("assets/data/cities.json", "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, separators=(",", ":"))
    print(f"{len(out)} countries, {sum(len(v) for v in out.values())} cities")


if __name__ == "__main__":
    main()
