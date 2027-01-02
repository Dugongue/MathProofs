# Tensor and graph isomorphisms in triple cup products

A trilinear form on three ordered free modules can be recovered from a single cubic with no marked subspaces. The construction has linear growth in the sum of the three ranks. Every isomorphism of the cubics induces a tensor isomorphism and every tensor isomorphism has a canonical lift. This holds on arbitrary commutative test rings, including rings with nilpotents.

For integral tensors the same comparison is realized by closed smooth six-manifolds. Homotopy equivalence, orientation-preserving diffeomorphism and graded integral cohomology ring isomorphism all give the same answer. This equivalence survives connected sum with **any common closed oriented six-manifold**. Taking a common hyperbolic summand gives examples at identical sharp curvature and mass thresholds. Only the geometric thresholds in §5 require the comparison preprint cited there.

## 1. Recovering all three modes

Work over a commutative ring $K$ with unit. Let $T$ and $T'$ be trilinear forms on ordered triples of finite free modules $U_i$ and $U'_i$ of positive ranks. An isomorphism is a triple of invertible maps $a_i:U_i\to U'_i$ with $T'(a_1x_1,a_2x_2,a_3x_3)=T(x_1,x_2,x_3)$. Write $m_1=2,m_2=3,m_3=4$ and

$$
W_i=K^{m_i}\oplus (U_i^*)^{m_i},\quad W=\bigoplus_i W_i,\qquad
V=\bigoplus_i U_i\oplus W .
$$

On $V$ take the homogeneous polynomial

$$
C_T(x,t,\xi)=T(x_1,x_2,x_3)+\sum_{i=1}^3\sum_{j=1}^{m_i}t_{ij}\xi_{ij}(x_i).
$$

Let $\mu_T(v_1,v_2,v_3)$ be the coefficient of $s_1s_2s_3$ in $C_T(\sum s_i v_i)$. Thus each displayed trilinear term is symmetrized by summing over all six permutations. The polynomial determines this form even in characteristics two and three. We use polynomial identities, including over finite fields.

**Theorem.** Isomorphisms $F:V\to V'$ of the symmetric trilinear forms $\mu_T,\mu_{T'}$ preserve $W$ and induce ordered tensor isomorphisms on the quotient. This projection and the section

$$
x_i\longmapsto a_i x_i,\qquad
t_{ij}\longmapsto t_{ij},\qquad
\xi_{ij}\longmapsto \xi_{ij}\circ a_i^{-1}
$$

commute with composition and base change. The same assertions hold for polynomial isomorphisms $C_{T'}\circ F=C_T$, since polarization gives one implication and the section preserves the polynomial itself. In particular the induced map on automorphism groups is a split surjection in either case.

**Proof over fields.** The subspace $W$ is spanned by the vectors $v$ for which $\mu_T(v,-,-)$ has rank at most two. Indeed each individual scalar or covector slot gives rank at most two. If $x_i\ne0$, the restriction to $W_i$ has rank $2m_i$, by the perfect pairings of the scalar slots with evaluations at $x_i$. More precisely this restriction to all of $W$ has rank

$$
2\sum_{i:x_i\ne0}m_i.
$$

The rank depends only on the quotient vector. Ranks $4,6,8$ pick out exactly the three individual nonzero modes, since two active modes give rank at least ten. This recovers the ordered quotient decomposition. The subspace $W_i$ itself is the common radical on $W$ for contractions with all the other modes. In fact the forms on $W_j$ obtained by varying $x_j$ have zero common radical.


**Exact recovery over rings.** Work locally at a maximal ideal. The field argument shows that projection to $W'$ identifies $F(W)$ with $W'$ by an invertible matrix modulo the maximal ideal, hence by an invertible matrix. Write $F(W)$ as the graph of $D:W'\to\bigoplus U'_i$. All entries of $D$ lie in the maximal ideal. Let $I$ be the ideal they generate.

Take $w$ in any single scalar or covector slot of $W'$. Fix a mode $i$, choose a copy $j$ of that mode different from the copy containing $w$ if necessary, and in that copy take $t$ equal to its scalar basis vector and $\xi$ an arbitrary covector. Since $\mu_T(W,W,W)=0$,

$$
0=\mu_{T'}(w+Dw,t+Dt,\xi+D\xi)
\equiv \xi((Dw)_i)\pmod{I^2}.
$$

In the other first-order terms $w$ cannot pair with either of these slots. Thus $I=I^2$, and Nakayama gives $I=0$. This proves $F(W)=W'$ exactly.

For $i\ne j$, take $x\in U_i$ and $w\in W_j$. Then $\mu_T(x,w,W)=0$. The $W'_j$ projections of the images $Fw$ span $W'_j$ by the residue field result and invertibility of the corresponding diagonal block. Testing against all of $W'_j$ forces the $U'_j$ component of $Fx$ to be zero. This proves the quotient decomposition over the ring and recovers $F(W_i)=W'_i$ by common radicals as above.

Finally $\mu_T(U_i,U_j,W_j)=0$ for $i\ne j$. Varying $x_j$ and $w_j$, the corresponding identity in the target forces the $W'_j$ component of $F(U_i)$ to vanish, since the $U'_j$ projections of $F(U_j)$ span $U'_j$. Hence

$$
F(U_i)\subset U'_i\oplus W'_i.
$$

On three inputs from three distinct modes, all possible shifts into $W'_i$ drop out. The remaining identity is exactly tensor isomorphism. These block identities hold at every maximal ideal and so hold globally. The formula for the section proves the remaining assertions.

Two useful consequences hold over fields. Scaling $C_T$ by a nonzero scalar $d$ is realized by scaling the first input $x_1$ and the scalar slots of modes two and three by $d$. Also $C_T$ is geometrically irreducible. Indeed every singular point has, for each $i$, either $x_i=0$ or all $t_{ij}=0$ by the covector derivatives. The singular set has codimension at least three. A reducible cubic over an algebraic closure has a linear and a quadratic factor, whose common zero set has codimension at most two and is singular. Thus the quartic $s C_T$ in one extra variable has a unique linear factor up to scalars. Any linear equivalence of two such quartics restricts on $s=0$, after cancellation of the linear factors, to a cubic equivalence up to scalar.


## 2. Forgetting the grading as well

Use the commutative algebra

$$
A_T=K\oplus V\oplus V^*\oplus K\epsilon
$$

in degrees $0,2,4,6$. Products of degree two elements are given by $\mu_T(v,w,-)$ and $v\ell=\ell(v)\epsilon$ for $\ell\in V^*$. Higher products in degrees above six vanish. Symmetry gives associativity. Products of degree two span degree four, since pairing a scalar slot with its covector gives any element of $U_i^*$, pairing an input with a scalar slot gives the duals to the covector slots, and a matching input and covector give the dual to a scalar slot.

Every **ungraded** $K$-algebra isomorphism preserves the ideal $J$ of positive degrees. To see this work again over a local ring and reduce to its residue field. There $J$ is the unique maximal ideal and $J/J^2=V$. Thus over the local ring the degree two component $B:V\to V'$ of the given map is invertible. Write $h:V\to K$ for its constant component. For each coordinate basis vector $v$ of $V$ choose a basis vector $w$ in a scalar slot of another mode. Their product is zero, whence

$$
h(v)Bw+h(w)Bv=0.
$$

Independence forces $h(v)=0$. Since $V$ generates the algebra, applying the same argument to the inverse proves the assertion locally and then globally.

Passing to the associated graded now gives $\mu_{T'}(B-,B-,B-)=d\mu_T$ for a unit $d$ from the top degree. The scaling in §1 works over all rings for a unit. More directly $B$ induces maps $a_i$ satisfying $T'(a_1-,a_2-,a_3-)=dT$ by the same recovery argument. The triple $(d^{-1}a_1,a_2,a_3)$ is the desired witness. This projection respects composition and has the section from §1 acting contragrediently on $V^*$ and fixing $\epsilon$.

## 3. Graph witnesses inside the same construction

For a nonempty finite simple graph $G$ on vertices $1,\ldots,r$, take the list of linear forms on $K^r$

$$
L_G=(x_i,x_i\text{ for each vertex }i\,;\ \ x_i+x_j\text{ for each edge }\{i,j\}).
$$

Equivalently take two copies of each vertex form and one copy of each edge form. With $D_G(x)$ the corresponding diagonal matrix put $T_G(x,y,z)=y^{\mathsf t}D_G(x)z$.

A graph isomorphism acts on the vertex coordinates and the two list spaces, matching the first and second copies separately. This is a section of the following recovery. Over a nonzero local ring suppose

$$
D_G(x)=B^{\mathsf t} D_{G'}(Ax) C
$$

with $A,B,C$ invertible. Write $P=B^{-\mathsf t}$. For each pair of slots $l,k$ the identity becomes

$$
P_{lk}(L_G)_k=(L_{G'})_l\circ A\, C_{lk}.
$$

The invertible matrix $P$ has a permutation of unit entries by expansion of its determinant. At each such entry $C_{lk}$ is a unit too, since the two linear forms have coordinates generating the unit ideal. Thus the two lists agree projectively, with multiplicities, under pullback by $A$. The doubled lines distinguish vertices, and the supports of the single lines are exactly the edges after the resulting permutation of coordinate lines. In particular $A$ is monomial and its permutation is a graph isomorphism from $G$ to $G'$ (pullback of coordinates goes in the reverse direction). It is independent of the choice of unit entries.

Over general rings this recovers a locally constant graph isomorphism on the spectrum. The local identities hold on neighborhoods by finite presentation of the matrix equalities, and the permutations agree on overlaps by uniqueness at each residue field. Conversely a locally constant choice acts using the corresponding clopen decomposition. This gives a split projection on witnesses under composition. Combining with §§1–2 includes the full graph isomorphism functor in the comparisons of unmarked cubics and ungraded algebras. In particular over $\mathbb Z$ or any field, isomorphism of the outputs is equivalent to graph isomorphism.


## 4. Smooth realization and cancellation

Now work over $\mathbb Z$. There is a closed simply connected oriented smooth spin six-manifold $P_T$ with integral cohomology algebra $A_T$ and first Pontryagin class zero. Indeed, in [Wall's classification, Theorem 5, pp. 361–362](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/wclass5.pdf#page=7), prescribe the free second cohomology $V$, third Betti number zero, triple cup form $\mu_T$ and zero Pontryagin functional. The parity condition holds because $\mu_T(v,v,w)$ is always even by the paired permutations in each summand. The congruence modulo $24$ follows from $4\mu_T(v,v,v)=24C_T(v)$. Wall gives torsion-free homology, and Poincaré duality identifies the remaining products with those of §2.

Every integral tensor isomorphism lifts to a cohomology isomorphism as in §2, and that map is realized by pullback by an orientation-preserving diffeomorphism in the opposite direction. Here one uses the marked content of Wall's proof. With third Betti number zero, the identification of second homology specifies the same ordered generators in the two decompositions by framed two-spheres. Wall's Theorem 4 and the proof of Theorem 5 identify the boundary data for these generators through the cubic coefficients and the Pontryagin functional, allowing the gluing maps to differ by maps extending over the complementary piece. The resulting diffeomorphism matches the chosen generators. This realization assertion is for individual witnesses. No compatible choice of diffeomorphisms under composition is required.

**Cancellation lemma.** Finite free integral symmetric trilinear forms admit cancellation for orthogonal sums.

For a form $\mu$ the radical $\{v\mid \mu(v,-,-)=0\}$ is saturated, hence a direct summand. Its rank is additive, and we may pass to the form with zero radical on the quotient. For this quotient the endomorphisms $e$ satisfying

$$
\mu(ex,y,z)=\mu(x,ey,z)=\mu(x,y,ez)
$$

commute. Indeed for two such maps $e,f$, the value $\mu(efx,y,z)$ is $\mu(x,ey,fz)$ by moving first $e$ then $f$, and $\mu(fex,y,z)$ gives the same value by moving first $f$ then $e$. Use the zero radical to conclude. Projections of orthogonal decompositions satisfy this identity. Any two decompositions into indecomposable orthogonal summands therefore refine to the common decomposition given by products of their commuting projections. The images are orthogonal since distinct products have product zero and each is self-adjoint in the displayed sense. Each original indecomposable summand must be precisely one nonzero refined summand. Existence of indecomposable decompositions follows by induction on rank. Thus the multiset of isometry types and the radical rank determine the original form, proving cancellation.

**Stable conclusion.** Fix any closed connected oriented smooth six-manifold $B$ and put $X_T=B\mathbin{\#}P_T$. The following are equivalent.

1. $T,T'$ are isomorphic over $\mathbb Z$.
2. $X_T,X_{T'}$ are orientation-preservingly diffeomorphic.
3. They are homotopy equivalent, without an orientation requirement.
4. Their graded integral cohomology rings are isomorphic.
5. Their triple cup forms on second cohomology modulo torsion are isometric up to sign.

Indeed the diffeomorphism on the simply connected summands extends across the connected sum using compatible oriented balls. The next implications follow by functoriality and the effect on top cohomology. For the last implication back to the first, multiplication by $-1$ on second cohomology absorbs a negative sign. The triple form of a connected sum is the orthogonal sum of those of the pieces, by the pinch map. Cancel the common form of $B$ and use §1. Taking $B=S^6$ gives the unstabilized assertion, for which even the ungraded integral cohomology algebra suffices by §2.


For homotopy equivalences there is also a direct witness map without an arbitrary matching of summands in the cancellation lemma when $B$ is aspherical. The pinch $q:X_T\to B$ is then a classifying map for the universal cover, since it induces an isomorphism of fundamental groups. Thus $q^*H^4(B,\mathbb Z)$ is preserved under homotopy equivalences, by uniqueness of classifying maps up to the induced homotopy equivalence of the classifying spaces. Its annihilator under the cup product pairing in degree two modulo torsion is exactly $H^2(P_T,\mathbb Z)$ by duality on $B$. Restrict there and use the signed version of §2 on the triple form, with $d$ the orientation sign. Every tensor witness can still be realized, since the diffeomorphism on the simply connected summands can be made to match on chosen balls by isotopy, without changing its cohomology action.

## 5. A common sharp geometric range

Fix a closed connected oriented hyperbolic six-manifold $B$ of sectional curvature $-1$, with volume $v$. For every tensor above, including all the graph tensors, $X_T$ has fundamental group $\pi_1B$ and the comparison of §4 still recovers the input. Yet under the comparison hypotheses below the following quantities are independent of the tensor.

* The Yamabe invariant is $-30v^{1/3}$, unattained by any conformal class.
* With scalar curvature at least $-30$, the range of volume-renormalised mass on $X_T$ punctured once is $(10v,\infty)$ in the smooth round conformal class at infinity specified in [the mass theorem, §§1 and 5](../ComparisonAndGluing/Mass.md). The same open ray holds for compact volume mass with a ball removed, a fixed strictly convex hyperbolic reference domain and nonnegative outward mean curvature. The end tensor can also be prescribed subject to the strict moment hypothesis there in the punctured case.
* For scalar curvature at least $-30$ on $X_T\times S^1$, the infimum over metrics of the least integral cycle mass of the slice class is $v$, again unattained.

For these statements assume [Stephen McCormick, Theorem 1.1](https://hexagonmath.org/pdf/2701.01610v1) as stated in the preprint. [Petean's theorem](https://arxiv.org/abs/math/9808062) gives $\sigma(P_T)\ge0$. Now use [point gluing, §4](../ComparisonAndGluing/Wedges.md) with the degree-one pinch to $B$. The normalized volume infimum is $v$. Attainment would give a degree-one Riemannian covering of $B$, impossible since $b_2(X_T)>b_2(B)$. This proves the first assertion. The second follows from the cited mass theorem since the same degree realizes its lower bound and $X_T$ is not a sphere.

For the third, use [the slice formula, §8](../ComparisonAndGluing/Mass.md) with the same degree. Here the hypersurface dimension is six, so the dimension range for smooth minimizers already suffices. At equality, [the degree-one splitting conclusion](../ComparisonAndGluing/Splitting.md) applied to projection followed by the pinch to $B$ would give a product isometric to $B$ times a circle. This contradicts the second Betti numbers by the product formula, since $b_1(X_T)=b_1(B)$. This proves nonattainment even with just one hyperbolic summand.

