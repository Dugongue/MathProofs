# A symmetric circuit reduction

We build rational self-adjoint tuples with $d=n-1$ operators on an $n$-space. All pairwise products vanish. On positive instances they are limits of tuples diagonal in orthogonal bases. On negative instances they are not even limits of simultaneously diagonalizable tuples under unrestricted similarity.

The circuit and collision strategy comes from David Ganz, [Minimal border rank of concise tensors is NP-hard in every characteristic](https://hexagonmath.org/pdf/2612.04058v1), Sections 3–6. We need the factors on the two sides of each matrix to coincide. The following construction includes the symmetric lift and the orthogonal degeneration.

## A bounded-rank basis

Start with the NP-complete problem of not-all-equal three-literal satisfiability. One can obtain this from three-SAT by replacing each clause $(a,b,c)$ with $\operatorname{NAE}(a,b,s)$ and $\operatorname{NAE}(\neg s,c,F)$ using a fresh $s$ and a shared variable $F$. Global complementation permits $F$ false. If $a=b$ the first constraint forces $s=\neg a$, and if they differ one can set $s$ false.

Use one homogeneous variable per occurrence, representing the underlying variable before negation. Link consecutive occurrences of each variable by a path with one fresh intermediate variable per link and impose $(z_i-z_j)^2=0$ on each path edge. Impose $z_i^2-z_{i+1}^2=0$ along an enumeration of all variables. For every clause with signs $\sigma_i\in\{1,-1\}$ impose

$$
(\sigma_i z_i+\sigma_j z_j+\sigma_k z_k)^2-z_i^2=0.
$$

All occurrence positions are distinct. Nonzero complex solutions scale to signs, and the last equation excludes precisely three equal signed literals. Thus solutions correspond to satisfiability and have every coordinate nonzero. Use nonempty instances.

Write $b$ for the number of variables and $f$ for the number of equations. For each quadric let $\Lambda_j$ be its linearization replacing $z_i z_k$ by $S_{ik}$. Form

$$
W_0=\{\operatorname{diag}(S,\Lambda_1(S),\ldots,\Lambda_f(S)): S\in\operatorname{Sym}_b\}.
$$

Every nonzero rank-one point comes from a solution square, since $S$ is then nonzero and all extra blocks vanish. The standard symmetric matrix basis in $S$ gives a basis $P_1,\ldots,P_s$ of $W_0$, $s=b(b+1)/2$. Every solution square has all basis coefficients nonzero. Each diagonal basis entry occurs in at most two square-chain equations, two path equations and one clause, and each off-diagonal one in at most one path or clause. Thus $\operatorname{rank}P_j\le6$. Also $f\le4b$, so $b+f\le5b$.

## Private coordinates

Use the fixed [frame](Frame.md) $Y,D$ with $c=40,\ell=160$. For each $j$ choose a rational $(b+f)\times\ell$ matrix $X_j$ with

$$
X_j D X_j^t=P_j,\qquad X_j D Y^t=0.
$$

Indeed the orthogonal complement of the rows of $Y$ modulo those rows is a split rational space with $c$ hyperbolic pairs, by completing a hyperbolic basis in the split space. In those coordinates use $[A,B/2]$ for any rational rank factorization $P_j=AB^t$, padded by zeros. Its Gram matrix is $(AB^t+BA^t)/2=P_j$. Lift back to the complement.

Use one private $c$-space per $j$. For each column index $l$ take the vector $v_{jl}$ with original block $(X_j)_l$, private block $y_l$ in position $j$, and all others zero. Let $W$ be spanned by their squares, in size $a=b+f+cs$. Signed summation within each group gives exactly $P_j$ in the original block. Any combination vanishing on all private diagonal blocks must be such a sum group by group, by the frame lemma. Thus the $\ell s$ squares are independent and their span intersects the original block exactly in $W_0$.

Set $d=\ell s$ and $n=d+1$. Then $n\ge2a$ by the size bounds. On positive instances a solution square in the original block is a linear combination of all $d$ squares with every coefficient nonzero. Adjoining it gives a circuit of $n$ squares, meaning any $n-1$ are independent with a unique full-support dependence.

On negative instances the only projective rank-one points in $W$ are the $d$ given ones, all reduced. Indeed a rank-one symmetric matrix is a square. Its vector has at most one nonzero private block by the zero cross blocks. If none, it would yield a solution. Otherwise normalize that block to $y_l$ by the frame lemma. The coefficients there are the unit choice at $l$ modulo the signed dependence, which contributes no mixed block. The mixed block therefore forces the original vector to equal $(X_j)_l$. For a tangent vector to the square cone, the other private components of the vector variation vanish by the cross blocks. The active private variation is proportional to $y_l$ by reducedness there. Subtract a radial variation to make it zero. All private diagonal variations now vanish, so all mixed variations vanish by the signed dependence property. The original variation therefore vanishes too. This proves the tangent claim. Rank-one matrices in the symmetric subspace have the same local scheme as squares, since on a nonzero diagonal pivot the minors express the whole matrix by the pivot column and symmetry.

## Orthogonal degeneration and collision

On an $n$-space take a symmetric metric $J$ pairing the first and last $a$ coordinates in hyperbolic pairs and equal to the identity on the remaining middle space. Put each of the $d$ basis squares in the upper right $a\times a$ corner as an operator $M_i$. These operators are $J$-self-adjoint with pairwise zero products.

On a positive instance absorb square roots of the dependence coefficients into the $n$ circuit vectors. The resulting $a\times n$ matrix $V$ satisfies $VV^t=0$. One can approximate it by full row rank matrices satisfying the same equation. Extend its row span to a totally isotropic $a$-plane, possible since $2a\le n$, and perturb the rows within that plane. For such a full row rank matrix complete the rows to a square matrix $R$ with $RR^t=J$ using hyperbolic partners and an orthonormal complement. Its columns are $J$-orthonormal since $J^{-1}=J$.

Scale the first, middle and last row blocks of $R$ by $t^{-1},1,t$ respectively, preserving $J$. For each column $u$ of this scaled matrix the operator $t^2 u u^t J$ tends to the upper corner square of that column's original top block. These operators are simultaneously diagonal in the scaled orthogonal basis. Undo the nonzero dependence coefficients on the first $d$ limits and use closedness under the row perturbation. This proves the asserted orthogonal approximation.

On a negative instance the $n$-space of matrices spanned by the identity and the $M_i$ has exactly $n-1$ projective rank-one points with zero projective tangent spaces. A nonzero identity coefficient gives an invertible matrix. At a corner pivot the minor using an unused middle diagonal index kills the identity coefficient scheme-theoretically, since both cross entries vanish. There is a middle index since $n$ is odd and $n\ge2a$. The preceding section now applies.

If the tuple were principal, the identity and approximating operators would stay independent and span the whole diagonal space in a varying basis. Take its $n$ independent rank-one projectors and pass to projective limits. Two must collide. In an affine pivot chart normalize both representatives to have pivot one. Normalize their difference to unit norm and pass to a subsequence. The resulting nonzero direction lies in the limiting span, has zero pivot, and is tangent to the rank-one locus by subtracting the two minor equations and taking first differences. This contradicts the zero projective tangent calculation.

The construction has polynomial bit complexity. The large frame is constant, the rational factorizations use only elimination, and the square roots and perturbations occur only in existence proofs.