# Chromatic polynomials of binary rank-two completion schemes

A graph on `n` vertices and `m` edges gives one `(2+2n+m) × (2+2n)` partial matrix with binary prescribed entries and an identity anchor. Over every field, its rank-two completions form a smooth scheme of dimension `5n`. If `P_G(t)` is the chromatic polynomial and `L` is the affine-line class, the scheme has class

\[
L^{2n}(L-1)^{2n}P_G(L+1).
\]

Over a finite field `F_q` it therefore has exactly `q^{2n}(q-1)^{2n}P_G(q+1)` completions. Over a finite local ring `R` with residue field `F_q`, imposing vanishing three-by-three minors gives precisely `|m_R|^{5n}` times this count. The same matrix works for all coefficient rings. This refines the graph-coloring construction in the MathProofs rank-two completion theorem from existence to the full solution scheme. [Rank-two completion](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/RankTwoCompletion.md)

## Construction and proof over rings

Let `G = (V,E)` be a finite simple graph and orient each edge arbitrarily. Use two anchor rows and columns and pin their intersection to `I₂`. The other rows are `r_v,b_v` for each `v` and `e_uv` for each oriented edge. The other columns are `c_v,a_v` for each `v`. Prescribe the following entries and leave every other entry free.

| Row | Column | Value |
| --- | --- | --- |
| `r_v` | `c_v` | 0 |
| `r_v` | `a_v` | 1 |
| `b_v` | `c_v` | 1 |
| `e_uv` | `c_u` | 0 |
| `e_uv` | `c_v` | 1 |

Requiring the three-by-three minors to vanish is equivalent over any commutative ring to the unique factorization `M = UV` in which anchor rows of `U` and anchor columns of `V` are standard bases. Indeed, the minor using the two anchor rows and columns and one extra row and column says the extra entry equals the dot product of its two anchor coordinates on either side. Conversely, all three-by-three minors of a product through a free module of rank two vanish by multilinearity. The anchor forces rank exactly two over every field.

For a commutative ring `R`, view each row variable as a vector in `R²` and each column variable as a functional. The two unit equations say that `r_v` is unimodular and `c_v` is surjective. The zero equation then says that `R r_v = ker c_v` is a rank-one direct summand. To see equality, it suffices to work locally, where a unimodular vector in the kernel can be completed to a basis and the other basis vector must map to a unit. Write the resulting line as `L_v`. For an edge `(u,v)`, the map `(c_u,c_v)` to `R²` is surjective. A preimage of `(0,1)` is `e_uv`. A preimage of `(1,0)` comes from any preimage of `1` under `c_u` by subtracting its `c_v` value times `e_uv`. The map is an isomorphism because it is a split surjection between free modules of rank two. Thus the two kernel lines are complementary.

Let `X_G` be the open subscheme of `(P¹_Z)^V` obtained by removing the diagonal for each edge. Its points specify the lines just described, with complementary endpoint lines along each edge. Conversely over `X_G`, take a generator `r_v` of each `L_v` and a generator `c_v` of each annihilator line. The private choices of `a_v` and `b_v` solve `a_v(r_v)=1` and `c_v(b_v)=1`. Each is a torsor under a line bundle. For each edge, `e_uv` is uniquely recovered as `(c_u,c_v)⁻¹(0,1)`. These constructions are inverse over every base ring and natural under scalar extension.

On the usual projective charts choose a basis of the trivial rank-two bundle starting with a generator of `L_v`. Write `r_v` and `c_v` in these coordinates as unit scalar multiples of the standard generators. The private equations then fix one coordinate and leave the other arbitrary. This trivializes the map from the completion scheme to `X_G` with fiber `A^{2n} × G_m^{2n}`. The scheme is smooth over `Z` of relative dimension `n+4n=5n` since the base is open in a product of projective lines. The construction is affine because it is defined by an explicit list of pinned entries and minors.

## Classes and point counts

For each subset `F ⊆ E`, the intersection of the corresponding edge diagonals is isomorphic to `(P¹)^{c(F)}`, where `c(F)` is the number of connected components of `(V,F)`, including isolated vertices. Inclusion-exclusion gives `[X_G] = sum_F (-1)^{|F|}(L+1)^{c(F)} = P_G(L+1)`. The computation also works before base change, in the Grothendieck ring over `Z`. The fiber class multiplies this expression by `L^{2n}(L-1)^{2n}`. The graph-configuration class itself is known and the completion bundle is the additional identification. [Kallel, *Combinatorial invariants of stratifiable spaces*, graph configuration section](https://math.univ-lille1.fr/~kallel/Papers/Combinatorial_Euler_RMS.pdf)

For a finite local `R`, choose for every projective line in the residue graph configuration a standard chart containing it. Its lifts are the `|m_R|` lifts of the chart coordinate. All lifted vertex lines at adjacent vertices remain complementary because their two-by-two determinant is a unit modulo the maximal ideal. Each resulting configuration lifts to `|R|^{2n}|R^×|^{2n}` completions by the chart trivialization. Substituting `|R|=q|m_R|` and `|R^×|=(q-1)|m_R|` gives the stated formula. In particular, over `Z/p^a Z`, every solution modulo `p` has precisely `p^{5n(a-1)}` lifts. The values over extensions of any fixed finite field determine `P_G` by interpolation after division by the stated nonzero factors.

Counting these completions is #P-complete for every fixed finite field under polynomial-time counting reductions. Membership follows by guessing the entries once each and checking the minors and pins. Counting proper three-colorings reduces to counting proper `(q+1)`-colorings by adjoining a `(q-2)`-clique joined to every original vertex. The clique contributes the known nonzero falling factorial `(q+1)_{q-2}`. The completion count contributes the other explicit nonzero factor. [Linial, *Hard Enumeration Problems in Geometry and Combinatorics*](https://doi.org/10.1137/0607036)

## Exact counting with subcubic incidence patterns

The same counting approach applies to the companion [sparse construction](SparseRankTwo.md). Let `ell` be its number of private leaves and `u` its number of prescribed-one edges outside the anchor. Every remaining row or column is active, and these one edges form a matching. Contract the zero components, excluding the anchor. The resulting graph `Q` is `G` with `ell` pendant leaves.

The completion scheme of this anchored sparse pattern maps to `X_Q`. Use the determinant pairing for its rows and columns. Each active vector is unimodular because it meets a unit edge. The zero equations say exactly that each zero component shares a rank-one direct summand, with an individual generator at each vertex. A unit edge forces its two lines to be complementary. Conversely choose projective lines in `X_Q`. For each unit edge choose a generator of its row line. The determinant pairing with that generator gives an isomorphism from the column line to the base ring, so its column generator is uniquely forced by the value one. This construction accounts for every generator since the unit edges form a matching covering all vertices. The anchor factorization recovers all matrix entries uniquely. Thus the map to `X_Q` is locally a product with `G_m^u`.

The map `X_Q → X_G` forgets the private leaves. Its fiber for each leaf is a projective line with the line at the parent removed. The standard projective charts on the parent coordinate make each such complement an affine line. These choices are independent across leaves, so the map is locally a product with `A^ell`. Together these two bundle descriptions give the class

\[
L^{\ell}(L-1)^u P_G(L+1).
\]

The sparse completion scheme is smooth of relative dimension `n+ell+u`. Its `R`-point count over a finite local ring with residue field `F_q` is

\[
|\mathfrak m_R|^n |R|^{\ell}|R^\times|^u P_G(q+1).
\]

Consequently the #P-completeness above holds even with maximum incidence degree three, with the ones forming a matching and the zeros forming disjoint paths. The pattern family can also be built with planar incidence for planar `G`. This result combines the sparse encoding of the companion proof with the completion-scheme argument here.

## A fixed matrix from the Left to Solve fractional-power proof

Use the triangular prism with triangles on `0,1,2` and `3,4,5` and matching edges `03,14,25`. Let `H` be the third power of its length-five subdivision. There are `6+4·9=42` vertices. A prism vertex gives three vertices at each of distances one, two, and three, hence degree nine in `H`. The internal vertex at position one or four of a subdivided edge sees its near endpoint and two vertices along each of the other two edges there. Three more vertices lie toward the far end, giving degree eight. An internal vertex at position two or three sees four neighbors toward the near end and three toward the far end, giving degree seven. Thus the edge count is `(6·9+18·8+18·7)/2 = 162`, and the constructed partial matrix has 248 rows and 86 columns.

The accepted Left to Solve Lean proof gives `ω(H) ≤ 5` and rules out five-colorings. These are the prism counterexample facts from Hartke, Liu and Petříčková, Proposition 5.2. An explicit coloring with six colors is below. In each row the internal vertices are listed along the edge from its first endpoint. Checking pairs of vertices at distance at most three in the subdivision proves that all such distinct pairs have different colors. [Accepted Lean source, pinned revision](https://github.com/lefttosolve2/open-math-agents/blob/1af94c6baf6d85bf711a7f6b91964005f6ac8cf0/proofs/opg-vertex-coloring-of-graph-fractional-powers.lean) · [Original fractional-power counterexample](https://arxiv.org/abs/1212.3898)

The prism vertex colors, in order, are `0,1,0,2,3,3`.

| Edge | Colors |
| --- | --- |
| `01` | `1,4,2,0` |
| `02` | `2,4,1,3` |
| `12` | `3,2,5,4` |
| `34` | `3,1,0,2` |
| `35` | `4,1,0,2` |
| `45` | `4,0,5,1` |
| `03` | `3,4,1,0` |
| `14` | `4,2,0,1` |
| `25` | `2,1,5,4` |

The resulting fixed binary partial matrix has rank-two completions over a field exactly when the field has at least five elements. Over a finite local ring the same criterion holds for its residue field. The clique bound shows why a test based solely on the existence of a six-clique would miss this example.

## The graph product over different finite fields

For a graph `G`, denote this particular partial matrix by `M_G`. Use the categorical graph product `G × H`, whose vertices are pairs and whose edges require an edge in both factors. Over `F₂`, `M_{G×H}` admits a rank-two completion if and only if `M_G` or `M_H` does. The reverse implication uses the two graph projections. The forward implication is El-Zahar and Sauer's multiplicativity of `K₃`, because `P¹(F₂)` has three points. [Accepted Left to Solve proof](https://github.com/lefttosolve2/open-math-agents/blob/1af94c6baf6d85bf711a7f6b91964005f6ac8cf0/proofs/HedetniemiConjecture.hedetniemi_conjecture.variants.el_zahar_sauer.lean)

The companion sparse proof gives a failure of this product property for infinitely many finite fields using the parametric Shitov formalization. Its stronger incidence restriction also applies to those examples. [Sparse rank-two completion](SparseRankTwo.md)

## Verification scope

The scheme and counting arguments are written proofs. The transferable Lean certificate checks the edge determinant and anchor algebra, together with the six-coloring of the labeled subdivision. The pinned upstream proof supplies the credited five-color exclusion. Priority for the scheme identification remains provisional.
