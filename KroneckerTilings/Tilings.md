# Three-way tables tiled by triples of tableaux

A tile starts at one three-way table. It has one place for each triple of semistandard tableaux of specified shapes. Fill each place by relabeling the entries of the starting table, respecting all three tableaux at once. **It is possible to tile the entire set of tables exactly once. Every tiling has the same number of starting tables of each shape. That number is the Kronecker coefficient.**

Constructing a cover uses relabeling, disjointness and exhaustion. There are no modular conditions, signs, rank tests or multiplicities supplied to the construction. The proof of existence uses representation theory.

The price is global search. A starting table fits in polynomial space in the number of triples, but determining whether it belongs to the chosen cover can involve a very large search. This is a proposed positive interpretation in the finite-object sense of [ProofAtlas 273](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). It does **not** establish a polynomial-time verifier or membership in $\#\mathrm P$. See [Pak on combinatorial interpretation](https://www.math.ucla.edu/~pak/papers/Polemic4.pdf) and [Campbell on the Kronecker problem](https://arxiv.org/abs/2604.23286). For earlier correspondences see [Avella-Alaminos and Vallejo](https://arxiv.org/abs/1003.4482). The feature proved here is that all places of a tile can be filled by prescribed relabelings of **one and the same** starting table.

## 1. The rule

Fix three alphabets of sizes $a,b,c$, each an initial segment of the positive integers. A table is a multiset of $n$ triples of letters, one from each alphabet. Its margins are the three lists of letter counts. A table is eligible as a root when all three margins are weakly decreasing. They give its shape $(\alpha,\beta,\gamma)$.

For every potential root $T$ make the following list of places.

* Choose three semistandard tableaux of shapes $\alpha,\beta,\gamma$ over the corresponding alphabets. Rows are weakly increasing and columns strictly increasing. Take every such triple once.
* At this place use a fresh copy of $T$. For each axis and each letter $i$, replace the occurrences of $i$ on that axis with the multiset in row $i$ of its tableau, in any order. The three choices are independent on the same list of occurrences. Forget the order of the resulting triples. Keep each distinct output only once.

A tile chooses one allowed output at each place, with no repeats. Its place with row $i$ filled entirely with $i$ on all axes necessarily outputs $T$. Use a collection of tiles whose outputs partition all the tables. Thus the roots are distinct.

**Counting rule.** Take any complete tiling and count just its roots of shape $(\lambda,\mu,\nu)$. Use alphabet sizes at least the respective numbers of parts. For a deterministic version order tables by their cell counts in lexicographic cell order, and tableaux by their row readings from top to bottom. Try roots in table order, first including and then omitting each. When including one, try outputs in order at successive places, skipping occupied tables. Take the first complete solution, backtracking as needed. Count each selected root of the requested shape once, regardless of how many other tilings contain it.

One can restrict the universe to tables with decreasing margins by retaining exactly the places whose three contents are decreasing. More locally, retain just the decreasing margins dominating the targets separately. Here $\rho$ dominates $\sigma$ if its first $i$ parts have sum at least the sum of the first $i$ parts of $\sigma$ for every $i$. A tableau of content $\sigma$ has shape dominating $\sigma$, since letters at most $i$ lie in the first $i$ rows. Thus no omitted root can have a retained place. The root counts for retained shapes stay the same.

For $n=0$ the empty table is the sole root. For $n=2$ on three two-letter alphabets the decreasing-margin version has fourteen tables. The root $111,111$ has eight places, one for each choice of content $(2)$ or $(1,1)$ on each axis. For exactly two margins $(1,1)$ there are two tables, so one remains as a root for each of the three choices of the pair. Each of these roots has one further place, with all three margins $(1,1)$. Together the four tiles use all four tables of that last content. No root has all three margins $(1,1)$.

## 2. Why the number is forced

Let $K_{\alpha r}$ count semistandard tableaux of shape $\alpha$ and content $r$. Let $h_{\alpha\beta\gamma}$ count roots in a complete tiling. At any retained decreasing margin triple $(r,s,t)$ the number of tables must equal

$$
 \sum_{\alpha,\beta,\gamma} h_{\alpha\beta\gamma}
 K_{\alpha r} K_{\beta s} K_{\gamma t}. \tag{1}
$$

Take complex vector spaces $U,V,W$ with the alphabets as bases. Tables index the monomial basis of $\operatorname{Sym}^n(U\otimes V\otimes W)$. Margins give its weights under diagonal changes of basis. The decomposition under the product of general linear groups is

$$
 \bigoplus_{\alpha,\beta,\gamma}
 M_{\alpha\beta\gamma}\otimes
 S_\alpha U\otimes S_\beta V\otimes S_\gamma W,
 \qquad \dim M_{\alpha\beta\gamma}=g_{\alpha,\beta,\gamma}. \tag{2}
$$

Indeed take simultaneous symmetric group invariants on $U^{\otimes n}\otimes V^{\otimes n}\otimes W^{\otimes n}$ and use Schur–Weyl duality on each factor. The simultaneous invariants of the three Specht modules give precisely that multiplicity by self-duality. The Schur character formula gives the same count (1) with $g$ in place of $h$. The term at shape $(r,s,t)$ has coefficient one since $K_{rr}=1$. Comparing in decreasing dominance order proves $h=g$.

This argument alone would only count places. Existence requires respecting the allowed outputs at every place.

## 3. Existence by relabeling

For a tableau $P$ let $d_{ji}(P)$ be the number of letters $j$ in row $i$. Use a matrix $Z$ of independent variables and take the coefficient of

$$
 m_P(Z)=\prod_{j,i} Z_{ji}^{d_{ji}(P)}
$$

in the polynomial action of $Z$. Denote the resulting operator by $D_P$. On tables, acting on one axis, it sums precisely the relabelings specified in Section 1 with their positive multiplicities. This follows by expanding the substitution of $\sum_j Z_{ji}e_j$ for $e_i$ on every occurrence.

**Basis lemma.** For a highest vector $v$ in $S_\alpha U$, the vectors $D_Pv$ as $P$ runs over semistandard tableaux of shape $\alpha$ and content $r$ form a basis of weight $r$.

To verify this, use the tensor product of exterior powers, one for each column of height $h$, with $v$ the tensor of $e_1\wedge\cdots\wedge e_h$. This is a highest vector of weight $\alpha$ and generates a copy of $S_\alpha U$ by complete reducibility and highest-weight theory. The coordinate of $Zv$ at the tensor of columns of a tableau $P$ is the product of the corresponding minors with first $h$ columns and rows the letters of that column of $P$ in increasing order. Order variables by column first and then row, with earlier variables more significant. In lexicographic monomial order each such minor has leading term its diagonal product with coefficient one. The product has leading monomial $m_P$. These monomials are distinct, because row multiplicities recover the weakly increasing rows. The coefficient matrix on these coordinates is triangular with diagonal one. Independence follows, and the Schur character gives the dimension.

For each triple of shapes choose monomials of that weight whose projections onto the corresponding summand of (2) form a basis of its highest weight space. This is possible because projection along the other summands commutes with the diagonal action and is onto at this weight. Use these monomials as roots.

For each place $(P,Q,R)$ of each chosen root $T$, take the vector
$$
 D_P^{(1)} D_Q^{(2)} D_R^{(3)} T
$$
using the commuting coefficient operations on the three axes. Its table coordinates are nonnegative, with support exactly the allowed outputs. The vectors at any fixed output weight form a basis. Indeed each root projects only to triples dominating its shape, by the tableau weight condition. The operators preserve each summand. In the summand indexed by its own shape triple the projected root is a multiplicity vector times the tensor of three highest vectors. Thus the diagonal blocks are bases by the lemma on each axis and the choice of projections. Ordering the triples by a linear extension of dominance makes the full matrix block triangular with invertible diagonal blocks.

For any subset of places of this weight, their independent vectors require at least as many table coordinates in the union of their supports. Hall's marriage theorem matches all places to distinct allowed outputs. The dimensions give coverage of every table. Matches for different output weights never conflict. This proves existence, including for arbitrary ordered contents before restriction.

For background on the representation theory used here see Fulton and Harris, *Representation Theory*, and Fulton, *Young Tableaux*, on Schur modules and characters.

## 4. Compatible tilings and binary tables

**Addition.** For fixed alphabets the tilings through any chosen degree can be required to have the following two properties.

1. The multiset union of two roots is a root whenever their degrees add to at most the chosen bound.
2. A root containing $(1,1,1)$ remains a root on removing one such occurrence.

Use the lexicographic cell-count order in Section 1. Select as roots the first nonzero monomials of highest weight polynomials of each weight, allowing all nonzero such polynomials. Row reduction shows that there are exactly as many distinct first positions as the dimension of that space, and that evaluation of coefficients at those positions is an isomorphism onto the coordinate space on these positions.

Use the inner product on the symmetric power induced from the tensor power. Monomials are orthogonal with positive squared norms. The summands in (2) for distinct shapes are orthogonal by unitary invariance and inequivalence. At the given weight, projecting the selected monomials onto the highest space therefore gives a basis by the coefficient isomorphism. So these roots work in Section 3.

A highest polynomial is invariant under upper unitriangular changes in each alphabet. Products retain this property. The first monomial of a product is the product of the first monomials because lexicographic order respects addition. Also, if the first monomial contains the variable indexed by $(1,1,1)$, every monomial does. This variable itself is invariant, so division by it preserves invariance by cancellation. The resulting weight is automatically dominant as the weight of a highest vector. This proves both properties.

In particular, for fixed tails and three first parts each growing by one, the increase in multiplicity counts exactly the new roots avoiding $(1,1,1)$, using compatible tilings. The two conditions are purely on multisets and can be imposed in the finite search. They need not hold for an unconstrained choice.

**Binary version.** Require all triples within a table to be distinct. Reject outputs with a repeated triple and otherwise use precisely the same rules. Then the root count at shape $(\lambda,\mu,\nu)$ is $g_{\lambda,\mu,\nu^{\mathsf t}}$, where the last partition is transposed. Use the exterior power in place of the symmetric power. Simultaneous invariants become the sign component and twisting the last Specht module by sign transposes its partition. The basis lemma and block proof are unchanged. Reordering exterior factors can produce cancellation, but every nonzero coefficient still gives an allowed output. Thus Hall's theorem works with the stated, possibly larger, lists. No signs are needed to construct the tiling. The addition conditions above concern the multiset version only.

## 5. Finite checks and cost

The following counts use decreasing margins only. On three letters per axis, for each shape we formed the common kernel of the adjacent raising operations on monomials by rational elimination. Such an operation replaces one occurrence of letter $i+1$ by $i$ on the chosen axis and sums over occurrences. For the binary version a repeated cell gives zero and restoring lexicographic cell order supplies the permutation sign. The first positions of the kernel formed the proposed roots. At each content we matched their places to outputs by augmenting paths using ordinary relabelings, including in the binary case. All matches saturated both sides. The root counts also agreed with symmetric group character inner products.

| Size | Margin triples tested in each version | Multiset outputs matched | Binary outputs matched |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 |
| 2 | 8 | 14 | 13 |
| 3 | 27 | 171 | 163 |
| 4 | 64 | 599 | 427 |
| 5 | 125 | 3129 | 1789 |

A separate test on two letters per axis used just the combinatorial construction. In descending lexicographic order of the triples of margins, fill the places of already chosen roots at the current content. Each table still unused there must become a root, since the only other eligible shape is the current shape and its place there is forced. Retain all possibilities. For each list of places use a chain of variables recording subsets occupied so far. A transition adds one available output of the next place. Finite constraint elimination recovers the attainable terminal sets. Merge identical choices of roots. This gave respectively 1, 8 and 40 distinct root selections at sizes 1, 2 and 3. Every selection gave the same counts by shape. Without merging, there are 24 tilings at size two. These checks test examples only.

The finite search in Section 1 can be very costly. Even a single tile can have exponentially many places. For example, in the full version on $n$ letters on each axis the all-ones root has $\binom{2n-1}{n}^3$ places. Its tile is forced to exist since the table with all entries at the first letter on each axis has no other possible source. This explains why the small description of the counted root alone does not give the stronger complexity conclusion.
