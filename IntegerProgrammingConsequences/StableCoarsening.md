# Deterministic lattice coarsening and universal lists for unbiased rounding

Let $L$ be a rank-$n$ Euclidean lattice in its span $H$. Put

$$
\tau(D)=\min_{0\ne N\subseteq D}(\det N)^{1/\operatorname{rank}N},
\qquad s=1/\tau(L^*),
$$

where $N$ ranges over sublattices and all duals and covolumes are intrinsic.

**Coarsening theorem.** In deterministic $2^{O(n)}\operatorname{poly}(B)$ bit operations, given rational lattice data of bit length $B$, one can find a full-rank sublattice $M\subseteq L$ such that

$$
\tau(M)\ge c s,\qquad \tau(M^*)\ge c/s.
\tag{1}
$$

The index can be chosen to be a power of three. Thus both $s^{-1}M$ and its dual have all sublattice covolumes bounded below by a universal constant to the power of their rank. The construction uses only deterministic Euclidean closest vector, integer linear algebra and convex optimization.

**Rounding theorem.** In the same time bound, given also a rational shift $x\in H$, one can output a list $\mathcal S_x\subset L$ of size $2^{O(n)}$ with the following universal property. For *every* isotropic log-concave random vector $X$ in *any* Euclidean space containing $H$, some law on $Z\in\mathcal S_x$ satisfies

$$
Z-x\preceq_{\rm cx} Cs X .
\tag{2}
$$

Here $\preceq_{\rm cx}$ means that all convex expectations are no larger on the left, and isotropic means centered with identity covariance. The list is independent of the reference law. The weights may depend on that law.

If $K$ is a closed convex set containing the support of such an $X$, given membership in $K$ one can also compute **rational weights** on the list giving simultaneously

$$
\mathbb EZ=x,\qquad Z-x\in C'sK\text{ almost surely},\qquad
\mathbb E e^{\langle u,Z-x\rangle}\le e^{C' s^2\|u\|^2}
\quad(u\in H).
\tag{3}
$$

The time bound counts rational membership queries, with the coordinate embedding of $H$ rational and its description included in $B$. The computable guarantee (3) is separate from existence of the full comparison (2).

## 1. A test for preserving the rounding scale

For a lattice $D$ and a positive semidefinite matrix $Q$ of trace one in its span write $d_{D,Q}(z)^2=\inf_{v\in D}(z-v)^{\mathsf T}Q(z-v)$. Define

$$
g(D)=\sup_Q\mathbb E_{z\in(\frac12D)/D}d_{D,Q}(z)^2,\qquad
f(D)=\sup_Q\mathbb E_{z\in\operatorname{span}(D)/D}d_{D,Q}(z)^2
$$

using uniform probability on the two-torsion group and Haar probability on the torus, respectively. Put $g(0)=f(0)=0$.

We use the following facts from [deterministic dense sublattice search, Sections 1 and 3](DeterministicDenseSublattice.md), applied in its notation to the dual lattice. Its geometric input is [Letwin, Reis and Rothvoss, Appendix A.1](https://hexagonmath.org/2612.01564v1).

* $c_0/\tau(D^*)^2\le g(D)\le C_0/\tau(D^*)^2$ and $f(D)\le 4g(D)$ for positive rank.
* $g(D)$ can be estimated to relative error $\epsilon$ deterministically in $2^{O(n)}\operatorname{poly}(B,1/\epsilon)$ bit operations. The test enumerates the two-torsion grid, evaluates distances by [deterministic Euclidean closest vector](https://doi.org/10.1137/100811970), and uses residual outer products as supergradients in the optimization over regularized forms.

Two elementary facts will be useful. If $D'\subset D$ has odd finite index then $g(D')\ge g(D)$, since projection gives a bijection of two-torsion groups and distances to the smaller lattice are larger. If $N$ is a primitive sublattice of $D$ and $P$ projects perpendicular to its span, then

$$
g(PD)\le g(D)\le\max\{g(PD),4f(N)\}.
\tag{4}
$$

For the lower bound lift a test form by zero on the kernel and use the surjective map of two-torsion groups. For the upper bound use a positive definite $Q$ and split first along $\operatorname{span}(PD)$ and then along $\operatorname{span}N$, with diagonal blocks $A,C$ and upper-right block $B_1$. First minimize with respect to the projected lattice and form $A-B_1C^{-1}B_1^{\mathsf T}$, and lift. Completing the square leaves a translated closest-vector problem for $N$ with form $C$. Its squared distance is bounded by $4f(N)\operatorname{tr}C$ everywhere by the torus triangle inequality and Haar averaging. The two forms' traces sum to at most one. This proves (4) since mixing with a vanishing amount of the normalized identity shows positive definite tests suffice.

**Index-three lemma.** There is an absolute $\eta>0$ such that if $\tau(D)<\eta\sqrt{g(D)}$, some index-three sublattice $D'\subset D$ has $g(D')=g(D)$.

To prove this, set $a=\eta\sqrt{g(D)}$ and maximize $a^{\operatorname{rank}N}/\det N$ over primitive sublattices, including zero with value one. Discreteness of exterior powers gives a maximizer. It has positive rank by hypothesis. Then

$$
\tau(N^*)\ge 1/a .
$$

Indeed, for a primitive rank-$j$ sublattice of $N^*$, take its annihilator $W$ in $N$. The projected lattice $N/W$ has determinant at most $a^j$ by maximality, and its dual is the chosen sublattice. Primitivity passes from $W$ in $N$ to $W$ in $D$.

Extend a basis of $N$ to a basis of $D$. Triple its first vector to form $D'$, so $N'=D'\cap\operatorname{span}N$ has index three in $N$, and $PD'=PD$. Since $3(N')^*\subseteq N^*$ one has $\tau((N')^*)\ge 1/(3a)$. Consequently

$$
4f(N')\le16g(N')\le144C_0 a^2<g(D)
$$

for a sufficiently small absolute $\eta$. Apply (4) to $D'$ and use $g(PD)\le g(D)$. Odd-index monotonicity forces equality. This proves the lemma.

## 2. The algorithm

For a step budget $J$ start at $D=L$ and take $\epsilon=1/(20J)$. Compute relative $\epsilon$ estimates $\widehat g$ for $D$ and all its index-three sublattices. These are the kernels of nonzero functionals on $D/3D$. If none satisfies

$$
\widehat g(D')\le \frac{1+\epsilon}{1-\epsilon}\widehat g(D),
$$

return $M=D$. Otherwise pass to any such $D'$ and repeat. If the budget is exhausted restart with doubled $J$, beginning at $J=1$.

Within a budget, $g(L)\le g(D)\le 2g(L)$ by odd-index monotonicity and the multiplicative loss $((1+\epsilon)/(1-\epsilon))^2$ per step. Thus $\tau(D^*)\ge c/s$ and $\det D\le (s/c)^n$ by testing the full dual. Each move triples the determinant. The logarithms of $s$, $1/s$ and $\det L$ in absolute value are polynomially bounded in the input length, by basis singular-value bounds and rational minors. Hence a polynomial step budget suffices. The bases can always be maintained in Hermite form relative to $L$, with polynomial bit length by the index bound. The total number of tests is singly exponential times a polynomial.

At termination an exact preserving step was impossible, since it would have passed the approximate test. The index-three lemma yields $\tau(M)\ge\eta\sqrt{g(M)}\ge c s$. This proves (1).

## 3. A universal list

Choose a rational dyadic number $t$ comparable to $s$ from the estimate of $g(L)$. Enumerate

$$
\mathcal S_x=\{z\in M : \|z-x\|\le C_2 t\sqrt n\}
$$

for a sufficiently large universal constant $C_2$. To see why it works, use [the convex-order lattice theorem](ConvexOrderRounding.md) on the diagonal embedding $w\mapsto(w,w)$ of $H$ into the direct sum of the ambient space of $X$ and $H$. The comparison law is $(X,U)$ with independent $U$ uniform in $\sqrt{n+2}\,B_2^n$ in $H$. This law is isotropic and log-concave. The diagonal lattice has dual minimum normalized determinant $\tau(M^*)/\sqrt2$. Hence

$$
(Z-x,Z-x)\preceq_{\rm cx} R(X,U),\qquad R\le C_3 t,
$$

for some $Z$ in $M$. Testing distance to the scaled ball on the second coordinate places the entire law on the list. The first coordinate gives (2), using Jensen to enlarge a centered reference by a constant factor.

The list has size at most $2^{O(n)}$. Indeed (1) and the lower bound on $g(M)$ in terms of squared distances averaged on the continuous torus give Euclidean covering radius at most $C_4 t\sqrt n$. More explicitly the squared maximum distance is bounded by $4n f(M)\le16n g(M)$ using the normalized identity and the torus triangle inequality. The disjoint interiors of the Voronoi cells of listed points lie in a ball of radius $(C_2+C_4)t\sqrt n$, and $\det M\ge(ct)^n$ by (1) with adjusted constants. Volume comparison gives the bound.

For enumeration split $M$ into cosets of $2M$, then surviving cosets into cosets of $4M$, and continue. Use exact Euclidean closest vector on each new coset to discard those missing the ball. Each level has at most the final list size in surviving cosets. Stop when the shortest distance between distinct points of the scaled lattice exceeds the diameter of the ball. A rational lower bound from a basis singular value gives polynomially many levels. Thus the enumeration is deterministic within the claimed bound.

## 4. Computing weights

Use three diagonal copies in the preceding argument, adjoining an independent standard Gaussian on $H$ to $(X,U)$. Increasing the universal list radius if needed, there exists a law on the list with mean $x$, error $W=Z-x$ in $C_5 tK$, and

$$
\mathbb E\langle u,W\rangle^{2j}\le(C_5 t)^{2j}(2j)^j
\qquad(\|u\|\le1,\ j\ge1)
$$

by the Gaussian convex comparison. Choose the constants as sufficiently large integers. Discard candidates violating the body constraint. Impose normalization, mean and these moment constraints for $1\le j\le n$ and a rational $1/2$-net of the Euclidean unit ball inside that ball. This feasible linear program has rational data of singly exponential total length.

For clarity, a net in standard coordinates is obtained by rounding toward zero to the grid of mesh $1/\lceil 8\sqrt n\rceil$. The number of grid points in the ball is singly exponential by enclosing disjoint mesh cubes in a slightly larger ball. Recursive enumeration has the same bound since partial grid vectors can be padded by zeros. In rational lattice coordinates use rational orthogonal Gram–Schmidt vectors scaled by rational factors to lengths in $[3/4,1]$ to map this grid into $H$. The resulting points still form a $1/2$-net by the triangle inequality. All constraints and rational weights can therefore be obtained by polynomial-time linear programming in the list and input sizes.

For any feasible weights and $1\le j\le n$, the map $u\mapsto\|\langle u,W\rangle\|_{2j}$ is a seminorm. Its supremum on the ball is bounded by twice its maximum on the net. Larger moments are controlled by the list radius. Thus all moments of order $2j$ have norm at most $C_6t\sqrt j$ for unit $u$. For $Y=\langle u,W\rangle$ and an independent copy $Y'$, centering and Jensen give $\mathbb E e^{vY}\le\mathbb E e^{v(Y-Y')}$. Expand the latter using symmetry and the moment bounds. Since $(2j)!\ge j!\,j^j$, the result is at most $\exp(4C_6^2t^2v^2)$. This proves (3).

The support-size scale is necessary even without a body constraint. For $L=\mathbb Z^n$ and $x=(1/2,\ldots,1/2)$ every possible error has norm at least $\sqrt n/2$. Applying the subgaussian inequality in the direction of any particular error bounds that atom's mass by $e^{-c n}$. An explicit law with constant subgaussian parameter must therefore have exponentially many atoms.
