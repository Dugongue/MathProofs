# One graph for an adaptive transcript

Take a deterministic polynomial-time machine with a polynomial clock and at most $q=q(n)$ GI queries. Guess the answers in order and simulate. Require exactly $q$ bits with unique zero padding after the last query. Preprocess trivial or malformed questions deterministically.

For each nontrivial query construct two equally tagged connected pieces. Use a common fresh color for the old vertices of this query and add a universal root of a second query-specific color to each piece. Take the disjoint union $X$ across queries. Two roots of the same tag belong to the same orbit of $\operatorname{Aut}(X)$ exactly when the queried graphs are isomorphic. One can include a single uniquely colored dummy point at all times.

## Unique subgroup records

Guess a table representing a subgroup $H$ on the vertices of $X$. For each $i$ and each image $j$, use a blank or the lexicographically least element fixing $1,\ldots,i-1$ and sending $i$ to $j$. Check all entries as automorphisms. Generate $H$ from the entries, recompute its whole table and require exact agreement. Each subgroup has exactly one passing table since the indicated elements generate by stabilizer decomposition. Use fixed encodings for blanks and ordering. These operations, group order and orbit tests are polynomial by [permutation group algorithms](https://hdl.handle.net/1813/6282).

Require every guessed answer bit in use to agree with the corresponding root test in $H$. If $H$ is full, all answers are correct by induction through the adaptive computation. A wrong transcript passing so far therefore uses a proper subgroup of its own graph.

## Counting paths

Guess the $d$ bits and $t$ permutations prescribing an item of [the orbit test](Hashing.md). For each permutation $g$ require

$$
g(i)=\min\{g(j):j\in H_{<i} i\}
$$

for every $i$, where $H_{<i}$ fixes the earlier points. This selects exactly one element of $gH$ by successive minimization. Hash the auxiliary bits and the resulting labeled copies, **without** the permutations. Require the selected prefix of zeros.

When $H$ is full, each labeled copy has exactly one normalized permutation. There is therefore one accepting witness per hit on the correct transcript. When $H$ is proper, many normalized permutations can represent one copy. We use only the implication that any acceptance gives a hit.

There are at most $2^{n+q}$ possible input and transcript pairs. The chance that any has a hit for any proper subgroup is at most

$$
2^{n+q}8s\,2^{-t}\le 2^{-6s}.
$$

The probability that one of the at most $2^n$ correct transcripts has zero or at least $k$ hits at the full group is bounded by

$$
2^n\left(e^{-4s}+(e/8)^{k+1}+(e/8)^k\right).
$$

The sum of these bounds is below $2^{-n}$. On every other shared string all inputs simultaneously have a unique surviving transcript and group, and between one and $k-1$ accepting witnesses. Fix all remaining encoding lengths and padding to avoid spurious branches.

A deterministic GI oracle computation can obtain the full group of a graph by asking ordered pin queries for successive images and recovering the least representative by testing each possible next image. The same theorem thus covers functions of the full group even when it was not supplied. It also applies to polynomially many such functions in one computation. Filtering the unique output bit or string introduces no multiplicative ambiguity.
