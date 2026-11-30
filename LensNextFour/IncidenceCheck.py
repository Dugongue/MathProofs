"""Verify finite-dimensional F3 phase certificates for eleven named graph minors.

Run with Python 3 from any directory. Only the standard library is used.
The polynomial interpolation argument establishing exactness is in Incidence.md.
"""

import itertools
import json
from functools import lru_cache
from pathlib import Path


EXPECTED = {
    19: "HFwO]Kf", 20: "I]q?a?n@o", 21: "IHIWuFGo_", 23: "GFzfF?",
    26: "H?]ufBo", 30: "Fvz~o", 31: "GlfH]{", 32: "Hl`HGvV",
    33: "HhcIHmv", 34: "IhEGICRiw", 35: "JhEIDSD?ga_",
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def graph6_edges(code):
    n = ord(code[0]) - 63
    require(1 <= n <= 62, "expected short graph6")
    bits = "".join(format(ord(char) - 63, "06b") for char in code[1:])
    pairs = [(i, j) for j in range(n) for i in range(j)]
    require(len(bits) == 6 * ((len(pairs) + 5) // 6), "invalid encoding length")
    require("1" not in bits[len(pairs):], "invalid padding")
    return n, [pair for pair, bit in zip(pairs, bits) if bit == "1"]


def interpolation_stencil(d):
    zero = (0,) * d
    yield zero
    for i in range(d):
        for value in (1, 2):
            point = list(zero)
            point[i] = value
            yield tuple(point)
    for i, j in itertools.combinations(range(d), 2):
        point = list(zero)
        point[i] = point[j] = 1
        yield tuple(point)


def translate(point, direction, sign):
    return tuple((x + sign * step) % 3 for x, step in zip(point, direction))


def verify(cert):
    ordinal = cert["catalogue_ordinal"]
    require(cert["graph6"] == EXPECTED[ordinal], "wrong graph identifier")
    n, edges = graph6_edges(cert["graph6"])
    d = cert["dimension_exponent"]
    directions = cert["directions"]
    potentials = cert["potentials"]
    require(d == len(edges) - n + 1, "unexpected dimension")
    require(len(directions) == len(edges) and len(potentials) == n, "shape mismatch")
    for v in directions:
        require(len(v) == d and all(x in (0, 1, 2) for x in v), "invalid vector")
    for poly in potentials:
        for coeff, *indices in poly:
            require(coeff in (1, 2) and len(indices) <= 3, "expected nonzero cubic term")
            require(all(0 <= i < d for i in indices), "invalid monomial coordinate")

    @lru_cache(maxsize=None)
    def value(vertex, point):
        answer = 0
        for coeff, *indices in potentials[vertex]:
            for i in indices:
                coeff *= point[i]
            answer += coeff
        return answer % 3

    def apply(point, edge, sign):
        source, _ = edges[edge]
        target = translate(point, directions[edge], sign)
        phase = value(source, target) - value(source, point)
        return target, phase % 3

    def word(point, factors):
        phase = 0
        for edge, sign in factors:
            point, f = apply(point, edge, sign)
            phase += f
        return point, phase % 3

    incident = [[] for _ in range(n)]
    for e, (u, v) in enumerate(edges):
        incident[u].append((e, -1))
        incident[v].append((e, 1))

    weights = []
    zero = (0,) * d
    for v in range(n):
        end, phase = word(zero, incident[v])
        require(end == zero, "nonzero net vertex translation")
        weights.append(phase)
    require(sum(weights) % 3 == 1, "incorrect total charge")

    for x in interpolation_stencil(d):
        for e in range(len(edges)):
            require(word(x, [(e, 1)] * 3) == (x, 0), "edge order does not divide three")
        for v in range(n):
            require(word(x, incident[v]) == (x, weights[v]), "vertex phase varies")
            for first, second in itertools.combinations(incident[v], 2):
                require(word(x, [first, second]) == word(x, [second, first]),
                        "incident operators do not commute")
    return ordinal, d, weights


def main():
    source = Path(__file__).with_name("IncidenceCertificates.json")
    data = json.loads(source.read_text(encoding="utf-8"))
    require(data["modulus"] == 3, "expected modulus three")
    certificates = data["certificates"]
    require(sorted(row["catalogue_ordinal"] for row in certificates) == sorted(EXPECTED),
            "missing or duplicated certificate")
    for cert in certificates:
        ordinal, d, weights = verify(cert)
        print(f"PASS {ordinal}: {cert['graph6']} dimension 3^{d}, vertex weights {weights}")
    print(f"PASS {len(certificates)} exact polynomial certificates")


if __name__ == "__main__":
    main()
