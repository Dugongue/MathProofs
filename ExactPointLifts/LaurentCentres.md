# Simultaneous Laurent orders and coefficients on families of general type

Let $k$ be a number field, $d\ge1$, and $\Phi=(\Phi_1,\ldots,\Phi_b):\mathbb A^a_k\to\mathbb A^b_k$ a polynomial map with $a,b\ge1$ and all components nonconstant. Constant components can be checked separately and omitted. The test fields $E/k$ have the [bounded specialization property](LabelledPoints.md) of degree $d$. In particular they include all finite extensions of degree at most $d$ over purely transcendental extensions of $k$.

For a target $c\in E^b$ look at Laurent inputs $x\in E((t))^a$ such that every error $\Phi_j(x)-c_j$ has positive order. In the first statement require all entries of the list
$$
 \mathcal F=(x_1,\ldots,x_a,\Phi_1(x)-c_1,\ldots,\Phi_b(x)-c_b)
$$
to be nonzero Laurent series. We record their signed orders and their leading coefficients. Thus input poles have negative orders.

**Theorem.** Fix any $M>0$. There is a finite stratification of target space over $k$, with the following data on each stratum.

* A smooth projective family $Y$ of geometrically integral $a$-folds of canonical volume at least $M$. Each fibre maps with generic degree $d+2$ and full symmetric geometric monodromy onto a smooth projective model of the input space.
* A finite open cover of the relevant point locus in $Y$, with a finite locally closed partition on each open. On a piece there is an integer matrix $B=(B_{ij})$ with $a+b$ rows and $h$ columns and a tuple of regular units $u_i$.

For each test field and target $c$ the complete list of possible pairs of order vector and leading coefficient vector is the following union. Use all the pieces in the fibre and all their $E$-points $y$. On such a piece take
$$
 \left(Bm,\ \left(u_i(y)\prod_{j=1}^h \lambda_j^{B_{ij}}\right)_{i=1}^{a+b}\right),
 \qquad m\in\mathbb Z_{\ge1}^h,\quad\lambda\in(E^\times)^h .
 \tag{1}
$$
In particular for any fixed tuple of leading coefficients the order vectors are a union of some members of a **single finite list** of translates of finitely generated monoids, independent of $c$ and $E$. There is no claim that deciding which members occur is effective.

For the ordinary approximation problem, allow zero series, require lower bounds $q_j\ge1$ on the error orders, and group the input coordinates into any fixed blocks. Record the exact pole of each block, defined as the maximum of zero and the negatives of the orders of its nonzero coordinates. These attainable pole vectors are also given exactly by (1) after imposing the bounds and taking the block maxima. In particular
$$
 \exists x\in E((t))^a\text{ with }\Phi(x)\in c+tE[[t]]^b
 \quad\Longleftrightarrow\quad Y_c(E)\ne\varnothing .
 \tag{2}
$$
We give a linear bound on the Laurent support needed at arbitrary finite precision below.

This combines [proper models for border rank](../BorderRankOverQIsARationalPointProblemOnAProperModel/README.md), the monomial order method in [Laurent tensor profiles](../ResolutionCrossovers/LaurentTensorProfiles.md), and [uniform lifts](UniformLifts.md). The situation here is characteristic zero, with a fixed series parameter and varying targets. Compare the anonymous project *gln* on [resolution under base change](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AlgebraicGeometry/Resolution/Statement.lean) and [jet truncation in a formal chart](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/ArthurParameters/Degeneration/FormalChart/JetRing.lean). Our orders refer to arcs through varying centres. We use classical embedded resolution in characteristic zero.


## 1. Resolving the graph with the target as parameter

Over the generic parameter of each irreducible base piece, take the graph of all functions $\mathcal F$ on affine input space, compactified by putting each coordinate in its own projective line. This is an integral projective model of the input space. Resolve the pair with the complement of the open on which all entries of $\mathcal F$ are finite and nonzero. On that open the original graph is smooth and we require an isomorphism there. We obtain a smooth projective model $V$ with a strict normal crossings boundary and morphisms to the coordinate lines. The open is dense in each original affine input space because each component of $\Phi$ is nonconstant.

Spread the model and the boundary over a nonempty open in the parameter piece, shrinking so that the fibres are smooth projective geometrically integral and the marked divisors have relative simple normal crossings. Explicitly, spread the finitely many smooth boundary divisors and their intersections with the prescribed codimensions, the isomorphism on the open graph and the support and multiplicities of the coordinate divisors. These conditions persist after shrinking by smoothness and constructibility. A smooth divisor that splits geometrically has disjoint geometric components, which need not be labelled individually. By Noetherian induction use finitely many such pieces. This step resolves the **compactified input space**, not a possibly singular fibre of the map $\Phi$.

Let $X\subset V$ be the closed subscheme where every error coordinate maps to $0\in\mathbb P^1$. It is proper in each fibre in the sense of strict inclusion. Apply [uniform lifts](UniformLifts.md) with a single rational label and $n=d+2$, refining the partition. This gives the family in the theorem, with projection $\pi:Y\to V$ inducing $Y_c(E)\simeq X_c(E)$ on test fields.

## 2. Reading off the monomials

Take a finite open cover of $V$ trivializing the boundary equations. Partition by precisely which divisors contain the point, and intersect with $X$. Nonvanishing boundary equations can be absorbed into units locally on the open where they do not vanish. Thus in a neighbourhood of a point $w$ of such a piece, with equations $z_1,\ldots,z_h$ for the divisors through it, as rational functions we have
$$
 \mathcal F_i=v_i\prod_j z_j^{B_{ij}}
$$
with $v_i$ regular units. The exponents are the multiplicities of the coordinate divisors, negative for poles. Because the individual functions are morphisms to projective lines, positive and negative exponents cannot occur together in one row at a fixed point. Each error row is nonnegative with at least one positive entry, since that morphism takes the value zero. Pull these opens and pieces back along $\pi$ and put $u_i=v_i\circ\pi$. The relevant locus for this cover is $\pi^{-1}(X)$, which contains all test points of the fibres.

Given a Laurent input with nonzero entries of $\mathcal F$, its generic point is on the open graph. Properness gives a centre $w\in V_c(E)$, which belongs to $X_c(E)$ by positivity of the error orders. The unique corresponding $y$ and the orders and leading coefficients of the $z_j$ give (1).

Conversely, let $w=\pi(y)$. Since the boundary is strict normal crossings, the $z_j$ at this rational point are part of a regular system of parameters in the smooth $E$-fibre. In its completed local ring send $z_j$ to $\lambda_j t^{m_j}$, and any remaining parameters to zero. This gives an arc with generic point off the boundary. It gives the required Laurent input with exactly the asserted data. In particular the residue equations for $\lambda$ impose no condition on $m$ once the piece and point have been chosen. This proves the statement about the finite list of monoids.

## 3. Zero entries and support bounds

For ordinary pole and precision conditions one can replace a Laurent input by a sufficiently high order perturbation with all entries of $\mathcal F$ nonzero. Indeed $x+t^L v$ with $v\in E^a$ avoids the finitely many zero conditions for general $v$, since $E$ is infinite and the polynomials after substitution are nonzero over $E((t))$. Taking $L$ sufficiently large preserves the block poles and all the required lower bounds. This proves the claim about block poles, and (2) follows since every piece containing a point admits a choice of positive $m$ and nonzero $\lambda$. We do not replace identically zero errors when an exact infinite order is required.


There is a constant $C$ depending only on the fixed polynomial map and the order charts such that whenever precision $q=(q_j)$ and block pole caps are attainable, they can be attained by Laurent **polynomials** supported in
$$
 [-C Q,C Q],\qquad Q=\max_j q_j,
$$
respecting all the caps. Indeed in (1) replace $m_j$ by $\min(m_j,Q)$. Every required error bound persists by nonnegativity and integrality. Pole sizes do not increase since each row has only one sign. All poles are now bounded by $LQ$ for $L$ the maximum absolute row sum across the finite list, taken at least one. If $D$ is the maximum polynomial degree, truncate the input after power $Q+(D-1)LQ$. Every discarded term has order greater than this, and each monomial difference has at most $D-1$ other factors, each of order at least $-LQ$. Thus the change in every error has order greater than $Q$.

For **exact** block poles $p_i$ instead, use $Q'=\max(Q,\max_i p_i)$ in the same bound. A negative row contributing to a block pole has absolute order at most $Q'$, so all its contributing contact numbers already lie at most at $Q'$. Hence capping contacts at $Q'$ preserves every such row. Truncation at the corresponding positive order preserves all poles.

For a prescribed finite signed order vector and leading coefficients in (1), take $Q'$ at least one and at least every absolute order. Then every nonzero column entry forces its contact number to be at most $Q'$ by the one-sign property. The same truncation argument, with strict inequality for the discarded terms, preserves all these data as well.

## 4. Tensor decompositions

Take $\Phi$ to sum $r$ pure tensors of format $n_1\times\cdots\times n_s$, with $r,s\ge1$. Use a block for each factor vector in each summand. Formula (1) records simultaneous pole tradeoffs and the possible leading errors in each output coordinate. The smooth projective family in (2) has relative dimension $r\sum_i n_i$, without adding the output dimension or the requested accuracy. Its point test is for Laurent-series border rank over the named field, which need not be identified with geometric border rank over an algebraic closure.

Indeed a Laurent approximation of positive order can be truncated to Laurent polynomials as above. Clearing a common power of $t$ in each factor makes the decomposition polynomial with a common output shift, and conversely a polynomial decomposition with the desired leading tensor gives a Laurent approximation by putting the inverse shift into one factor of each summand. The bound above controls the necessary support even with simultaneous individual pole caps. This is an existence statement about representations. It does not decide rational points on the source varieties.

