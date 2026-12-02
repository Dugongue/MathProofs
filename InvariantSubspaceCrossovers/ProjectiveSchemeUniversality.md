# Projective scheme universality near diagonal pairs of AF operators

Let $\operatorname{Gr}_k(A,B)$ be the closed subscheme of the Grassmannian defined by the maps from the universal subbundle to the universal quotient induced by $A$ and $B$. Its points over a complex scheme are rank-$k$ subbundles invariant under both matrices.

**Theorem.** Let $\mathcal A$ be a unital simple infinite-dimensional complex AF algebra with an increasing sequence of unital finite-dimensional stages $\mathcal A_n$ of dense union. For any $a\in\mathcal A$, $\epsilon>0$, and finite-type projective complex scheme $X$, there are some $\mathcal A_n$, two elements $A,B\in\mathcal A_n$, and an integer $0<k<\dim H_n$, where $H_n$ is the direct sum of one defining representation for each summand of $\mathcal A_n$, such that
$$
  \max(\|A-a\|,\|B-a\|)<\epsilon,\qquad
  (B-A)^2=0,\qquad
  \operatorname{Gr}_k(A,B)\cong X.
$$
The matrix $A$ can be chosen diagonalizable on $H_n$. Taking $a=T$ from the AF generator theorem in this packet, any $X$ occurs in arbitrarily accurate finite-stage approximants to a diagonal pair $(T,T)$ whose only common closed invariant subspaces are trivial. The isomorphism preserves nilpotent structure. The single-matrix invariant-subspace schemes of the diagonalizable first matrix are disjoint unions of products of ordinary Grassmannians.

The result uses the paper's norm-limit amplification of matrix blocks and the scheme-valued recovery in our marked rank-drop construction and fixed-slice quiver embeddings. Projective-to-quiver realization is known. The additions here are realization of the entire common invariant-subspace scheme at one dimension, a square-zero difference, and a prescribed norm neighborhood, including neighborhoods of transitive operators.

## 1. A two-vertex model over arbitrary bases

Write $X=\operatorname{Proj}(\mathbb C[x_0,\ldots,x_s]/I)$ with homogeneous ideal $I$ generated in degrees at most $D$, where $D\ge2$. For nonempty $X$, set $R=\mathbb C[x_0,\ldots,x_s]/I$. Use two spaces $E=R_{D-1}$ and $F=R_D$ with the $s+1$ arrows $E\to F$ given by multiplication by $x_i$. Prescribe subbundle ranks $e=\dim E-1$ and $f=\dim F-1$, so the quotients $L_E,L_F$ are line bundles.

The arrows descend to maps $a_i:L_E\to L_F$. These jointly generate $L_F$ since the products $x_iE$ span $F$. Thus the base is covered by the opens on which some $a_j$ is an isomorphism. Set $t_i=a_j^{-1}a_i$ on this open, using the canonical identification of endomorphisms of a line bundle with functions. For a monomial $m$ of degree $D-2$, commutativity gives
$$
 q_E(x_im)=t_i q_E(x_jm),
$$
where $q_E:E\to L_E$ is the quotient map. Indeed both sides have the same image after applying $a_j$. Iteration shows that every monomial image of degree $D-1$ is a multiple of $q_E(x_j^{D-1})$, which therefore trivializes $L_E$. Similarly $q_F(x_j^D)$ trivializes $L_F$. With these trivializations, both quotient maps are evaluation at the $t_i$ and $t_j=1$. For any homogeneous generator $g\in I$ of degree $u\le D$, evaluate $x_j^{D-u}g$ in $F$ to see $g(t)=0$. Conversely those equations give both line quotients by evaluation and the required arrow compatibility. The constructions are inverse on charts and glue. They use equality in the base ring itself. For empty $X$, use the single identity arrow $\mathbb C\to\mathbb C$ with subbundle ranks $e=1,f=0$.

## 2. Two matrices and one rank

Put $b=\max(\dim E+1,\text{number of arrows})$. Take two copies of $E$, $2b$ copies of $F$, and one independent scalar vertex. Within each group of copies of $E$ or of $F$, connect every extra copy to its original by identity arrows in both directions. Route the original arrows from the first $E$ to distinct copies of $F$. This leaves at most one arrow per ordered pair and forces matching subbundles within each group. The total scalar dimension is $M=2\dim E+2b\dim F+1$.

For an integer $d\ge2$ use total rank $k=d(2e+2bf+1)$. The possible scalar-vertex ranks are $c\in\{0,1\}$, so the equation $2u+2bv+c=2e+2bf+1$ first forces $c=1$ by parity. Then it forces $u=e,v=f$ because $0\le u,e\le\dim E<b$. For scheme-valued points this argument holds at each base point, with locally constant summand ranks.
Let $J\in M_d(\mathbb C)$ have distinct eigenvalues. In an eigenbasis take $N_{ij}=h_j$, where each $h_j\ne 0$ and $\sum_j h_j=0$. For instance use $1,\ldots,1,-(d-1)$. Then $N^2=0$. For the spectral projectors of $J$ one has
$$
 h_j^{-1} E_{ii} N E_{jj}=E_{ij}.
$$
Thus $J,N$ generate all matrix units. The square-zero and matrix-unit identities are checked in [SquareZeroMatrixUnits.lean](SquareZeroMatrixUnits.lean).

On the active space $\mathbb C^d\otimes(E^{\oplus 2}\oplus F^{\oplus 2b}\oplus\mathbb C)$, set each vertex block of $A$ to $(J+\lambda_w I)\otimes I_{V_w}$. Choose arbitrarily small shifts $\lambda_w$ so spectra of distinct vertex blocks are disjoint. Take a matrix $L$ on the sum of the vertex spaces and copies. Its diagonal blocks are identities and its off-diagonal block $(w,v)$ is the map for the arrow $v\to w$, or zero if there is no such arrow. Set $B=A+\eta(N\otimes L)$ for any sufficiently small nonzero scalar $\eta$. Then $(B-A)^2=0$.

Over any complex base, stability under $A$ gives stability under its spectral projectors, which are polynomials in $A$. It splits the subbundle by vertices and by eigenlines of $J$. The diagonal blocks of $B-A$ give invariance under $N\otimes I$ at each vertex. The matrix units force the subbundle there to be $\mathbb C^d\otimes W_w$ for a single subbundle $W_w\subset V_w$. The quotient is locally free because the original quotient also splits under the projectors. Conversely these subbundles are stable under the diagonal blocks. The off-diagonal blocks now give precisely $L_{wv}W_v\subset W_w$, because a nonzero entry of $N$ is an invertible complex scalar. The identity arrows force all copies of each vertex to agree. The one total rank $k$ then specifies the desired rank vector and represents exactly $X$.

We can add separate spaces of dimension greater than $k$ and at least two. On each such space, choose a simple-spectrum matrix for $A$, with spectrum disjoint from all other blocks, and choose $B-A$ to be a nonzero small scalar multiple of a square-zero $N$ of the same form in its eigenbasis. The matrix units force each additional subbundle to have rank zero or the entire dimension. At total rank $k$ it must be zero.

## 3. Norm neighborhoods in a simple AF algebra

Approximate $a$ within $\epsilon/3$ by $a_0$ in a finite stage with a summand $M_d$, $d\ge 2$. For a nonzero finite-stage projection $p$, its rank grows arbitrarily large in every sufficiently late summand. To see this, fullness gives a finite sum $\sum_i u_i p v_i=1$, obtained by approximating the unit via the ideal and then multiplying by the inverse of the approximant. If $p\mathcal A p$ were finite dimensional, expansion by this sum on both sides would make $\mathcal A$ finite dimensional. Thus the finite-stage corners have unbounded dimension and their sums of matrix ranks are unbounded. Also the central projection of each summand in any fixed stage is full. Approximate the unit by a sum through each of these central projections, taking all coefficients in a sufficiently late finite stage. Every such central projection therefore has nonzero image in every sufficiently late summand. Starting with a stage where the sum of the ranks of $p$ exceeds the desired bound, all those ranks contribute to each later summand. This proves the claim. Taking $p=1$ also gives stages with summand dimension at least two.

Take $p$ minimal in the chosen $M_d$. In one later target summand set aside $M$ copies of that predecessor for the active space. Take the stage late enough that the residual part of that target and all other summands have dimension greater than $k$. On the active space, the image of $a_0$ is an amplification of one matrix. Perturb it to simple spectrum, possible by density of the complement of the discriminant hypersurface. Use it as $J$ in Section 2. Independently perturb the residual part and each other summand to simple spectrum, and give all parts disjoint spectra by small shifts. Choose the perturbations to give $\|A-a_0\|<\epsilon/3$. Scale the square-zero differences on each part to give $\|B-A\|<\epsilon/3$. These operations take place inside the finite stage, whose norm is the maximum of the summand norms. The auxiliary blocks contribute zero to the prescribed rank, so the exact scheme and both norm bounds follow.

## References and scope

- Claude (Anthropic), [A counterexample to the invariant subspace problem on ℓ²](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf), Sections 3–5.
- Markus Reineke, [Every projective variety is a quiver Grassmannian](https://arxiv.org/abs/1204.5730). For scheme-level prior work and the fixed wild-quiver result, see [Lorscheid–Weist](https://doi.org/10.1112/blms.12272).
- MathProofs, [marked first rank drop](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/SharpSubstitutionFour/Geometry.md) and [three-slice quiver closures](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/FixedSliceClosureCrossovers/SignedQuivers.md).

The AF and scheme-theoretic arguments are written proofs. The Lean result checks the square-zero and matrix-unit identities used in the construction.
