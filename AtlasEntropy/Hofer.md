# Joint loop slopes and finite-scale tests for Hofer diameter

Let $M^{2n}$ be closed connected symplectic with $n>0$. Put $G=\operatorname{Ham}(M)$, $\pi : \widetilde G\to G$, and $Z=\ker\pi$. Write $L$ for the lifted Hofer pseudonorm, $\|\ \|$ for the Hofer norm downstairs and $D$ for the diameter downstairs. Thus
$$
 \|\pi x\|=\inf_{z\in Z} L(xz).
$$
We give two ways to control this infimum with quantum homology, retaining the **same** correcting loop across all coordinates. One gives a commuting subgroup of dimension at least the number of disjoint heavy sets minus a loop rank. The other uses spectral numbers before homogenization and allows nilpotent monodromy even when $Z$ is infinitely generated.

## Inputs and notation

Use the degree-$2n$ quantum homology algebra $A$ over the Novikov field of [McDuff, §2](https://arxiv.org/pdf/0801.1328), taking the degree-zero coefficient field and using grading powers of $q$ in the basis. This is a finite-dimensional commutative algebra. We use the spectral invariant identities (2.2)–(2.5) there with normalized generators, the zero-Hamiltonian valuation identity and continuity. Write $\nu$ for log size, the maximum of coefficient valuations in the ordinary graded basis, with $\nu(0)=-\infty$. In particular
$$
 c(a,1)=\nu(a),\quad c(a,z)=\nu(a S(z)),\quad
 c(ab,xy)\le c(a,x)+c(b,y),\quad |c(a,x)-c(a,y)|\le L(xy^{-1}).
$$
Here $S$ is the Seidel representation. The last bound follows by multiplication with the fundamental class and its spectral estimate. Also $\nu(ab)\le\nu(a)+\nu(b)$.

Choose the unit $e$ of any local Artinian factor of $A$. Define
$$
 f_e(x)=c(e,x),\qquad \mu_e(x)=\lim_{k\to\infty}f_e(x^k)/k .
$$
Subadditivity gives existence, and $|\mu_e(x)|\le L(x)$ follows by comparison with the identity. Positive integer homogeneity follows by subsequences. We do not assume oddness.

Let $\ell_e(z)$ be the log size of $eS(z)$ in the residue field of $eA$, a finite extension of the complete Novikov field. This is additive. For clarity, the commuting multiplication operators on $eA$ can be simultaneously upper triangularized over an algebraic closure, by a common eigenvector and induction on the quotient. Every diagonal character factors through the residue field, since it kills nilpotents. Hence all diagonal entries for one loop have the same log size $\ell_e(z)$ by uniqueness of the extended valuation.

In this fixed basis, let $b(T)$ be the maximum entry log size. For $T$ multiplication by $u\in eA$ there is a fixed $K_e\ge0$ such that
$$
 |b(T)-\nu(u)|\le K_e\qquad (u\ne0).
$$
Indeed both directions are fixed linear maps on the relevant subspaces, using evaluation at $e$ to recover $u$. For any product of $k$ upper triangular matrices of size $d=\dim eA$ with diagonal log sizes $\ell_j$ and $b(T_j)\le\ell_j+B$ for $B\ge0$, one has
$$
 \sum_j\ell_j\le b(T_1\cdots T_k)\le\sum_j\ell_j+(d-1)B. \tag{1}
$$
Each nonzero summand in an entry has at most $d-1$ strict index increases. The non-Archimedean triangle inequality incurs no term-count cost, and the diagonal gives the lower bound.

Taking powers proves $\mu_e(z)=\ell_e(z)$. Centrality and the triangle inequality on powers now give
$$
 \mu_e(xz)=\mu_e(x)+\ell_e(z)
$$
by applying the upper bound also with $z^{-1}$.

## A commuting subgroup from disjoint sets

Take any finite list $e_1,\ldots,e_r$ as above. Let $W\subseteq\mathbb R^r$ be the real span of the vectors $(\ell_{e_i}(z))_i$ for **joint** loops $z\in Z$. Write $\mu=(\mu_{e_i})_i$. Then
$$
 \|\pi x\|\ge \operatorname{dist}_\infty(\mu(x),W),\qquad
 2\|\pi x\|\ge \|\mu(x)+\mu(x^{-1})\|_\infty . \tag{2}
$$
These follow by applying the lifted bound to $xz$ and its inverse. Both give linear lower bounds on positive powers whenever the indicated right side is positive.

For an autonomous function $F$ let $x_F$ have normalized generator $-F+\overline F$ where the bar denotes spatial mean. Use the convention that a nonempty compact set $X$ is heavy for $e$ if
$$
 \mu_e(x_F)+\overline F\ \ge\ \min_X F
$$
for every smooth $F$. Only the inequality for functions constant on $X$ will be needed.

**Theorem.** Suppose $X_i$ are pairwise disjoint, heavy for $e_i$ respectively, and their union is proper (automatic for $r\ge2$). Then $G$ contains a bi-Lipschitz homomorphic image of $\mathbb R^{r-\dim W}$ with its usual additive group and norm.

Choose nonnegative smooth cutoffs $F_i$ with disjoint supports, each equal to one near $X_i$, leaving an open set for a further disjointly supported smooth $F_0$ of mean one. Put
$$
 H_a=\sum_{i=1}^r a_i(F_i-\overline{F_i}F_0).
$$
These functions have mean zero, Poisson commute and equal $a_i$ on $X_i$. Heaviness applied to both signs gives
$$
 \mu_{e_i}(x_{H_a}z)\ge a_i+\ell_{e_i}(z),\qquad
 \mu_{e_i}((x_{H_a}z)^{-1})\ge -a_i-\ell_{e_i}(z).
$$
Consequently
$$
 \operatorname{dist}_\infty(a,W)\le\|\pi x_{H_a}\|\le \operatorname{osc} H_a\le C\|a\|_\infty .
$$
On any linear complement of $W$ the left side is an equivalent norm. Commutativity makes the map a homomorphism, so the estimates hold for differences. This proves the theorem.

In particular a rank deficit suffices even if every individual loop character is nonzero. Another test uses no heavy sets. If the diagonal vector $\mathbf1$ is outside $W$, the displaceable bump construction of Ostrover gives infinite diameter. Indeed for a bump $F$ of nonzero mean supported in a small displaced open set, let $y_s$ denote its lifted time-$s$ flow. By McDuff's (2.9) for the fundamental class, $c([M],y_s)=s\overline F+O(1)$ for all real $s$ in her convention, since removing the fixed small Morse displacer costs a bounded amount. By the product estimate
$$
 \nu(e_i)-c([M],y_{-s})\le c(e_i,y_s)\le \nu(e_i)+c([M],y_s).
$$
Taking positive integer $s$ and dividing by $s$ gives the same diagonal slope. Apply (2).

## Finite-scale width without finite generation

Even if the asymptotic tests vanish, put
$$
 B_e(x)=f_e(x)+f_e(x^{-1}).
$$

**Theorem.** For every $x\in\widetilde G$,
$$
 B_e(x)\le 2\|\pi x\|+2K_e+2(d-1)(K_e+\nu(e)+4D) \tag{3}
$$
when $D<\infty$. In particular, unbounded $B_e$ anywhere on the cover implies infinite Hofer diameter downstairs. It even suffices that the log sizes of the local Seidel elements minus their residue log sizes be unbounded above on loops.

To prove this, for every $\epsilon>0$ the group $Z$ is generated by loops of lifted length at most $2D+3\epsilon$. In fact subdivide a representative loop into pieces of Hofer length at most $\epsilon$. Connect the identity to every subdivision point by a path of length at most $D+\epsilon$, choosing constant paths at the ends. Traverse the connector, the next piece, and the reverse of the next connector. The resulting based loops concatenate to the original class by cancellation. Corners can be smoothed by reparametrization. Based concatenation gives the same group operation on the fundamental group as pointwise multiplication.

For each such short loop $z_j$ the multiplication operator $T_j$ of $eS(z_j)$ satisfies
$$
 b(T_j)-\ell_e(z_j)\le K_e+\nu(e)+2L(z_j)
 \le K_e+\nu(e)+4D+6\epsilon .
$$
This follows from the estimates on $f_e$ and $\mu_e$. By (1), **regardless of the number of short loops needed**, for every $z\in Z$ we get, upon letting $\epsilon$ decrease to zero,
$$
 f_e(z)-\ell_e(z)\le C_e,\qquad
 C_e=K_e+(d-1)(K_e+\nu(e)+4D).
$$
Here $\nu(e)\ge0$ by idempotence. Choose $y$ projecting to $\pi x$ with $L(y)$ arbitrarily close to $\|\pi x\|$, and write $x=zy$. Compare $f_e(x)$ to $f_e(z)$ and similarly for inverses. The two residue terms cancel, proving (3).

The same argument gives a uniform bound on $|f_e(x)-\mu_e(x)|$ of $C_e+2D$ under finite diameter, since $f_e\ge\mu_e$. Moreover $\mu_e$ must then be odd by (2) on powers, and its additive defect on arbitrary pairs is at most $4D$. Indeed remove a loop from each argument to leave representatives of length arbitrarily close to at most $D$. The defect is unchanged, and the three remaining terms are bounded by the lengths of the representatives and their product. Thus each local homogenization would be a homogeneous quasimorphism even without a field assumption on the factor.

The tests do not rule out full joint loop rank together with bounded local widths and vanishing inverse defects. No universal construction of the required heavy sets or large widths is supplied. The general diameter assertion remains unresolved here.
