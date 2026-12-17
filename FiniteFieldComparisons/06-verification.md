# Verification and code listings

[Project index](README.md)

These are small exhaustive controls and arithmetic examples. They do not certify all theorems. Each listing is stored as a fenced Python block in a Markdown file. To reproduce the checks, save the blocks with the suggested names in the same folder and use Python 3.9 or newer with assertions enabled. No third-party libraries are required. The decoder accepts an exact count. It does not compute that count efficiently.

- [First comparison controls](07-checks.md) as `checks.py`

```text
3456
Clause and width tests passed
All 32 rank-one masks passed
All 67 four-sign codes passed at powers 2, 4, 6
All 243 shared-output comparisons passed
```

- [Binary and odd field controls](08-synthesis-checks.md) as `synthesis_checks.py`

```text
Anchor multiplicities 18
Support counts 243
GF(4) shears and colors, 1296 subgroup cases passed
Repeated-slot pure form comparisons 49152
```

- [Full-rank count decoder](09-decoder.md) as `decoder.py`
- [Graph, tensor and moment controls](10-frontiers-checks.md) as `frontiers_checks.py`

```text
Triangle full count in hex 0x3ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7ffff8000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000
Full-count Tutte round trips 75
One-entry-per-column histograms 343
Even moment offsets 3216
Odd-power sign switches passed
Cyclic predicate controls passed
Two-edge stabilizer refinements 1024
```


## What was tested

The initial number 3456 counts two-coordinate Smith image cases. All 67 binary linear subspaces of four coordinates were checked at powers 2, 4 and 6. The later tests compare 3216 code-offset-power cases with the predicted maximal scalar defect. The odd-power examples are finite sign checks at powers 3 and 5.

The anchor checks sum actual column solution counts for small endpoint vectors. The support cases include masks with blanks, zeros and ones. The shared-output and repeated-slot tests compare direct evaluation with the relevant reductions. The last tensor suite checks stabilizer refinement in two copies of the invertible two-dimensional binary group.

The 75 graphs are all labeled simple graphs on one through four vertices. The full-count test uses an independent span-state dynamic program before padding and rank-state transitions on blank columns. The decoder receives only the row count, edge count and full-rank count. Its recovered subgraph table is compared against independent subset enumeration. The triangle gives the polynomial x² + x + y.

## Run order

```text
python -B checks.py
python -B synthesis_checks.py
python -B frontiers_checks.py
```

The last script imports decoder.py. No compilation, network access or remote submission is needed.
