# Minimum observation cost with sparse binary errors

An unknown vector $x$ lies in $\mathbb F_2^n$. Test $i$ reveals $u_i\cdot x$ for price $c_i\ge 0$. A reported vector $a$ succeeds if $x+a\in E$, where $E$ is any explicitly listed set. For example, different measurement errors may be allowed on different coordinates, or a whole collection of error patterns may be acceptable without the zero pattern being among them.

**Result.** The exact adaptive worst-case price can be computed in time polynomial in dimension and total test encoding length, times $s^{O(1+\log s)}$ for $s=\max(2,|E|)$. The output consists of a fixed test list and a shift. The decoder solves one linear system. Neither its construction nor its use requires a table with $2^n$ entries.

### Why one branch suffices

Follow the transcript of zero in any correct decision tree. Its tests have common nullspace $H$. Every $h\in H$ follows the same branch, so its answer $a$ satisfies $a+H\subseteq E$. Conversely, take any such branch list. Given real readings, solve the linear equations for one $z$ and output $z+a$. The input satisfies $x+z\in H$, proving success. This argument also works for zero prices and repeated tests. Its group-theoretic generalization is the Lean theorem UETranslate.exactTranslate. The algorithm below and its running time have informal proofs.

### Search by directions

For every $H$ such that some $a+H\subseteq E$, retain the tests in $H^\perp$ and greedily select independent rows in order of increasing price. Accept this candidate only if the selected rank is $n-\dim H$. In that case the nullspace is exactly $H$. Every test list with this nullspace contains a basis of $H^\perp$. The greedy basis has minimum price since at each price threshold its selected prefix has full rank among the eligible rows at that threshold, so each selected price is at most the corresponding price in any other sorted basis. Nonnegative prices let us discard dependent rows. Minimizing these candidates gives the exact price, with no candidate meaning impossibility.

Maintain $C_H=\{a:a+H\subseteq E\}$. Start with $C_0=E$. On adjoining an independent vector $v$, replace $C_H$ by $C_H\cap(C_H+v)$. The extensions with nonempty intersection are precisely those with $v$ a difference of two centers lying in distinct cosets of $H$, i.e. $v\in(C_H+C_H)\setminus H$. Enumerate only the unique reduced row echelon basis of each direction, with the most significant bit as pivot and rows ordered by increasing pivot. Every prefix of such a basis also fits, and every next row has a new larger pivot with all old pivots zero. Conversely these rules preserve reduced form. Thus no direction is missed or counted twice.

Each fitting direction has dimension at most $\lfloor\log_2 |E|\rfloor$ for nonempty $E$. Each node tries at most $|E|^2$ differences and otherwise does polynomial work, giving the claimed bound. Empty $E$ yields no plan. This bound uses explicit ambient dimension, not logarithmic encoding of $n$.

### Example and checks

In dimension 256 take all coordinate tests at unit price and one free parity of bits 0 and 1. Using integers for bit masks, set $E=\{3,7,11,15,16\}$. The first four patterns form a translate of the span of bits 2 and 3. Omit those two coordinates and replace the first coordinate reading by its free parity with the second. The resulting price is 253. No fitting direction has dimension above 2, so at least 254 independent readings are needed, at most one of them free. The program finds nine fitting directions and price 253.

Run `python test_parity_errors.py` after extraction. The tests compare optimum and impossibility against the full adaptive Engine profile for all 256 error sets on three bits with a fixed weighted menu, then for 500 seeded random small problems. They check every decoded answer on the feasible small cases, a modified answer, and both budget decisions for the 256-bit example. These checks passed. Verification replays the optimization and checks the winning cell directly.

The atom has kind `parity_errors`, a nonnegative dimension, tests as pairs of integer mask and nonnegative integer price, a list of error masks and a nonnegative integer budget. Register with `parity_errors.register()` before combining atoms. The Boolean result says whether the inner observation budget suffices. An outer portfolio pays its own separate costs for these Boolean decisions. Call the module's solve function directly for a plan or use its command line with the standard Engine actions.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Parity.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Parity.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## parity_errors.py

~~~python
"""Exact parity planning with a sparse set of admissible errors."""
from itertools import combinations
import engine


def bit(u, x):
    return (u & x).bit_count() & 1


def natural(x):
    return type(x) is int and x >= 0


def recognizes(p):
    if type(p) is not dict or set(p) != {"kind", "dimension", "tests", "errors", "budget"}:
        return False
    n = p["dimension"]
    word = lambda x: natural(x) and x.bit_length() <= n
    return (p["kind"] == "parity_errors" and natural(n) and natural(p["budget"])
            and type(p["errors"]) is list and all(map(word, p["errors"]))
            and type(p["tests"]) is list and all(
                type(r) is list and len(r) == 2 and word(r[0]) and natural(r[1])
                for r in p["tests"]))


def bounds(p):
    return dict(law="affine flats and minimum weight bases",
                dimension=p["dimension"], rows=len(p["tests"]),
                errors=len(set(p["errors"])))


def flats(errors):
    """Yield one affine flat for each direction that fits."""
    if not errors:
        return
    todo = [((), errors)]
    while todo:
        rows, centers = todo.pop()
        yield rows, min(centers)
        pivots = sum(1 << (r.bit_length()-1) for r in rows)
        last = rows[-1].bit_length() if rows else 0
        vectors = {a ^ b for a, b in combinations(centers, 2)}
        for v in sorted(vectors):
            if v.bit_length() > last and not v & pivots:
                both = {a for a in centers if a ^ v in centers}
                todo.append((rows+(v,), both))


def solve(p):
    if not recognizes(p):
        raise ValueError("bad parity problem")
    tests = p["tests"]
    order = sorted(range(len(tests)), key=lambda i: tests[i][1])
    best, count = None, 0
    for H, a in flats(set(p["errors"])):
        count += 1
        chosen, basis, cost = [], {}, 0
        for i in order:
            u, price = tests[i]
            if any(bit(u, v) for v in H):
                continue
            while u:
                k = u.bit_length()
                if k not in basis:
                    basis[k] = u
                    chosen.append(i)
                    cost += price
                    break
                u ^= basis[k]
        if len(basis) + len(H) == p["dimension"] and (
                best is None or cost < best["cost"]):
            best = dict(cost=cost, queries=chosen, shift=a, direction=list(H))
    return dict(answer=best is not None and best["cost"] <= p["budget"],
                optimum=best, directions=count)


def decode(p, plan, observations):
    """Return one accepted answer, reading bits in plan order."""
    if len(observations) != len(plan["queries"]):
        raise ValueError("wrong number of readings")
    basis = {}
    for i, y in zip(plan["queries"], observations):
        if type(y) is not int or y not in (0, 1):
            raise ValueError("expected bits")
        u = p["tests"][i][0]
        while u and u.bit_length() in basis:
            v, z = basis[u.bit_length()]
            u, y = u ^ v, y ^ z
        if not u:
            raise ValueError("dependent plan")
        basis[u.bit_length()] = (u, y)
    x = 0
    for k, (u, y) in sorted(basis.items()):
        if bit(u, x) != y:
            x |= 1 << (k - 1)
    return x ^ plan["shift"]


def verify(p, r):
    """Replay optimization and check the winning flat directly."""
    if not recognizes(p):
        return False
    try:
        if engine.canonical(solve(p)) != engine.canonical(r):
            return False
        w = r["optimum"]
        if w is None:
            return True
        cell = {w["shift"]}
        for v in w["direction"]:
            cell |= {x ^ v for x in cell}
        tests = [p["tests"][i] for i in w["queries"]]
        return (cell <= set(p["errors"]) and
                len(cell) == 1 << (p["dimension"] - len(tests)) and
                all(bit(u, x ^ w["shift"]) == 0 for u, _ in tests for x in cell)
                and sum(c for u, c in tests) == w["cost"]
                and decode(p, w, [0]*len(tests)) == w["shift"])
    except (KeyError, TypeError, ValueError, IndexError):
        return False


def register():
    import sys
    engine.MODULES["parity_errors"] = sys.modules[__name__]


if __name__ == "__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_parity_errors.py

~~~python
"""Check compressed optimization against full adaptive search."""
from random import Random
import engine
import parity_errors as pe


def problem(n, tests, errors, budget=3):
    return dict(kind="parity_errors", dimension=n, tests=tests, errors=errors, budget=budget)


def explicit(p):
    worlds = range(1 << p["dimension"])
    game = engine.Profile.from_tests(list(map(str, range(len(p["tests"])))),
                                      [c for _, c in p["tests"]], list(map(str, worlds)))
    game.worlds = (1 << len(worlds)) - 1
    game.bits = [sum(1 << x for x in worlds if pe.bit(u, x)) for u, _ in p["tests"]]
    game.ok = {str(a):sum(1 << (e ^ a) for e in set(p["errors"])) for a in worlds}
    if game.cell_failure(game.available) is not None:
        return None
    price, tree = game.optimize()
    assert price == game.check_plan(tree, game.worlds)
    return price


def check(p):
    optimum = explicit(p)
    r = pe.solve(p)
    assert pe.verify(p, r)
    assert r["answer"] == (optimum is not None and optimum <= p["budget"])
    w = r["optimum"]
    assert (None if w is None else w["cost"]) == optimum
    if w:
        for x in range(1 << p["dimension"]):
            a = pe.decode(p, w, [pe.bit(p["tests"][i][0], x) for i in w["queries"]])
            assert x ^ a in p["errors"]
    assert not pe.verify(p, dict(r, answer=not r["answer"]))


if __name__ == "__main__":
    pe.register()
    for mask in range(256):
        check(problem(3, [[1, 8], [2, 3], [4, 2], [3, 4], [7, 1]],
                      [x for x in range(8) if mask >> x & 1]))
    rng = Random(137)
    for _ in range(500):
        n = rng.randrange(6)
        d = 1 << n
        check(problem(n, [[rng.randrange(d), rng.randrange(7)] for i in range(rng.randrange(9))],
                      [rng.randrange(d) for _ in range(rng.randrange(d+2))]))
    p = problem(256, [[1 << i, 1] for i in range(256)] + [[3, 0]], [3, 7, 11, 15, 16], 253)
    r = pe.solve(p)
    assert pe.verify(p, r) and r["optimum"]["cost"] == 253
    assert engine.verify(p, engine.solve(p))
    assert engine.verify(dict(p, budget=252), engine.solve(dict(p, budget=252)))
    for bad in (dict(p, dimension=True), dict(p, errors=[-1]), dict(p, tests=[[1, False]])):
        assert not pe.recognizes(bad)
    print("756 adaptive comparisons passed", r["directions"], r["optimum"]["cost"])
~~~
