# A cocycle on the group of diagram maps

Allow the diagram to preserve phases or to translate them uniformly. Every diagram map $\sigma$ gives local bijections $f_S:S\to\sigma S$ as in [the base argument](../OrbitalGluing/README.md). Two choices on $S$ differ on the right by $K^S$. In fact on every subunion $U\subseteq S$ the restriction conjugates $K^U$ onto $K^{\sigma U}$. An element of $K^U$ preserves each tuple orbit on $U$, so its conjugate preserves all corresponding tuple orbits. A base plus one point forces membership in the target projection. Apply the same argument in reverse.

Consequently local bijections act by conjugation on the coefficient system in [the theorem](README.md). Restrictions from different containing bags give identical maps on the elementary abelian layers, since the local choices differ there by inner conjugation and the layers are central. The maps commute with restrictions and composition. Thus we have a genuine linear action on first cohomology, including the usual sign for reordering bags.

## One layer

Process one Sylow prime at a time from the first layer down. Suppose the local choices already agree on overlaps in all finished Sylow components, and that their ratios in the current component lie in $P_j$. These conditions are initially empty. Normalize the ratios on the source as

$$
\delta_{ST}=f_S^{-1} f_T\quad\text{on }S\cap T.
$$

Project to the Sylow component and reduce modulo $P_{j+1}$. The resulting labels $z_{ST}$ form an additive cocycle by cancellation on triple intersections. Replacing $f_S$ by $f_S a_S$ for $a_S\in P_j(S)$ adds the coboundary $a_T-a_S$ on overlaps, with restrictions and quotient understood. Thus a zero class permits passage to the next layer without disturbing finished components.

Let $\sigma$ have order $p^a$. We may require that the local maps on the disjoint union of bag copies also have $p$-power order. Indeed their composition around $p^a$ steps induces the identity diagram and hence acts in each projected $K^S$. This permutation has order $m$ coprime to $p$. Raise the family to a positive exponent divisible by $m$ and congruent to one modulo $p^a$. It still induces $\sigma$ and its $p^a$th power is identity. The previously imposed agreement conditions persist under composition, since the series and Sylow projections are preserved by the local conjugations. This normalization can be repeated after each layer correction.

For the normalized family, the labels of its $k$th power on the current layer have cohomology class

$$
(1+\sigma^*+\cdots+(\sigma^*)^{k-1})[z],
$$

where pullback uses inverse conjugation. Indeed for a composite $h f$ the source ratio is the product of the ratio of $h$ transported back by $f_S$ and the ratio of $f$. Reducing to the central layer adds them. At $k=p^a$ the displayed class is zero.

The pullback has $p$-power order. Under the dimension hypothesis it is identity, since $p$ divides none of the factors $\ell^i-1$ for $1\le i\le h_{\ell,j}$ in the general linear group order. Thus $p^a[z]=0$ forces $[z]=0$ in characteristic $\ell$. Make the indicated correction and continue.

## Completion

All final ratios are identity in every Sylow component. The resulting local maps glue to a bijection preserving the graph because every pair occurs together in a bag. Its action on tuple labels is the given diagram map. The proof actually needs only that this map act trivially on the indicated cohomology spaces.

If some diagram map adds one to phases, its order is divisible by $p$. Taking an exponent divisible by the prime-to-$p$ part of its order and congruent to one modulo $p$ yields a $p$-power order map still adding one. This proves the existence statement. Conversely every genuine shift normalizes the exact phase-preserving group, so induces a diagram shift.
