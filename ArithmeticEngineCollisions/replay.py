"""Finite incidence and observation checks. Optional Engine replay uses --engine."""
import sys
from fractions import Fraction
from itertools import product
from functools import lru_cache
from math import inf


def rank(rows):
    basis = {}
    for row in rows:
        a = list(map(Fraction, row))
        for j in range(len(a)):
            if not a[j]:
                continue
            if j not in basis:
                basis[j] = [v / a[j] for v in a]
                break
            a = [v - a[j] * w for v, w in zip(a, basis[j])]
    return len(basis)


def incidence(labels, colors):
    n = len(labels)
    # A has 1 to 3 independent witness names per positive input.
    owners = [i for i in range(n) if labels[i] for _ in range(1 + i % 3)]
    a = [[int(i == j) for j in owners] for i in range(n)]
    ba = [[int(colors[i] == colors[j]) for j in owners] for i in range(n)]
    mixed = 0
    optimum = 0
    for c in set(colors):
        block = [y for y, z in zip(labels, colors) if z == c]
        p, b = sum(block), len(block) - sum(block)
        mixed += int(min(p, b) > 0)
        optimum += min(p, b)
    assert rank([x + y for x, y in zip(a, ba)]) - rank(a) == mixed
    assert optimum == min(sum(y != d[z] for y, z in zip(labels, colors))
                          for d in product((0, 1), repeat=max(colors) + 1))


def compare(rows, costs, use_engine):
    @lru_cache(None)
    def price(group):
        if len({y for _, y in group}) <= 1:
            return 0
        best = inf
        for j, cost in enumerate(costs):
            parts = [tuple(r for r in group if r[0][j] == b) for b in (0, 1)]
            if all(parts):
                best = min(best, cost + max(map(price, parts)))
        return best

    exact = price(tuple(rows))
    if use_engine:
        import symbolic
        names = ["q" + str(j) for j in range(len(costs))]
        atoms = {x: dict(kind="arithmetic", prefix=[], formula=["<=", {}, j])
                 for j, x in enumerate(names)}
        atoms["y"] = dict(kind="missing")
        # Purchasable atoms are distinct formal tokens. No arithmetic execution.
        patterns = [["and"] + [x if bit else ["not", x]
                               for x, bit in zip(names + ["y"], bits + (y,))]
                    for bits, y in rows]
        outside = ["not", ["or"] + patterns]
        task = dict(kind="symbolic", atoms=atoms, costs=dict(zip(names, costs)),
                    accept={"yes": ["or", outside, "y"],
                            "no": ["or", outside, ["not", "y"]]})
        contract = symbolic.Contract(task)
        plan = contract.plan()
        assert contract.verify_plan(plan)
        assert exact == (inf if plan is None else plan["price"])
    return exact


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    use_engine = "--engine" in sys.argv
    for labels in product((0, 1), repeat=4):
        for colors in product(range(3), repeat=4):
            incidence(labels, colors)
    print("1296 incidence and decoding checks passed")
    universe = [(bits, y) for bits in product((0, 1), repeat=2) for y in (0, 1)]
    impossible = 0
    for mask in range(1, 256):
        rows = [row for i, row in enumerate(universe) if mask >> i & 1]
        price = compare(rows, (1, 3), use_engine)
        mixed = len({b for b, _ in rows}) < len(rows)
        assert (price == inf) == mixed
        impossible += mixed
    print("255 relations checked,", impossible, "impossible")
    assert impossible == 175
    if use_engine:
        print("All 255 Symbolic Portfolios plans or impossibility results verified")
