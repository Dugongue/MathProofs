# Complementary delta-matroids and read-two shortlex canonization

**Both output fibers are coverable at every arity whenever both satisfy delta-matroid exchange.** In fact each connected component of the even-neighbor graph of either fiber is already an even delta-matroid. It can serve as its own cover.

The arity-six census counted **171,511,816** labeled Boolean truth tables with exchange in both output fibers. An exhaustive computation verified a stronger statement on these tables. Within either fiber component, every pair of tuples at Hamming distance two can be joined by even-neighbor moves in a face of dimension at most three. An independent implementation also checked both assertions. [Census and proof of exhaustion](Census.md)

## Arbitrary-arity dichotomy

Fix any finite Boolean predicate library of arbitrary fixed arities. A family specifies an ordered list of predicates and their scopes for each input length by a deterministic logspace transducer. The predicates use distinct positions within each scope. Every input position occurs in at most two scopes. The shortlex function takes a word to the shortest word with the same output label, choosing the lexicographically least among ties.

Include both output fibers of each library predicate in the following tests.

- One of coordinatewise AND, OR, ternary majority, or ternary xor preserves all fibers.
- Every fiber obeys delta-matroid exchange. For feasible tuples x,y and a coordinate i in their difference, x with i flipped is feasible or x with i and a second differing coordinate flipped is feasible.

If either test passes, every family has a polynomial-time shortlex function. If both tests fail, the library supports a fixed logspace-uniform family with an $\mathsf{FP}^{\mathsf{NP}}$-complete shortlex function and a $\mathsf{P}^{\mathsf{NP}}$-complete indexed bit. These are polynomial-time metric and many-one reductions respectively. Each hard input is an actual member of a fiber confined to one length. [Cover theorem and local-to-global proof](LocalToGlobal.md) · [Hardness proof with supplied representatives](Hardness.md)

The polynomial side combines bounded-prefix feasibility with the two applicable algorithms. A common operation gives the corresponding Schaefer algorithm. For the exchange test, the cover theorem gives polynomial-time Boolean edge-CSP feasibility by the algorithm of Kazda, Kolmogorov and Rolínek. A pinned prefix restricts the fibers to coordinate faces. Exchange of both fibers persists under each such restriction because all tuples agree at every pinned coordinate. An unpinned position used twice is a graph edge between constraint vertices. A once-used position gets a private vertex allowing both values, and a never-used position is free. The algorithm scans lengths up to the input length and, at the least feasible length, tries each next bit in order 0,1. [Schaefer](https://doi.org/10.1145/800133.804350) · [Kazda, Kolmogorov and Rolínek, Theorem 11](https://arxiv.org/abs/1602.03124)

## Explicit tuple lists

The cover computation is polynomial even if arity varies and a relation is supplied by a sparse list of feasible tuples. With a membership dictionary on the input list, traverse the even-neighbor graph by trying each coordinate pair at each reached tuple. Accept a pair of flips as a move if the resulting tuple is on the list and at least one of its two intermediate single flips is absent. There are at most as many reached tuples as listed tuples. This makes the class of delta-matroids with delta-matroid complements efficiently coverable in the sense of Theorem 11. Hence explicit Boolean edge-CSP feasibility and lexicographic witness recovery over this class take deterministic polynomial time, with variable arity measured in the explicit input length.

Membership in this class can also be recognized in polynomial time with only the feasible list, even if its complement would be exponentially larger. Check exchange on the listed tuples directly. For the other color, enumerate a listed tuple $u$ and an axis $i$ such that $x=u\oplus i$ is outside the list. These are precisely the starting tuples and first flips for which complement exchange is at issue. Let $J$ consist of the other axes $j$ for which $x\oplus i\oplus j$ is on the list. Complement exchange fails at $x,i$ exactly if some tuple of the subcube
\[
 \{x\oplus i\oplus T : T\subseteq J\}
\]
is outside the list. Indeed all differing axes of a failing target apart from $i$ must lack a feasible second flip in the complement. If this subcube has more rows than the list, the failure is immediate by cardinality. Otherwise enumerate those rows and query the dictionary. This yields an explicit recognition algorithm with polynomial cost in arity and list length.

## Verification scope

The covering theorem combines an exhaustive dimension-six check with a written proof for every dimension. The separate complexity reductions are written proofs. The source of the finite check is included and can be rerun with a C++20 compiler. [Census source](CensusSource.md)
