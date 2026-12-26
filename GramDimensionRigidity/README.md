# Rank drop versus dimension of Gram correction families

Fix a real symmetric matrix $A$ and $t$ unordered pairs of distinct labels on which entries may be changed symmetrically. The diagonal is fixed. Write $N=\operatorname{rank}A$ and let $\mathcal F$ be the family of positive semidefinite corrections $L$ of rank at most $r\le N$.

**Dimension theorem.** For every nonempty such family,
$$
 \dim_{\mathbb R}\mathcal F\le t-\left\lceil\frac{N-r}{2}\right\rceil.
$$
The same bound holds when the positions may also vary subject to the budget. This is real semialgebraic dimension, so it counts continuous parameters. The bound is sharp for every drop from zero through $2t$ when the matrix size and target rank may vary, even with unit diagonal and rational observation.

**Rigidity at equality.** If $N-r=2c$ and dimension $t-c$ is attained, every full-dimensional smooth piece, after stratification as below, has the following structure.

- Exactly $c$ allowed pairs meet coordinates whose unit vectors are outside $\operatorname{im} L$. These pairs form a matching. Their $2c$ coordinate functionals on $\ker L$ are linearly independent.
- Those $c$ entries are fixed throughout the connected piece and all must differ from the observation. The other $t-c$ pairs lie entirely on labels whose coordinate units are in the image. They vary locally freely. The image space is constant on the piece.

Thus the continuous dimension allowed by the bound comes entirely from changes within a fixed support space in the even equality case. The statement concerns top-dimensional pieces, not all lower-dimensional boundary points.

This extends the [finite-list threshold](../FiniteGramThreshold/README.md), where the permitted dimension is zero. For background on the differential approach see [Singer and Cucuringu, Uniqueness of Low-Rank Matrix Completion by Rigidity Theory](https://arxiv.org/abs/0902.3846). Here one must count directions invisible to the first-order kernel restriction and then use curvature to analyze equality.

## 1. A local dimension inequality

Work on a connected smooth semialgebraic stratum on which the rank $l$ of $L$ is constant, as is the set $X$ of labels $i$ with $e_i\in\operatorname{im}L$. Such a finite stratification is available by semialgebraic cell decomposition, refining the rank conditions on $L$ and on the matrices obtained by adjoining each coordinate unit. Use at least two continuous derivatives. Denote the dimension of the stratum by $f$.

At a point $L$ write $K=\ker L$ and let $u_i$ be the restriction of the $i$th coordinate functional to $K$. Thus $X$ consists exactly of the zero $u_i$. Let $E$ be the $t$-dimensional space of allowed perturbations. Define
$$
 a=\dim\operatorname{span}\{u_i u_j: ij\text{ allowed}\},\qquad
 b=\sum_{i\in X}\dim\operatorname{span}\{u_j:ij\text{ allowed}\}.
$$
Products here are ordinary homogeneous quadratics on $K$. We claim that
$$
 t-f\ge a+b,\qquad N-l\le 2a+b. \tag{1}
$$

For the first inequality every tangent matrix $B$ vanishes as a quadratic form on $K$, giving $a$ constraints. Indeed in a splitting $\operatorname{im}L\oplus K$ the upper-left block stays invertible along a small curve through $L$, and the Schur complement is zero by constant rank. Its linear term is the restriction of $B$.

There are additional constraints for $i\in X$. Along a curve $L(\tau)$ in the stratum choose a differentiable vector $x_i(\tau)$ with $L(\tau)x_i(\tau)=e_i$. One can solve on a fixed set of independent columns by a nonsingular minor. Differentiating gives
$$ h^{\mathsf T} B x_i(0)=0\qquad(h\in K). $$
The choice at zero may equivalently be $L^+e_i$, where $L^+$ inverts $L$ on its image and vanishes on $K$, since the difference belongs to $K$.

Restrict attention to perturbations involving only pairs with one endpoint in $X$ and the other outside. All already satisfy the first $a$ constraints. Their maps $h\mapsto Bh$ on $K$ have image in the coordinate span of $X$ and form a space of dimension $b$: the coordinate at each $i\in X$ is an independent choice of linear combination of the neighboring $u_j$. The last displayed constraints force this map to vanish, since the pairing given by $L^+$ is positive definite on the span of $X$. Hence these constraints have rank at least $b$ on the kernel of the first restriction. This proves $t-f\ge a+b$.

For the second inequality, select $a$ pairs whose nonzero products give a basis. The factors of **every** nonzero product lie in the span of their $2a$ factors. For example, a directional derivative annihilating the basis factors annihilates the product, forcing it to annihilate both factors by the product rule, also when they are proportional. Every other nonzero $u_j$ incident to an allowed edge is adjacent to a label in $X$, so these further directions cost at most $b$ dimensions.

The image of $A$ in the quotient by $\operatorname{im} L$ has dimension at least $N-l$. It lies in the span of the endpoint coordinate units modulo that image since $A-L\in E$. These classes identify with the corresponding $u_i$ under restriction to $K$. The preceding bound gives $N-l\le 2a+b$, proving (1).

In particular
$$ N-r\le N-l\le 2(t-f)-b . $$
This proves the theorem by maximizing over the strata and using that there are only finitely many support choices. It also quantifies a further loss of dimension when the allowed pairs link image coordinates to nontrivial kernel directions.

## 2. Equality and the second derivative

Suppose $N-r=2c$ and $f=t-c$. The inequalities force $l=r$, $b=0$, $a=c$ and independence of the $2c$ basis factors. There are no edges between $X$ and its complement. The tangent space is exactly the kernel of restriction from $E$ to quadratic forms on $K$.

The span of the restricted quadratics contains no nonzero positive semidefinite form. In coordinates given by the independent factors, it consists of linear combinations of products on disjoint pairs. Any nonzero coefficient gives both signs by varying just that pair.

Take any tangent $B$ and a twice differentiable curve in the stratum with initial derivative $B$ and second derivative $C$. The quadratic term in the zero Schur complement gives
$$
 \tfrac12 C|_{K\times K}=(B L^+ B)|_{K\times K}.
$$
The right side is positive semidefinite and the left is in the span just described, since $C\in E$. Thus both vanish. Moreover $B$ maps $K$ into $\operatorname{im}L$ by the first-order condition. Positivity of $L^+$ there gives
$$ B K=0\qquad\text{for every tangent matrix}. $$

If an additional edge with both endpoints outside $X$ existed, subtract from its elementary symmetric matrix a linear combination of the basis edge matrices so that the restriction to $K$ vanishes. If it uses a new endpoint, the row at that endpoint still restricts to a nonzero functional on $K$. This contradicts the displayed identity, since the difference is tangent. If both endpoints are old, its product is a different quadratic monomial in independent coordinates and cannot belong to the span. Thus precisely the $c$ disjoint basis edges remain outside $X$.

Along the stratum the same argument makes every derivative on those edges zero. Their entries are constant by connectedness. Every one must differ from the observation, since otherwise the image of $A$ modulo $\operatorname{im}L$ would have dimension less than $2c$. The only remaining variations are on $X\times X$ and have the full dimension $t-c$ of the corresponding allowed coordinate space. They are locally free by the inverse function theorem. Finally the difference between any two matrices on the piece is supported on $X\times X$ and has columns in the image of each, so their images agree.

## 3. Attainment

Write the prescribed drop as $2q+\delta$ with $\delta\in\{0,1\}$. For $q$ fixed edits use independent three-by-three blocks with diagonal one and off-diagonal entries minus one. Changing one designated pair in each block to plus one gives a rank-one sign Gram matrix from rank three. If $\delta=1$, use one further identity block of size two and change its pair to plus one, dropping rank by one. Use $t-q-\delta$ more identity blocks of size two, each with a free pair varying in $(-1,1)$. Keep cross blocks zero. These independent variations give dimension $t-\lceil(2q+\delta)/2\rceil$ at the required rank. They also work with all designated entries changed by avoiding zero on the free intervals. $\square$
