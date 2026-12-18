# Tensor isomorphism after removing matrix factors

*Research note with an informal proof*

Fix $k=\mathbb F_q$. Consider concise trilinear forms on three labeled spaces $X,Y,Z$ with independent invertible changes of variables. Concise means that contraction in any mode has zero kernel. We give an explicit reduction to a colored graph and recover the full symmetry group including the factors lost in the reduction.

**Bound.** With the parameters below, ordinary and determinant-one comparison, witnesses, automorphism generators and counts for every joint determinant triple take deterministic time
$$
 2^{O((W+\log(\Delta+2))^2)}\operatorname{poly}(N)
$$
for explicit input size $N$, assuming Theorem 1 of Xuda Ye, Deming Chu and Guang Lin, *Graph Isomorphism at Bounded Maximum Degree is FPT*, preprint dated 17 December 2026. This uses their full graph theorem including group recovery, beyond the partial formalization. The reduction and group formulas below are independent of that bound.

The parameters measure dimensions and incidences **after** removing the natural matrix actions of the three adjoint algebras. They allow unbounded matrix sizes, extension fields and nonzero radicals, with the field degrees accounted for inside $W$. The algorithm uses no tensor decision oracle. It takes polynomial time if $W+\log(\Delta+2)=O(\sqrt{\log N})$.

## 1. Pair actions and sections

Orient pairs as $XY,XZ,YZ$. For instance $A=A_{XY}$ consists of pairs satisfying
$$
 T(ux,y,z)=T(x,vy,z).
$$
Use ordinary multiplication on the first endpoint and opposite multiplication on the second. Compute all three algebras by linear equations. Both projections are faithful by concision. The actions of different pair algebras commute on their shared endpoint, since moving each to the other end permits either order. A unit gives the actual tensor automorphism $(u,v^{-1},1)$. Conjugation by this automorphism induces inner conjugation on $A$ and acts trivially on the other two algebras.

For each $A$ compute its radical $R$ and quotient
$$
 E=A/R=\prod_a M_{r_a}(K_a)
$$
using [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) on a regular representation. Choose a unital section, with image $S$. We give details to handle nilpotents and computation.

There is an element $\sum_j x_j\otimes y_j$ of $E\otimes_k E$ with $\sum_j x_j y_j=1$ and $\sum_j a x_j\otimes y_j=\sum_j x_j\otimes y_j a$ for all $a$. In each matrix factor use
$$
 \sum_{i,l} u_l E_{i1}\otimes v_l E_{1i},
$$
where $\sum_l u_l\otimes v_l$ projects onto the multiplication component of $K_a\otimes_k K_a$. Such a component exists by separability of finite fields. Sum over factors. The defining equations also find a solution by linear algebra.

Given a section modulo $R^i$, lift it linearly and unitally modulo $R^{i+1}$ as $s$. The defect $c(a,b)=s(a)s(b)-s(ab)$ lies in the square-zero bimodule $I=R^i/R^{i+1}$. Expanding associativity gives
$$
 a c(b,d)-c(ab,d)+c(a,bd)-c(a,b)d=0 .
$$
Substituting $y_j,a,b$ and multiplying by $x_j$ on the left gives $c(a,b)=a h(b)-h(ab)+h(a)b$ for $h(a)=\sum_j x_j c(y_j,a)$. Thus $s-h$ works. Two sections agreeing modulo $R^i$ differ at the next level by a derivation $d$, which satisfies $d(a)=a z-z a$ for $z=\sum_j x_j d(y_j)$. Conjugation by $1-z$ realizes this difference there. Induction proves both efficient construction and conjugacy by $1+R$ for sections of the same quotient.

## 2. Residual spaces and records

Use the matrix units in each chosen section. Label the factors of the three pairs respectively by $a,b,c$. On $X$ decompose by the central projections of the two incident sections, then take the simultaneous first diagonal row of each pair of factors. Write $U_{ab}$ for this corner. Likewise obtain $V_{ac}$ on $Y$ and $W_{bc}$ on $Z$. Matrix units give decompositions over $k$
$$
 X=\bigoplus_{a,b} k^{r_a}\otimes k^{r_b}\otimes U_{ab},\qquad
 Y=\bigoplus_{a,c} (k^{r_a})^*\otimes k^{r_c}\otimes V_{ac},\qquad
 Z=\bigoplus_{b,c} (k^{r_b})^*\otimes (k^{r_c})^*\otimes W_{bc}.
$$
The dual factors express the opposite endpoint convention. For example transfer out of row one by $E_{i1}$ at a first endpoint and by $E_{1i}$ at a second endpoint. The two center fields act on the corner and commute. Split each corner further by the primitive idempotents of their tensor product over $k$, discarding zero spaces. Call the resulting spaces pieces. Compute them by finite algebra decomposition. On a piece both incident fields act faithfully. In particular every field degree is at most the maximum piece dimension, since every factor occurs.

Let $W$ be the largest $k$-dimension of any piece across all modes and $\Delta$ the largest number of pieces incident to one factor across its two endpoints. These parameters are intrinsic. Changing the sections is simultaneous conjugacy by independent pair units. In the quotient, after matching centers, any change of matrix units is inner by transporting a basis of the first row through the matrix units. Thus choices only relabel and identify the pieces. For zero spaces handle the trivial concise case separately.

The retained trilinear records are the restrictions to triples of pieces. They determine the form. Indeed diagonal units force matching pair factors and matching row indices at the two ends of each edge. Off-diagonal units move matching indices to the first row with equal value by the adjoint identities. Equivalently each residual tensor is multiplied by the three standard evaluations of row vectors against dual vectors. Discard identically zero restrictions. Through each piece there are at most $\Delta^2$ possible nonzero triples since both other pieces must share the respective incident factors.

## 3. The comparison graph

Use distinct colors for roles, modes and pair types. Include the following data.

* A factor vertex with its matrix size, attached to all its field elements. Record field addition and multiplication and mark the elements of $k$ individually.
* A piece vertex joined to both its factor vertices and to all vectors of that piece. Record vector addition and the two field actions, distinguishing endpoints.
* For each nonzero restriction include the value on every ordered triple of its vectors, including zero values.

Encode table rows as vertices colored by table type and output value when that value is in the fixed alphabet. Link to ordered arguments and any element-valued output through separate position-colored intermediate vertices. Each row is unique for its ordered incidences and color. The graph therefore has no extra permutations fixing the represented data. A missing entire restriction means zero.

All table sizes together are $q^{O(W)}\operatorname{poly}(N)$. Each vector belongs to at most $O((1+\Delta^2)q^{2W})$ rows, and a field element belongs to at most $O((1+\Delta)q^{2W})$ rows. The same larger bound covers every degree. To forget colors attach three pendant paths of lengths $1,2,3+i$ to each vertex of color $i\ge0$ using a common palette. Original vertices are exactly those of degree at least three. Each added path is forced, and the degree increase is three. The stated time follows by the cited graph theorem. In comparing different inputs one may reject unequal parameter values immediately.

A graph match specifies field isomorphisms and additive maps intertwining field actions, hence $k$-linear piece maps. It respects the splitting idempotents because these act as sums of products of the two field actions. Extend on row indices by the identity in the chosen coordinates. The restriction equations and row evaluations give tensor transport. The resulting transport matches the chosen sections and takes every standard matrix unit to its counterpart, allowing factor permutations and field isomorphisms. Call such maps normalized. Conversely every normalized transport acts on the data this way. Hence graph matches correspond bijectively to normalized transports.

Every tensor transport can be normalized. It induces maps on the three quotients. First align the transported sections by radical units as in §1, then align transported matrix units by inner actions in the target sections, leaving the induced center maps intact. Each correction is an actual pair automorphism, independent of the other two pairs. This proves the converse for decision.

## 4. Recovering everything removed

For a single form let $H$ be the graph automorphism group lifted by the row construction. It is the subgroup of normalized tensor automorphisms. The full group is generated by $H$ and the pair unit groups by normalization. Its order is
$$
 |H|\prod_{A}
 \left(
 q^{\dim R-\dim C_R(S)}
 \prod_{a\text{ in }A}\frac{|\mathrm{GL}_{r_a}(K_a)|}{|K_a|-1}
 \right),
 \qquad C_R(S)=\{x\in R: xs=sx\text{ for every }s\in S\}.
$$
Indeed count the orbit of the system of sections and matrix units, considered up to relabeling of factors and field identifications. For each pair the orbit of sections has the asserted radical factor by the stabilizer $1+C_R(S)$. Once a section is fixed, all matrix unit systems in each specified simple component form one orbit with scalar stabilizer. Pair units act independently on these data and realize all choices. No division by the orders of intersections of pair groups is required. Compute $|H|$ by permutation group order or by repeated graph comparisons with successively individualized points and multiplication of orbit lengths.

Generate section units by elementary matrices and diagonal field units, enumerating at most $q^W$ field elements per factor. Generate $1+R$ by $1+x$ for lifts of prime-field bases of successive $R^i/R^{i+1}$, since those group quotients are additive. Together with lifted graph generators these give explicit matrices for the full group. Compute their determinant triples and close under multiplication in $(k^\times)^3$, tracking words. Translate by the determinants of one lifted match. Each resulting triple has a witness and count equal to the displayed order divided by the determinant image size. All other counts vanish.

## 5. Range

For matrix multiplication in trace form $T(X,Y,Z)=\operatorname{tr}(XYZ)$ on square matrices of size $r$, each pair algebra is the full intervening matrix ring. For example $u(X)Y=Xv(Y)$ for all $X,Y$ forces $u(X)=XD$ and $v(Y)=DY$ by setting each argument in turn to the identity. Thus $W=1$ and $\Delta=2$ for every $r$. At the opposite extreme, scalar pair algebras leave the original modes as whole pieces. The bound gives no general polynomial algorithm there.

## 6. Replacing maximum incidence by a growth condition

The two reductions compose more tightly. On just the factor and piece vertices retain the incidence relation, role colors, dimensions and the ternary relation saying that a restriction is nonzero. Suppose the small extension rule of *Transport of dense records by successive small extensions* reaches this structure at threshold $t$ from one root. Use only rules equivariant for normalized matches. After reaching these vertices add the full field or vector space attached to each, in fibers of size at most $q^W$. Finally compare all table records directly as colored strings on tuples. Represent missing records by absence, so the domain is closed under every current permutation. There is no need to reach any table-row vertices.

The proof of that note using Ye, Chu and Lin, Corollary 24.12, now gives
$$
 2^{O((W+\log(t+2))^2)}\operatorname{poly}(N)
$$
for source group recovery and comparison, with the same lifting and count formulas. All tuple arities are bounded. Thus incidence can be unbounded if the simpler relational structure grows by small extensions. Either bound can be used, and the growth test takes polynomial time on the factor and piece structure for fixed rules.
