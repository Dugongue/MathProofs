# Removing symmetry when a small base exists

## Theorem 6

For two unary and binary relational structures with their full groups supplied, suppose each group has a pointwise base of size at most a fixed $b$. There is a polynomial reduction to rigid graph isomorphism. This applies to [the two partitions](Join.md) encoded as equivalence relations.

Take $b\ge1$ and nonempty domains. Allow repetitions to pad bases. Make vertices for all group orbits of ordered tuples of lengths $b$ and $b+1$. Color by length, equality pattern and all unary and binary data on coordinates. Mark base orbits at length $b$ by testing that orbit size equals group order. Record prefix projection onto the shorter level.

Write brackets for tuple orbits. Include the following ordered relation for every base $B$ of length $b$ and every tuple $x$ of length $b+1$.
$$
      ([B],[B,x_1],\ldots,[B,x_{b+1}],[x]).
$$
Use set semantics. This is polynomial by orbit traversal. Every original isomorphism induces an auxiliary one by conjugating the full groups.

Conversely choose a base $B$ and a representative $B'$ of the image orbit of $[B]$. Over $[B]$ the extensions $[B,v]$ are in bijection with points because the base stabilizer is trivial. Thus an auxiliary isomorphism determines a bijection $f$ by $[B,v]\mapsto[B',f(v)]$. The relation forces $[x]\mapsto[f(x)]$ on every longer tuple. Indeed a realizing target base can be moved to $B'$ simultaneously in every slot, after which each point is forced. Prefix projection gives the shorter level as well. The tuple colors imply that $f$ is an isomorphism since longer tuples contain at least two entries.

Every auxiliary automorphism therefore comes from an original automorphism and fixes all orbit nodes. Encode each relation tuple by one fresh node with separately colored coordinate nodes joining it to its entries. Distinguish node kinds and relations by colors. Extensions are unique since duplicate records are absent. Three private paths of lengths $1,2,3+i$ for each positive color $i$ remove colors with unique extension. Empty cases are immediate.

For the general supplied-group promise with bounded base, the negative-certificate question is therefore equivalent to rigid nonisomorphism. The reverse direction supplies trivial groups. This leaves the negative witness for rigid pairs unresolved.
