# A single test with degree controlled by one channel

Fix $d\ge4$. In a finite channel $A$ let $R_s=V(A)\setminus N_A[s]$ be the letters compatible with $s$. Suppose **either**

* $\chi(A)\le d$, or
* $\chi(A[R_s])\le d-1$ for every $s$.

Then $A$ is distinguished from every nonisomorphic finite channel $B$ by total independent-set counts in $A\boxtimes X$ versus $B\boxtimes X$ on connected simple $d$-regular tests $X$ of arbitrarily high girth, even with the logarithmic girth constraint of [the regular degree theorem](logarithmic-degree.md). There is no size or coloring assumption on $B$.

In particular in any finite catalogue a **single** such test identifies every qualifying member up to isomorphism against the whole catalogue, by [compression of observations](single-observation.md). Degree four covers all four-colorable channels and all channels whose compatible neighborhoods are three-colorable. This improves the direct [splitting bound](BoundedDegree.md) in this range.

## Proof

Assume all observations agree. Use the aligned coordinates of Sections 2–4 and 7 of [the regular degree theorem](logarithmic-degree.md), with red for $A$ and blue for $B$. On the two lists of singleton vectors $z$ consider the Boolean indicators

$$
 x_s(z)=[w_s,z]\qquad(s\in V(A)).
$$

The sum of a product of at most $d$ red clique functionals over either singleton list is the same. Indeed Section 7 gives this with the size class fixed to one, by changing one factor to a linear combination of blue factors if all slots are occupied. A product of $x_s$ with $s$ ranging over an independent set of $A$ equals a single red clique functional on both lists, by the transferred multiplication identity. Hence the sums of $\prod_{s\in W}x_s$ agree whenever $\chi(A[W])\le d$.

Under the first hypothesis this handles every $W$. Under the second, take any $W$ of chromatic number greater than $d$ and a minimal subset $U\subset W$ of chromatic number at least $d$. Its chromatic number is exactly $d$ by vertex deletion. No red singleton is compatible with all of $U$, by the local hypothesis. Thus the monomial for $U$ has sum zero over the red list and hence over the blue list. Since its values are Boolean, it vanishes on both. The same holds for $W$.

All Boolean monomial sums therefore agree. Expanding the products prescribing zeros and ones gives equality of the multiplicity of every pattern. To see that the pattern identifies a vector, recall that the red and blue singleton spans coincide. If the difference of two singleton vectors has zero pairings with all red singleton vectors, the singleton patterns agree, so their pairings with all red clique vectors agree by multiplication. The latter vectors span the full ambient space, where the pairing is nondegenerate. Thus the difference is zero. Matching vectors gives a bijection preserving compatibility and hence the channel. $\square$

The argument also applies if every inclusion-minimal induced subgraph of $A$ of chromatic number $d+1$ contains a subset of chromatic number at most $d$ with no common compatible letter in $A$. In this case each monomial of chromatic number greater than $d$ again contains a vanishing subproduct.
