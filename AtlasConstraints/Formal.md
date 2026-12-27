# A balanced Bochner estimate and Sullivan formality

Does positive sectional curvature on a closed simply connected manifold imply rational formality? See [Amann, Conjecture 2.12](https://link.springer.com/article/10.1365/s13291-020-00225-x). We give a sufficient curvature condition, including a weak endpoint in dimension seven. The general question remains open here.

The comparison is simultaneous. A single determinant-one change of coordinates balances a whole space of harmonic forms, retaining the relative positions of the evaluations at different points. This adapts the idea of retaining maps in shared coordinates from the [synthetic arithmetic cohomology series](https://github.com/openai/math/blob/main/history.md#december-25-2026). The proof below uses Riemannian analysis and rational homotopy theory.

## The seven-dimensional test

Suppose $M^7$ is closed and simply connected, with sectional curvatures at least $K>0$. Write $q_1\le q_2\le\cdots$ for the pointwise eigenvalues of the curvature term $Q_2$ on two-forms, in the convention
$$
 \Delta_2=\nabla^*\nabla+Q_2.
$$
Thus $Q_2$ is the Ricci action on both slots minus twice the curvature operator, giving $10K$ times the identity at constant curvature $K$. Set $c=7K/2$. **Then $M$ is formal if**
$$
 q_1>-c\quad\text{everywhere},\qquad
 \int_M\left(\frac{q_1}{c+q_1}+\frac{q_2}{c+q_2}\right)\,dV\ge0.
 \tag{1}
$$
For example $q_1\ge-K$ and $q_2\ge7K/3$ suffice, since the two worst contributions are $-2/5$ and $2/5$. One can replace $7K$ by the first positive scalar Laplace eigenvalue. If the product $H^2\otimes H^2\to H^4$ over the rationals is nonzero, it suffices to use the sum of the first **three** terms in (1).

## A rank bound for the kernel of a bundle operator

Let $M$ be closed and connected. Use normalized volume $d\mu$ and take $0<2c\le\lambda_1(M)$ for the scalar Laplacian. Let $L=\nabla^*\nabla+Q$ on a real Euclidean bundle with metric connection and symmetric smooth endomorphism $Q$. Write $q_i$ for its pointwise eigenvalues in increasing order. Assume $q_1>-c$, and let $r$ be between one and the fiber dimension.

**Proposition.** If $\dim\ker L\ge r$ then
$$
 \int_M\sum_{i=1}^r\frac{q_i}{c+q_i}\,d\mu\le0.
 \tag{2}
$$
Equality under this hypothesis forces every element of the kernel to be parallel and $q_1=\cdots=q_r=0$ everywhere.

**Balancing.** Take any $r$ independent kernel sections as columns of $F_0$. Minimize
$$
 \int_M\operatorname{tr}|F_0 B|\,d\mu,\qquad
 |F|=(F^*F)^{1/2},\qquad B\in {\rm SL}_r(\mathbb R).
$$
A minimum exists. The functional on all matrices is a norm by independence of the sections and the nuclear norm triangle inequality. Hence its sublevel sets are compact, and the constraint is closed. Write $F=F_0 B$ at the minimum and $S=|F|$. Differentiating along $B\exp(tH)$ for symmetric traceless $H$ gives
$$
 \int_M S\,d\mu=uI,\qquad u>0.
$$
Indeed at each point the rank stays constant. In a singular basis the derivative of the trace of the square root on the positive spectrum is $\sum_i s_i H_{ii}$, where $s_i$ are singular values, and the zero eigenvalues stay zero. The nuclear norm triangle inequality bounds the difference quotient by a constant times $\operatorname{tr}S$, justifying integration.

**Variation estimate.** For $S_\epsilon=(F^*F+\epsilon^2 I)^{1/2}$,
$$
 |dS_\epsilon|^2\le 2|\nabla F|^2
$$
in Hilbert–Schmidt norms. Indeed at a point take singular frames for $F$, put $s_i\ge0$ on the diagonal and write $D$ for one covariant directional derivative of $F$ in these frames. Differentiating the square gives
$$
 (dS_\epsilon)_{ij}=
 \frac{s_i D_{ij}+s_j D_{ji}}{\sqrt{s_i^2+\epsilon^2}+\sqrt{s_j^2+\epsilon^2}}
$$
in this direction. Squaring and adding the two off-diagonal terms for a pair costs at most $2(D_{ij}^2+D_{ji}^2)$ by Cauchy–Schwarz. Each diagonal term costs at most $D_{ii}^2$. The remaining rows of $D$ only enlarge the bound. When $S$ is positive definite the limiting inequality at $\epsilon=0$ is strict for $D\ne0$, since $s_i^2+s_j^2<(s_i+s_j)^2$ for each distinct pair.

Apply scalar Poincaré entrywise and let $\epsilon$ tend to zero. Uniform convergence and balancing give
$$
 \int_M |\nabla F|^2\,d\mu \ \ge\
 c\int_M |S-uI|^2\,d\mu.
$$
Order the singular values decreasingly. At each point
$\operatorname{tr}(F^* Q F)\ge\sum_{i=1}^r q_i s_i^2$
by the minimum trace inequality, or by summation by parts using the least trace on each subspace of fixed dimension. Integrating the kernel equation column by column now gives
$$
 0\ge \int_M\sum_{i=1}^r\left[
 (c+q_i)\left(s_i-\frac{cu}{c+q_i}\right)^2+
 cu^2\frac{q_i}{c+q_i}\right]\,d\mu .
$$
This proves (2). Equality in (2) forces all singular values to be positive everywhere by continuity. The strict variation estimate at full rank then forces $\nabla F=0$. Thus $S=uI$, so the displayed squares give $q_i=0$ for $i\le r$. The initial subspace was arbitrary, proving the equality assertion.

## Passing to the joint cup-product obstruction

In dimension seven Lichnerowicz gives $\lambda_1\ge7K$. No nonzero parallel two-form exists. Its skew endomorphism would have a nonzero kernel in odd dimension and yield two nontrivial parallel orthogonal summands. A mixed plane would have zero sectional curvature because curvature preserves the summands. Thus (1) and (2) imply $b_2\le1$. The three-term variant implies $b_2\le2$.

Use the [Crowley–Nordström formality theorem](https://arxiv.org/abs/1505.04184). For a simply connected closed manifold of dimension $4p-1$ with no positive rational cohomology below $p\ge2$, the domain of the top Bianchi–Massey tensor is
$$
 \ker\left(\mathcal G^2 E\longrightarrow\mathcal G^4 V\right),\qquad
 V=H^p(M;\mathbb Q),\quad E=\ker(\mathcal G^2 V\longrightarrow H^{2p}(M;\mathbb Q)).
$$
Here $\mathcal G$ is the free graded commutative algebra, the inner map is cup product, and the outer map is formal multiplication. Rational connectivity follows by rational Hurewicz. In this dimension the top tensor is the entire obstruction to formality.

For $p=2$ and $\dim V\le1$ the outer map is injective. For $\dim V=2$ and a nonzero cup product, $E$ has dimension at most two. Any two independent binary quadrics $f,g$ have $f^2,fg,g^2$ independent, since a quadratic relation would factor over the complex numbers and the polynomial ring is a domain. This finishes both seven-dimensional assertions.

More generally, for $p$ even in dimension $4p-1$, if lower rational cohomology vanishes as above, the strict positive integral test in degree $p$ at $r=2$ suffices. At $r=3$ it suffices with a nonzero degree-$p$ cup product. For $p$ odd, $r=2$ still suffices since $\mathcal G^2 V=0$ when $\dim V\le1$. The strict test at $r=1$ in each lower degree can itself ensure the required cohomology vanishing, by (2) and Hodge theory. Each test requires the corresponding lowest eigenvalue to exceed $-c$ everywhere.

## Limitation of sectional bounds alone

The lower-eigenvalue assumption does not follow pointwise from a positive sectional lower bound alone. On a four-dimensional oriented subspace choose a unit self-dual two-form $\omega$ and let $R_0=\omega\otimes\omega-\frac16 *$ on two-forms there, extended by zero on the orthogonal complement of that exterior square. This satisfies the first Bianchi identity since $\operatorname{tr}(*R_0)=0$ in four dimensions. It has nonnegative sectional curvature since projections of simple bivectors to that exterior square are simple. Its Ricci tensor on the subspace is $\frac12 I$ by contraction with $\omega$ and the Hodge star contributes zero. Its curvature term on $\omega$ is therefore $1-2(5/6)=-2/3$. Adding $tR_0$ for $t>0$ to constant curvature $K$ in seven dimensions preserves the sectional minimum $K$ while giving $q_1\le10K-2t/3$. This is a pointwise algebraic example. It leaves open whether global information forces a different estimate sufficient for formality.
