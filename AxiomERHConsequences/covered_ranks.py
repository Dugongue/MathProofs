"""List Jain rank certificates whose cubic class-group GRH input is supplied by totally real ERH."""
import argparse
import ast
import csv
import hashlib
import io
from collections import Counter
from pathlib import Path
from urllib.request import urlopen

REVISION = "34113dc9525ee2d6f0ebc5285a82ccdd7941f281"
EXPECTED_INDEX = "7e11e46c996a4eafd99ec1c832618f67fa1824ae77b90de774bb00f531c68f95"
URL = f"https://raw.githubusercontent.com/rjain2470/rankbound/{REVISION}/witnesses.tsv"


def discriminant(model):
    a1, a2, a3, a4, a6 = map(int, model.split(","))
    b2 = a1 * a1 + 4 * a2
    b4 = a1 * a3 + 2 * a4
    b6 = a3 * a3 + 4 * a6
    b8 = a1 * a1 * a6 + 4 * a2 * a6 - a1 * a3 * a4 + a2 * a3 * a3 - a4 * a4
    delta = -b2 * b2 * b8 - 8 * b4**3 - 27 * b6**2 + 9 * b2 * b4 * b6
    c4 = b2**2 - 24 * b4
    c6 = -b2**3 + 36 * b2 * b4 - 216 * b6
    if not delta or c4**3 - c6**2 != 1728 * delta:
        raise ValueError("Invalid model discriminant")
    return delta


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("index", nargs="?", type=Path, help="Optional local copy of the pinned witnesses.tsv")
    parser.add_argument("--list", action="store_true", help="Print each qualifying ICARM number and exact rank")
    args = parser.parse_args()
    if args.index:
        raw = args.index.read_bytes()
    else:
        with urlopen(URL, timeout=90) as response:
            raw = response.read()
    if hashlib.sha256(raw).hexdigest() != EXPECTED_INDEX:
        raise ValueError("The index differs from the pinned release")
    print("index sha256", EXPECTED_INDEX)
    rows = list(csv.DictReader(io.StringIO(raw.decode("utf-8")), delimiter="\t"))
    if len(rows) != 8172 or len({r["icarm_id"] for r in rows}) != len(rows):
        raise ValueError("Unexpected row inventory")
    counts = Counter()
    models = set()
    for row in rows:
        if row["GRH"] != "yes" or row["rank = r?"] != "yes":
            continue
        if any(order % 2 == 0 for order in ast.literal_eval(row["torsion"])):
            raise ValueError(f"Unexpected descent type for {row['name']}")
        model = row["minimal model"]
        if discriminant(model) < 0:
            continue
        if not row["verified"].strip() or len(row["sha256"]) != 64 or model in models:
            raise ValueError(f"Unexpected certificate metadata for {row['name']}")
        models.add(model)
        rank = int(row["rank lower bound"])
        if rank != int(row["rank upper bound"]):
            raise ValueError(f"Bounds differ for {row['name']}")
        counts[rank] += 1
        if args.list or rank >= 31:
            print("ICARM", row["icarm_id"], "rank", rank)
    print("eligible exact-rank records", sum(counts.values()))
    print("by rank", sorted(counts.items()))


if __name__ == "__main__":
    main()
