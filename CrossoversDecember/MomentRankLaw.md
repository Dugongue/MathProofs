# Exact geometric rank and a uniform analytic rank law for squarefree moment tensors

Fix $d\ge2$ and independent variables $X_A$ indexed by nonempty subsets of $[d]$, each of degree one on the rows of $A$ and zero elsewhere. Take any polynomial $P$ of multidegree one in every row. At width $m$ substitute

$$
X_A\longmapsto M_A=\sum_{i=1}^m\prod_{a\in A}x_{ai}.
$$

The resulting $T_m=P(M)$ is a $d$-linear tensor. In this note assume that the coefficient of $X_{[d]}$ is zero. All statements allow arbitrary characteristic.

Put $q=d-1$. Write the polynomial uniquely as

$$
P=\sum_{J\subseteq[q]} X_{J\cup\{d\}}P_J .
$$

The coefficients $P_J$ involve only variables on the first $q$ rows. Let $\mathcal D$ be any family of nonempty subsets of $[q]$ containing all their variable indices and closed under taking nonempty subsets. Set $D=|\mathcal D|$ and define the fixed affine locus

$$
V=\{u\in\mathbb A^D : P_J(u)=0\text{ for every }J\}.
$$

This locus contains the origin by the assumption on $P$. Write $c$ for its geometric codimension.

**Theorem.** For $m\ge D+c$, the geometric rank of $T_m$ is exactly $c$. Over every finite field $\mathbb F_Q$ one has

$$
\left|\frac{\operatorname{bias}(T_m)}{|V(\mathbb F_Q)|/Q^D}-1\right|
\le 2Q^{2D}\big[1-(1-1/Q)^q\big]^m.
$$

In particular as $m\to\infty$, uniformly over finite fields and choices of the coefficients of $P$,

$$
\operatorname{arank}(T_m)=
D-\log_Q|V(\mathbb F_Q)|+O_d(\exp(-\eta_d m))
$$

for some $\eta_d>0$. The size and degree of the equations defining $V$ are independent of width. For rank conventions see [Kopparty, Moshkovitz and Zuiddam](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication) and [Ganz](https://hexagonmath.org/2612.04195).

## All fibres of the moment map

For $z_i\in k^q$ let $\phi(z_i)$ have coordinates $(z_i)_A=\prod_{a\in A}(z_i)_a$ for $A\in\mathcal D$. Work over the algebraic closure. Prescribing $\sum_i\phi(z_i)$ costs at least $\min(m,D)$ dimensions.

Indeed induct on the number of variables. The empty family is immediate. Separate the final coordinate and consider the list of monomials obtained from those containing that coordinate by dividing it out. Let $a$ be their evaluation rank on the remaining coordinates of the $m$ points. The equations involving the separated coordinates cost $a$ dimensions since they are linear of that rank. If $a$ equals the list length, induction on the remaining equations proves the bound. Otherwise choose $a$ pivot points. For any fixed pivots, each nonpivot point must lie on a nonzero linear combination of the listed monomials vanishing at the pivots. This costs at least $m-a$ dimensions, proving the estimate. There are finitely many rank strata and pivot choices.

For $m\ge D$ every fibre is nonempty and equidimensional of dimension $qm-D$. Indeed the zero fibre has exactly that dimension by the height theorem. Homogenize each prescribed equation using one extra variable, with its own degree. The resulting affine cone has dimension at least $qm+1-D$ since it contains the origin, whereas its intersection with the homogenizing hyperplane has dimension $qm-D$ from the zero fibre. Thus points exist outside that hyperplane. The dimension and purity claims follow from the fibre bound and the height theorem on every component.

## Contraction equations

For the first $q$ rows viewed as columns $z_i$, put $u=\sum_i\phi(z_i)$. The coefficient of the final row's coordinate $i$ is

$$
F_u(z_i),\qquad F_u(z)=\sum_{J\subseteq[q]} P_J(u)z_J.
$$

Thus the contraction zero locus contains the full inverse image of $V$. At $m\ge D$ this inverse image has dimension $qm-c$ by the constant fibre dimension and surjectivity just proved. Outside $V$ the polynomial $F_u$ is nonzero. Fixing $u$ and allowing all columns on its hypersurface costs at least $m$ dimensions, even if their moment equations are ignored. This part therefore has dimension at most $qm-m+D$. At $m\ge D+c$ the maximum of the two dimensions is $qm-c$, proving the geometric rank assertion.

## Point counts with uniform error

Every nonzero multiaffine polynomial on $\mathbb F_Q^q$ is nonzero on at least $(Q-1)^q$ points. Induct by writing it as a linear polynomial in an occurring variable. Each evaluation with nonzero leading coefficient contributes at least $Q-1$ nonzero values. A constant is immediate.

Write $\rho=1-(1-1/Q)^q$. For a fixed nontrivial additive character $\psi$ and any nonzero frequency $\lambda$, the polynomial $\lambda\cdot\phi(z)$ is nonconstant. Summing in one occurring variable gives

$$
\left|\mathbb E_z\psi(\lambda\cdot\phi(z))\right|
\le 1-(1-1/Q)^{q-1}\le\rho,
$$

by the preceding estimate for its leading coefficient. Fourier inversion for $m$ independent columns gives probability $Q^{-D}$ with absolute error at most $\rho^m$ at each prescribed moment vector. Hence the event $u\in V$ has probability $|V(\mathbb F_Q)|/Q^D$ with absolute error at most $|V(\mathbb F_Q)|\rho^m$.

For $u\notin V$ the probability that all $m$ independent columns lie on the hypersurface $F_u=0$ is at most $\rho^m$. Use a union bound over at most $Q^D$ possible values of $u$.

Bias is exactly the probability of zero contraction by orthogonality on the final row. The absolute error is at most $(|V(\mathbb F_Q)|+Q^D)\rho^m$. Since the origin lies in $V$, the relative error is at most $2Q^{2D}\rho^m$. This decays exponentially in $m$ uniformly in $Q$. For $Q\le 2q$ use $\rho\le1-2^{-q}$, and for $Q>2q$ use $\rho\le q/Q$ and $D\le2^q-1$. Taking negative base-$Q$ logarithms proves the stated analytic rank law.

## A small-characteristic application

In characteristic $p<d$ take

$$
P=\sum_{\pi}\prod_{A\in\pi}(-1)^{|A|-1}(|A|-1)!\,X_A,
$$

summing over set partitions of $[d]$ with block sizes at most $p$. Then $T_m$ is the rectangular permanent with coefficients one on injective index tuples and zero otherwise. Indeed for a given equality pattern the coefficient is the sum over its refinements. On each equality block this is the sum of the signs of all permutations by grouping cycles. It vanishes except on singletons. Larger blocks have zero coefficient in the field.

Thus for every fixed order and smaller prime characteristic the entire large-width geometric rank and the limiting analytic rank at each finite extension reduce to one explicit finite system in at most $\sum_{j=1}^p\binom qj$ variables. This applies without any condition on the residue class of $m$. $\square$

