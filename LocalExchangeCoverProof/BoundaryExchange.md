# A boundary exchange certificate

**Local lemma.** Suppose both color fibers of a Boolean cube satisfy delta exchange. Let \(x,y\) be two same-color vertices at distance four, each incident to at least one cut edge. For every coordinate \(i\) on which they differ, there is another differing coordinate \(j\) such that \(x^{\{i,j\}}\) has their color and is incident to a cut edge.

**Reduction to the certificate.** Normalize the vertices to \(\varnothing\) and \(abcd\), their common color to red, and the prescribed coordinate to \(a\). If \(a\) is blue, red exchange from \(\varnothing\) towards \(abcd\) already gives the desired vertex, adjacent to blue \(a\). Otherwise the three candidates \(ab,ac,ad\) must each be either blue or red with all neighbors red if the conclusion fails. Choose one blue neighbor for each endpoint. Let its direction be \(e\) for \(\varnothing\) and \(f\) for \(abcd\). Then \(e\ne a\). The directions \(e,f\) can include up to two extra coordinates. Restrict to the face on \(\{a,b,c,d,e,f\}\). The two witness edges remain in the face, and so does every neighbor required from an isolated red candidate in that face. Delta exchange is preserved by the restriction.

Permute \(b,c,d\) to normalize the subset of isolated red candidates and then the ordered pair of witness directions. Any external direction is labeled by its first appearance in \((e,f)\). This gives the 44 cases below. Twenty-one cases assign opposite colors to one vertex. In each of the remaining 23 cases, unit propagation using only delta exchange reaches a contradiction. In a propagation step for color \(q\), if both endpoints have color \(q\) and all but one allowed exchange have the opposite color, the remaining exchange must have color \(q\). Equivalently, write one clause requiring one endpoint to differ from \(q\) or one allowed exchange to have color \(q\). The checker also allows the same unit rule to force an endpoint to differ from \(q\).

**Application.** A direction is active in a cut component if any cut edge in that component uses it. The synchronization argument in the short-witness theorem shows that a nonisolated, same-color distance-two vertex is in the component whenever at least one of the two differing coordinates is active there. Indeed, if the pair had no short witness, synchronization would exclude both directions throughout the component. Apply the local lemma within the common face of two successive disjoint short-witness moves. Their endpoints are in the same cut component and differ on four active directions. The candidate from the local lemma lies in that component and is at distance two from each endpoint. The short-witness theorem supplies both replacement moves. The shortest-path exchange argument then gives even exchange in every dimension. [Short-witness theorem](Overlap.md)

## Reproducible checker

Bit masks encode vertices and the four initial coordinate bits are \(1,2,4,8\). A signed literal of magnitude \(v+1\) requires vertex \(v\) to be blue when positive or red when negative.

```python
from itertools import permutations


def exchange_clauses(n):
    coords = tuple(1 << k for k in range(n))
    for x in range(1 << n):
        for y in range(1 << n):
            diff = [i for i in coords if (x ^ y) & i]
            for i in diff:
                candidates = [x ^ i] + [x ^ i ^ j for j in diff if j != i]
                for sign in (-1, 1):
                    yield (-(x + 1) * sign, -(y + 1) * sign) + tuple(
                        (v + 1) * sign for v in candidates
                    )


def normalize(isolated, e, f):
    labels = (2, 4, 8)
    alternatives = []
    for order in permutations(labels):
        rename = dict(zip(labels, order))
        alternatives.append((sum(rename[j] for j in labels if isolated & j),
                             rename.get(e, e), rename.get(f, f)))
    return min(alternatives)


def cases():
    for isolated in (0, 2, 6, 14):
        for e in (2, 4, 8, 16):
            for f in (1, 2, 4, 8, 16, 32) if e == 16 else (1, 2, 4, 8, 16):
                if normalize(isolated, e, f) != (isolated, e, f):
                    continue
                n = max(4, e.bit_length(), f.bit_length())
                fixed = [(0, -1), (1, -1), (15, -1), (e, 1), (15 ^ f, 1)]
                for j in (2, 4, 8):
                    z = 1 ^ j
                    fixed.append((z, -1 if isolated & j else 1))
                    if isolated & j:
                        fixed.extend((z ^ (1 << k), -1) for k in range(n))
                yield n, fixed


def propagate(values, clauses):
    count = 0
    while True:
        previous = count
        for clause in clauses:
            word = [values[abs(lit) - 1] * (1 if lit > 0 else -1) for lit in clause]
            if 1 in word:
                continue
            if word.count(0) == 0:
                return count
            if word.count(0) == 1:
                lit = clause[word.index(0)]
                values[abs(lit) - 1] = 1 if lit > 0 else -1
                count += 1
        if previous == count:
            raise RuntimeError('unresolved case')


clauses_by_arity = {n: tuple(exchange_clauses(n)) for n in (4, 5, 6)}
immediate = propagated = maximum = 0
for n, fixed in cases():
    values = [0] * (1 << n)
    for vertex, color in fixed:
        if values[vertex] == -color:
            immediate += 1
            break
        values[vertex] = color
    else:
        maximum = max(maximum, propagate(values, clauses_by_arity[n]))
        propagated += 1
if (immediate, propagated, maximum) != (21, 23, 19):
    raise RuntimeError((immediate, propagated, maximum))
print(f'{immediate} immediate, {propagated} propagated, max {maximum} assignments')
```
