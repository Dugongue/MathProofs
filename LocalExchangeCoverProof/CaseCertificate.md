# Symbolic proof of the two-step rules

The standalone Python verifier replays the unit deductions and the 23 additional clauses. [Proof and case definitions](CasesQW.md)

```python
"""Check two short-witness path rewrites by local exchange clauses."""

from __future__ import annotations

from collections import Counter
from functools import cache
from itertools import permutations


def normalize(*words):
    indices = {}
    return tuple(tuple(indices.setdefault(i, len(indices)) for i in word) for word in words)


def vertices(word, start=0):
    path = [start]
    for i in word:
        path.append(path[-1] ^ (1 << i))
    return path


def colors(path):
    # Literal v + 1 means vertex v has the starting fiber color.
    return frozenset(v + 1 if k % 2 == 0 else -v - 1 for k, v in enumerate(path))


def axes(mask):
    return tuple(i for i in range(mask.bit_length()) if mask & (1 << i))


def cases():
    coord = range(6)
    paths = list(permutations(coord, 2))
    paths.extend((k, i, j, k) for k, i, j in permutations(coord, 3))
    result = set()
    for left in ((0, 1), (0, 1, 2, 0)):
        for right in paths:
            diff = vertices(left)[-1] ^ vertices(right)[-1]
            if diff.bit_count() == 2:
                result.add(normalize(left, right, ()))
            if diff.bit_count() == 4:
                for i in axes(diff):
                    result.add(normalize(left, right, (i,)))
    return sorted(result)


@cache
def witnesses(n, start, end):
    i, j = axes(start ^ end)
    words = [(i, j), (j, i)]
    for k in range(n):
        if k not in (i, j):
            words.extend(((k, i, j, k), (k, j, i, k)))
    return [colors(vertices(word, start)) for word in words]


@cache
def exchange(n, maximum=4):
    clauses = set()
    for x in range(1 << n):
        for diff in range(1 << n):
            if not 3 <= diff.bit_count() <= maximum:
                continue
            y = x ^ diff
            for i in axes(diff):
                inter = [x ^ (1 << i)]
                inter.extend(x ^ (1 << i) ^ (1 << j) for j in axes(diff) if j != i)
                clause = tuple(sorted([-x - 1, -y - 1, *(z + 1 for z in inter)]))
                clauses.add(clause)
                clauses.add(tuple(sorted(-v for v in clause)))
    return clauses


def case_clauses(case):
    left, right, first_axis = case
    n = 1 + max((*left, *right))
    left_path = vertices(left)
    right_path = vertices(right, left_path[-1])
    end = right_path[-1]
    premises = {(v,) for v in colors(left_path) | colors(right_path)}
    if first_axis:
        i, = first_axis
        forbidden = []
        for j in axes(end):
            if j == i:
                continue
            middle = (1 << i) ^ (1 << j)
            for first in witnesses(n, 0, middle):
                for second in witnesses(n, middle, end):
                    forbidden.append(first | second)
    else:
        forbidden = witnesses(n, 0, end)
    failed = set()
    for color in forbidden:
        if all(-v not in color for v in color):
            failed.add(tuple(sorted(-v for v in color)))
    return n, premises, failed


def masks(clauses):
    return tuple(
        (sum(1 << (v - 1) for v in c if v > 0),
         sum(1 << (-v - 1) for v in c if v < 0))
        for c in sorted(clauses, key=lambda c: (len(c), c))
    )


def propagate(clauses, yes=0, no=0):
    """Return None on contradiction, or the residual clauses."""
    if yes & no:
        return None
    while True:
        before = yes | no
        remainder = []
        for p, n in clauses:
            if p & yes or n & no:
                continue
            p &= ~no
            n &= ~yes
            if not (p | n):
                return None
            if (p | n).bit_count() == 1:
                yes |= p
                no |= n
            else:
                remainder.append((p, n))
        if (yes | no) == before:
            return tuple(remainder)
        clauses = remainder


# Each row is (left coordinate word, right coordinate word, prescribed axis).
# A positive literal v + 1 means that vertex v has the starting color.
# Each listed clause follows by unit propagation under its negation.
CLOSING_CLAUSES = {
    ((0, 1), (2, 3, 4, 2), (3,)): ((12,),),
    ((0, 1), (2, 3, 4, 2), (4,)): ((30, -26), (-26,), (-25,)),
    ((0, 1, 2, 0), (0, 3, 4, 0), (3,)): ((-14, -29), (-29,), (13,)),
    ((0, 1, 2, 0), (0, 3, 4, 0), (4,)): ((28,), (19, 21, -18), (21, -18), (-20,)),
    ((0, 1, 2, 0), (3, 4), (3,)): ((-3,),),
    ((0, 1, 2, 0), (3, 4), (4,)): ((5, -19), (-3,)),
    ((0, 1, 2, 0), (3, 4, 5, 3), (4,)): ((23, -19, -3), (5, -23), (-3,), (-23,)),
    ((0, 1, 2, 0), (3, 4, 5, 3), (5,)): (
        (23, -49, -3, -37), (-36, -33, -3), (-33, -3), (-3,), (-39,),
    ),
}


def check_case(case):
    n, premises, failed = case_clauses(case)
    clauses = masks(premises | failed | exchange(n))
    lemmas = CLOSING_CLAUSES.get(case, ())
    for lemma in lemmas:
        (p, q), = masks([lemma])
        if propagate(clauses, q, p) is not None:
            raise RuntimeError(f"Unproved clause {lemma} in {case}")
        clauses = (*clauses, (p, q))
    if propagate(clauses) is not None:
        raise RuntimeError(f"Missing contradiction in {case}")
    return n, len(lemmas)


def main():
    counts = Counter()
    total_lemmas = 0
    checked = cases()
    if CLOSING_CLAUSES.keys() - set(checked):
        raise RuntimeError("A closing clause is assigned to an unused pattern")
    for case in checked:
        n, lemmas = check_case(case)
        status = "direct unit propagation" if not lemmas else "additional clauses"
        counts[(n, "commute" if case[-1] else "shorten", status)] += 1
        total_lemmas += lemmas
    for key, count in sorted(counts.items()):
        print(*key, count)
    print(f"Checked {len(checked)} patterns using {total_lemmas} additional clauses.")


if __name__ == "__main__":
    main()
```
