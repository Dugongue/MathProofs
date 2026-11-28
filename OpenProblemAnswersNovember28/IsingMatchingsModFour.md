# Ising and matching counts modulo four

Let G and H be finite simple cubic graphs on n vertices. Write m for the
common number of edges, m_k(G) for the number of k-matchings, and e_j(G)
for the number of edge subsets of cardinality j with all degrees even.

For a spin configuration s in {−1,1}^V, expanding the product
over edges uv of (1+x s_u s_v) and summing over s leaves just the
even subgraphs, with a factor 2^n. The same sum before expanding is
the sum, over all possible cut sizes c, of cutCount(G,c) times
(1+x)^(m−c)(1−x)^c. Thus equal zero-field Ising polynomials give
e_j(G)=e_j(H) for all j.

Set
  W_G(t) = ∑_{F⊆E} t^|F| (1−t)^(m−|F|) ∏_v (1−d_F(v)).
Modulo four, a term vanishes if a vertex has degree one, since its factor
vanishes over the integers. If no vertex has degree one but some vertex
has degree three, handshaking gives at least two degree-three vertices,
and each contributes −2. The remaining subsets have only degrees zero
and two. Handshaking shows that the number of their degree-two vertices
equals |F|. Consequently
  W_G(t) ≡ ∑_j e_j(G)(−t)^j(1−t)^(m−j)  (mod 4).
The right side is determined by the Ising polynomial.

Here is an elementary form of the Nagle matching expansion. Expand each
factor 1−d_F(v) by either selecting no edge at v or selecting one
incident edge of F with sign −1. Fix the choices made at all vertices.
If S is the set of edges chosen by at least one endpoint, summing the
edge weights over F containing S gives t^|S|. For an edge chosen by
both endpoints, split its factor as t = t²+t(1−t). Mark the edges
where the second summand was chosen. The marked edges automatically
form a matching M. With M fixed, its endpoints are forced to select
their shared edge and each remaining vertex independently contributes
1−3t, since each unmarked selected incidence now has weight −t.
Each marked edge contributes t(1−t), so
  W_G(t) = ∑_k m_k(G) t^k (1−t)^k (1−3t)^(n−2k).
Regrouping is an exact polynomial identity over Z. This is the
Nagle expansion in denominator-free variables. Watanabe and Fukumizu
give an equivalent polynomial formula in their Theorem 8 and (29).

For each k, t^k(1−t)^k(1−3t)^(n−2k) has no terms below degree k
and coefficient one in degree k. Equality of W_G and W_H modulo four
therefore gives equality of all m_k modulo four by induction on k.
This includes disconnected graphs.

Sources
- https://mathoverflow.net/questions/480878
- https://doi.org/10.1103/PhysRev.152.190 (Nagle's matching expansion)
- https://arxiv.org/abs/0908.3850 (Watanabe and Fukumizu, Theorem 8 and (29))

## Extension to all regular degrees

The proof applies to finite simple d-regular graphs of any common degree d.
For the modulo-four simplification, an odd degree contributes an even
factor and the number of odd degrees is even. Hence every edge subset
with an odd degree contributes zero. If all degrees are even, write
d_F(v)=2j_v. Then (1−2j_v)≡(−1)^j_v modulo four and ∑_v j_v=|F|.
In the matching expansion replace 1−3t by 1−dt. The same triangular
coefficient comparison proves the result. The Left to Solve statement
uses the original cubic scope.

## The modulus four is optimal

Take the simple graph P on vertices 0 through 7 with edges
02, 03, 04, 12, 15, 17, 27, 37, 45, 46, 56. Its terminals 3 and 6
have degree two, and all other vertices have degree three. On two
disjoint copies of P, the aligned join adds edges (3,11) and (6,14).
The crossed join adds (3,14) and (6,11). Both joins are simple and cubic.

Their cut counts agree. A spin configuration of the aligned graph
maps to one of the crossed graph by flipping every spin in the second
copy exactly when the spins of terminals 3 and 6 of the first copy are
different. A flip preserves the counts inside each copy, and the
number of crossing join edges remains the same. This is an involution.

Using neither or both join edges makes identical contributions to the
matching polynomials. The difference coming from matchings using a
single join edge is
  z (M(P−3;z)−M(P−6;z))².
Direct finite counting gives
  M(P−3;z)=1+9z+21z²+9z³,
  M(P−6;z)=1+9z+21z²+11z³.
For reproducibility, the coefficients of the two vertex-deleted graphs
can be computed by M(Q)=M(Q−v)+z∑_{u adjacent to v} M(Q−u−v),
beginning with the value one on the empty graph.

Thus the aligned and crossed graphs have matching polynomial difference
4z⁷, so no positive modulus that fails to divide four can have the
universal determination property. The example is on sixteen vertices.
