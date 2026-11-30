"""Match the project Lean Gram data to every exact entry in the JSON certificate."""

import argparse
import ast
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import re


def read_rows(source, symbol, width):
    row_pattern = rf"^private def {symbol}Row(\d+) : Array .*? := #\[(.*)\]$"
    rows = {int(i): ast.literal_eval(f"[{entries}]")
            for i, entries in re.findall(row_pattern, source, re.M)}
    ordering = re.search(rf"^def {symbol} : Array .*? := #\[(.*)\]$", source, re.M)
    if not ordering:
        raise ValueError(f"missing assembled matrix {symbol}")
    order = ordering.group(1).split(", ")
    if order != [f"{symbol}Row{i}" for i in range(len(rows))]:
        raise ValueError(f"unexpected row order for {symbol}")
    if sorted(rows) != list(range(len(rows))) or any(len(row) != width for row in rows.values()):
        raise ValueError(f"bad row shape for {symbol}")
    return [rows[i] for i in range(len(rows))]


def compare(certificate, lean, output):
    cert_bytes, lean_bytes = certificate.read_bytes(), lean.read_bytes()
    data = json.loads(cert_bytes)
    source = lean_bytes.decode("utf-8").replace("\r\n", "\n")
    counts = {}
    for symbol, key, scalar in (
        ("z", "parent_gram", False),
        ("w", "marginal_free_principal", False),
        ("b", "contact_basis", True),
    ):
        field = data[key]
        den = int(re.search(rf"^def {symbol}Den : Nat := (\d+)$", source, re.M)[1])
        rows = read_rows(source, f"{symbol}Data", len(field[0]))
        if len(rows) != len(field):
            raise ValueError(f"wrong row count in {symbol}")
        count = 0
        for i, (row, expected) in enumerate(zip(rows, field)):
            for j, (entry, target) in enumerate(zip(row, expected)):
                lhs = Fraction(entry, den) if scalar else tuple(Fraction(x, den) for x in entry)
                rhs = Fraction(target) if scalar else tuple(map(Fraction, target))
                if lhs != rhs:
                    raise ValueError(f"entry mismatch for {symbol}[{i},{j}]")
                count += 1
        counts[key] = count
    report = {
        "certificate_sha256": hashlib.sha256(cert_bytes).hexdigest(),
        "lean_gram_data_sha256": hashlib.sha256(lean_bytes).hexdigest(),
        "matching_entries": counts,
    }
    payload = json.dumps(report, indent=2) + "\n"
    if output:
        output.write_text(payload, encoding="utf-8")
    print(payload, end="")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("certificate", type=Path)
    parser.add_argument("lean_data", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    compare(args.certificate, args.lean_data, args.output)
