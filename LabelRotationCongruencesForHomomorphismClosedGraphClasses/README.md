# Rotating labels: congruences for labelled graph classes closed under homomorphisms

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $\mathcal C$ be a class of graphs closed under homomorphic equivalence (for example the bipartite, triangle-free, 3-colourable or $C_5$-colourable graphs), and let $c(n)$ be the number of labelled members on $[n]$. A $p$-cycle acting on $p$ of the labels has very simple fixed graphs: the rotated vertices either form an independent set of twins, which folds to a single vertex, or carry a circulant graph on $\mathbb Z_p$, which for prime $p$ always contains a Hamiltonian $p$-cycle. This gives the master congruence
$$c(n)\equiv c(n-p+1)+(\text{circulant terms})\pmod p,$$
and the circulant terms vanish or are explicit in many cases. Consequences include: the number of labelled bipartite graphs is odd iff $n\not\equiv2\pmod 3$, is never divisible by $3$ or $5$, and is divisible by $7$ iff $n\equiv3\pmod6$; the number of labelled 3-colourable graphs satisfies the Padovan recurrence modulo $3$; and the number of triangle-free graphs on $[n]$ with no homomorphism to $C_5$ is divisible by $210$.

Applied to signed counts, the same rotation computes the top coefficients of the multilinear polynomial of every "threshold-three" graph property (increasing under homomorphisms, with the triangle as smallest accepted clique). We obtain its exact degree over $\mathbb F_2$ (period $3$ in $n$) and over $\mathbb F_3$ (period $2$), hence real degree $\binom n2$ for all $n\not\equiv2\pmod 6$.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 | Master congruence modulo any prime $p$, unsigned and (for odd $p$) signed | [Congruences](Congruences.md) §2 |
| Theorem 2, Cor. A, B | For triangle-free $\leftrightarrow$-closed classes, $c(n)\equiv c(n-1)+c(n-2)+[K_1\in\mathcal C]+[K_2\in\mathcal C]\pmod2$; bipartite, triangle-free, $H$-colourable counts are odd iff $n\not\equiv2\pmod3$; counts with a fixed non-bipartite triangle-free core are even | [Congruences](Congruences.md) §3 |
| Theorem 3, Cor. 4 | Triangle-free classes modulo odd $p$ (sum-free sets in $\mathbb Z_p$); classes of odd girth $>p$ are purely periodic modulo $p$ with period dividing $p-1$ | [Congruences](Congruences.md) §4 |
| Cor. 5 | Bipartite counts modulo $3,5,6,7$ | [Congruences](Congruences.md) §4 |
| Cor. 6 | $t(n)\equiv t(n-p+1)+s_p\,t(n-p)\pmod p$ for triangle-free counts; $s_5=2$, $s_7=3$, $s_{11}=10$; $11\mid t(11)$ | [Congruences](Congruences.md) §4 |
| Cor. 7 | Counts with core $C_{2k+1}$ are divisible by every prime $<2k+1$; a correction formula at $p=2k+1$ prime | [Congruences](Congruences.md) §4 |
| Theorem 8, Cor. 9 | $K$-colourable counts; 3-colourable counts satisfy $c_3(n)\equiv c_3(n-2)+c_3(n-3)\pmod3$ (period 13) | [Congruences](Congruences.md) §4 |
| Cor. 10 | $210\mid t(n)-c_{C_5}(n)$ for all $n$, while $t(11)-c_{C_5}(11)\equiv5\pmod{11}$ | [Congruences](Congruences.md) §4 |
| Theorem 11 | Threshold-three properties: $\mathbb F_2$-degree $M$ or $M-1$ by $n\bmod3$, $\mathbb F_3$-degree $M$ or $M-1$ by $n\bmod 2$, real degree $M$ for $n\not\equiv2\pmod6$, nonzero reduced homology of the rejected complex over every field | [Threshold-three degree](ThresholdThreeDegree.md) |

## What is new and what is known

- **The method is classical.** Counting labelled structures modulo $p$ through a $p$-cycle acting on labels goes back at least to Sagan (1985); Mani and Stones used this action for labelled connected graphs modulo prime powers. The Specker–Blatter theorem implies that the counts of labelled graphs in a class definable in monadic second-order logic (such as bipartite, triangle-free or 3-colourable graphs) are *eventually* periodic modulo every integer; it gives no explicit periods or recurrences.
- **New, as far as we could find:** the twin-folding and circulant analysis for $\leftrightarrow$-closed classes (Theorems 1–3, 8) and the explicit consequences (Corollaries A, B, 5–7, 9, 10). We found no statement in the literature of the parity law for labelled bipartite graphs, but given how short the argument is it may well be folklore.
- **Threshold-three properties.** The unrefereed preprint *Evasiveness at Every Order for Graph Properties Increasing under Homomorphisms* (Hexagon 2612.05897) proves, by the transposition argument underlying Theorem 2, the $\mathbb F_2$-degree formula of Theorem 11(1), and states the real degree only as a lower bound ($M-1$ when $n\equiv2\pmod 3$). Item 1 is reproved here from scratch; items 2–4 (the $\mathbb F_3$-degree, real degree $M$ at $n\equiv5\pmod6$, and nonvanishing homology over every field) are new as far as we know.

## Open questions

1. Is $\deg_{\mathbb R}f=\binom n2$ for every threshold-three property at every $n\equiv2\pmod6$? Over $\mathbb F_p$ with $p\ge5$ the top coefficient depends on which circulants lie in the rejected class, so more information about the property is needed.
2. Exact degree formulas for properties whose smallest accepted clique is $K_k$, $k\ge4$: here the fixed graphs include cones over circulants ($T\ne\varnothing$).
3. Congruences modulo prime powers, which require the finer orbit structure of the symmetric group.

## References

- C. Blatter, E. Specker, *Le nombre de structures finies d'une théorie à caractère fini*, in: Sciences Mathématiques, Fonds National de la Recherche Scientifique, Bruxelles, 1981, 41–44.
- E. Fischer, J. A. Makowsky, *The Specker–Blatter theorem revisited*, in: Computing and Combinatorics (COCOON 2003), Lecture Notes in Comput. Sci. 2697, Springer, 2003.
- P. Hell, J. Nešetřil, *Graphs and Homomorphisms*, Oxford University Press, 2004.
- K. Mani, R. J. Stones, *The number of labeled connected graphs modulo prime powers*, SIAM J. Discrete Math. 30 (2016).
- N. Nisan, M. Szegedy, *On the degree of Boolean functions as real polynomials*, Comput. Complexity 4 (1994), 301–313.
- B. E. Sagan, *Congruences via abelian groups*, J. Number Theory 20 (1985), 210–237.
- R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999.
- *Evasiveness at Every Order for Graph Properties Increasing under Homomorphisms*, Hexagon 2612.05897 (unrefereed preprint).
