# Deterministic constant-factor search for a dense sublattice

**Theorem.** Let $D$ be a nonzero lattice of rank $n$ specified by a rational Gram matrix of binary length $L$. Define

$$
\operatorname{nd}(N)=(\det N)^{1/\operatorname{rank}N},\qquad
\tau(D)=\min_{0\ne N\subseteq D}\operatorname{nd}(N),
$$

where determinants are covolumes in the corresponding spans. A deterministic algorithm finds a nonzero primitive sublattice $N\subseteq D$ with

$$
\operatorname{nd}(N)\le C\,\tau(D)
$$

in $2^{O(n)}\operatorname{poly}(L)$ bit operations for an absolute constant $C$. The rank of $N$ is chosen by the algorithm.

[Dadush](https://doi.org/10.1145/3313276.3316397) gave a randomized single-exponential search with logarithmic approximation. [Letwin, Reis and Rothvoss, Appendix A](https://hexagonmath.org/2612.01564v1) gave a randomized constant-factor search based on a continuous torus integral. We adapt their descent by replacing the integral with a fixed grid of **two-torsion points** and replacing index-two steps with **index-three steps**. These choices work together because odd-index inclusions preserve all two-torsion classes. A separate argument is needed to show that a dense subspace preserves the discrete objective exactly.

## 1. A finite objective

Write $M=D^*$, the dual in the span of $D$, and use the torus $X= \operatorname{span}(M)/M$. For a positive semidefinite form $Q$ of trace one put

$$
d_Q(x)^2=\inf_{v\in M}(x-v)^{\mathsf T}Q(x-v),\qquad
F(D)=\sup_Q\int_X d_Q(x)^2\,dx,
$$

with Haar probability measure. Our finite objective is

$$
g_D(Q)=2^{-n}\sum_{x\in (\frac12 M)/M}d_Q(x)^2,\qquad
G(D)=\sup_Q g_D(Q).
$$

We use the geometric estimate

$$
c_0/\tau(D)^2\le F(D)\le C_0/\tau(D)^2
$$

from the lemma on the range of an optimal form in [Letwin, Reis and Rothvoss, Appendix A.1](https://hexagonmath.org/2612.01564v1). In detail, their optimizer has a nonzero range supporting a sublattice with normalized determinant at most an absolute constant times $1/\sqrt{F(D)}$, giving the upper bound. The lower bound follows there by testing the normalized projector on a minimizing span. This geometric estimate is the only input about the continuous objective needed below.

For every trace-one $Q$ the triangle inequality on the torus and Minkowski's integral inequality give

$$
\sup_x d_Q(x)^2\le 4\int_X d_Q(y)^2\,dy.
$$

Indeed $d_Q(x)\le d_Q(y)+d_Q(x-y)$ and both summands have the same second moment for uniform $y$. Conversely, for positive definite $Q$ choose $Y$ uniform on its Voronoi cell for $M$, and $Z$ independent and uniform on the two-torsion grid. The class of $Z+Y/2$ is Haar uniform, because halving the cell and translating by the grid tiles the torus up to null sets. Thus

$$
\left(\int_X d_Q^2\right)^{1/2}
\le\sqrt{g_D(Q)}+\tfrac12\left(\int_X d_Q^2\right)^{1/2}.
$$

Positive definite forms suffice for both suprema, by mixing any test form with a vanishing amount of $I/n$, which retains at least the complementary fraction of its value. Hence

$$
\tfrac14 F(D)\le G(D)\le 4 F(D). \tag{1}
$$

## 2. Preserving the exact finite value

For a primitive sublattice $N\subset D$ write $U=\operatorname{span}N$ and $D/N=P_{U^\perp}D$. Then

$$
P_U M=N^*,\qquad M\cap U^\perp=(D/N)^*.
$$

Completing a primitive basis gives these identities. Projection sends the uniform two-torsion grid onto the uniform two-torsion grid of $N^*$, by surjectivity of the induced homomorphism. Extending a test form by zero therefore gives $G(N)\le G(D)$ for nonzero $N$.

If $D'\subseteq D$ has finite **odd** index, then $G(D')\le G(D)$. Indeed $M\subseteq (D')^*$ has odd index and the map on two-torsion grids is bijective. Its kernel is trivial because the quotient of the lattices has odd order, and both grids have the same cardinality. Distances can only decrease on passing to the larger dual lattice.

**Preservation lemma.** There is a nonzero primitive sublattice $N\subseteq D$ such that

$$
G(N)=G(D),\qquad
\operatorname{nd}(N)\le K/\sqrt{G(D)}
$$

for an absolute $K$.

**Proof.** Take $K>2\sqrt{C_0}$ and set $a=K/\sqrt{G(D)}$. Among primitive sublattices, including zero with determinant one, maximize

$$
a^{\operatorname{rank}N}/\det N.
$$

The maximum exists by discreteness of exterior powers. By (1) we have $a>\tau(D)$, so the maximizing $N$ is nonzero and has normalized determinant at most $a$. If $N=D$ the claim follows. Otherwise $\tau(D/N)\ge a$ since lifting any denser primitive sublattice in the quotient and adjoining $N$ would increase the objective, by multiplication of covolumes.

For positive definite $Q$, split orthogonally along $U\oplus U^\perp$ and write

$$
Q=\begin{pmatrix}A&B\\ B^{\mathsf T}&C\end{pmatrix},
\qquad S=A-BC^{-1}B^{\mathsf T}.
$$

Given a torus point, first choose a projected lattice point minimizing the $S$-distance on $U$ and lift it to $M$. If the resulting residual is $(y,z)$, complete the square to obtain

$$
y^{\mathsf T}S y+
(z+C^{-1}B^{\mathsf T}y)^{\mathsf T} C (z+C^{-1}B^{\mathsf T}y).
$$

We may still subtract any vector of $M\cap U^\perp$ from the second coordinate. The squared covering radius for its $C$-metric is at most $4 F(D/N)\operatorname{tr}C$ by the torus triangle inequality. Averaging over the entire grid now gives

$$
g_D(Q)
\le G(N)\operatorname{tr}S
+4F(D/N)\operatorname{tr}C.
$$

Here $\operatorname{tr}S+\operatorname{tr}C\le1$ and $4F(D/N)\le4C_0/a^2<G(D)$. Taking suprema shows $G(D)\le\max\{G(N),4F(D/N)\}$, forcing equality with $G(N)$. This proves the lemma.

In particular, if $D$ itself is too sparse to be the preserving lattice, there is an index-three sublattice with exactly the same value. Indeed the primitive proper $N$ lies in the kernel of some nonzero functional on $D/3D$, and it stays primitive there. The two monotonicity statements give equality.

## 3. Deterministic evaluation

For any rational $0<\varepsilon<1/2$ one can estimate $G(D)$ within factors $1\pm\varepsilon$ in deterministic time $2^{O(n)}\operatorname{poly}(L,1/\varepsilon)$. Here are the details, adapting the concave optimization in Appendix A.2 of the cited preprint to the full grid.

Set $b=\varepsilon/4$ and restrict to trace-one forms $Q\succeq b I/n$. Mixing with $I/n$ loses at most a fraction $b$ of the optimum. The function $g_D$ is concave since each summand is an infimum of linear forms. At a rational query compute a minimizing residual for every grid point by [deterministic Euclidean closest vector](https://doi.org/10.1137/100811970). The mean of their outer products is a supergradient, including at ties. Thus one obtains exact cuts for superlevel sets. All $2^n$ terms can be evaluated within the required time. Their coordinates have a common denominator two in the chosen dual basis. The regularization bounds residual lengths by $\sqrt{n/b}$ times the diameter of a fundamental parallelepiped, giving polynomial bit bounds for the cuts.

In a rational basis with Gram matrix $H$, use matrix coordinates $Q$ with $\operatorname{tr}(H^{-1}Q)=1$ and $Q\succeq bH/n$. Symmetric elimination separates the latter constraint. The domain has relative inner radius at least $(1-b)\lambda_{\min}(H)/(2n)$ about $H/n$ and outer radius at most $\operatorname{tr}H$ about zero in Frobenius norm. A rational lower bound of polynomial bit length follows from the determinant and trace. The metric of each rational positive definite query can be implemented in Euclidean space by rational $LDL^{\mathsf T}$ and expressing the diagonal entries as sums of rational squares by binary expansion after clearing square denominators. The lattice rank stays $n$.

Let $v=g_D(I/n)>0$. The restricted maximum $V$ lies in $[v,nv]$. Shrinking the domain toward a maximizer by a factor $b/(2n)$ leaves values at least $V-bv/2$ by concavity and nonnegativity. Consequently each test threshold at most $V-bv/2$ has a superlevel set containing a relative ball of known inverse radius of polynomial bit length. Deterministic ellipsoid feasibility at thresholds on a mesh of spacing $bv/2$ from $v$ through $nv$ therefore recovers a feasible value at least $V-bv$. Keep $v$ as a baseline, and handle rank one directly. Combined with regularization this proves the asserted accuracy.

## 4. Finding a preserving span approximately

We give the rank descent to track carefully the odd-index requirement at every saturation. Scale the input lattice $D_0$ so its Gram entries are integral, which makes every positive-rank sublattice determinant and nonzero vector length at least one. Put $G_0=G(D_0)$. Call a lattice good if its normalized determinant is at most $\sqrt2 K/\sqrt{G_0}$. Choose an integer $H_0$ above this threshold, using (1) and a sufficiently large absolute multiple of one plus the largest input basis length, since $\tau(D_0)$ is no larger than that length.

By Minkowski's second theorem every good lattice inside $D_0$ is spanned over the reals by vectors of length at most

$$
T=(2nH_0)^n .
$$

Indeed for rank $k$ the product of successive minima is at most $2^k H_0^k/\operatorname{vol}(B_2^k)\le(\sqrt k H_0)^k$, and each minimum is at least one. Define

$$
D_{\max}=(2^{n+2}T)^n,\qquad
J=n(2+\lceil\log_2 D_{\max}\rceil),\qquad
\varepsilon=1/(10(J+1)).
$$

Start with the whole span of $D_0$. While the current span $W$ is nonzero, do the following.

1. Record $L_W=D_0\cap W$ and initialize $D=L_W$.
2. While $\det D\le D_{\max}$, estimate $G$ on every index-three sublattice of $D$ and replace $D$ by one with the largest estimate. Enumerate kernels of nonzero functionals on $D/3D$.
3. Compute a size-reduced LLL basis of $D$ with parameter $3/4$. Keep the prefix ending at the last Gram–Schmidt length at most $T$, using the empty prefix if none exists. Replace $W$ by the span of this prefix.

Return the recorded lattice of least normalized determinant, undoing the initial scaling.

Each index step triples the determinant. At step 3 the last Gram–Schmidt length exceeds $T$ since consecutive lengths decrease by at most a factor $\sqrt 2$ and the geometric mean exceeds $2^{n+2}T$. Hence rank drops. The prefix contains in its span every lattice vector of $D$ of length at most $T$, by considering the last nonzero coefficient of that vector. There are at most $J$ index steps in total.

Suppose no good lattice has yet been recorded and $G(D)\ge G_0/2$. The preservation lemma gives a good primitive $N\subseteq D$ with $G(N)=G(D)$. It must be proper, because otherwise the recorded saturation of $D$ in $D_0$ would be good. At an index step some kernel thus preserves the value, so the chosen kernel retains a factor at least $(1-\varepsilon)/(1+\varepsilon)$.

At a rank drop the prefix contains the span of $N$ by the length bound. Write $\bar N=D_0\cap\operatorname{span}N$. Because $N$ is primitive in $D$, the quotient $\bar N/N$ injects into $L_W/D$, where $W$ denotes the span before the rank drop. Its order is therefore a power of three. Odd-index monotonicity gives $G(\bar N)\ge G(N)$, and primitive monotonicity gives at least this value for the next recorded lattice. The new span cannot be zero while this argument applies.

Finally $((1-\varepsilon)/(1+\varepsilon))^J>1/2$. Induction therefore maintains the required bound until a good lattice is recorded, which must happen by rank descent. Its normalized determinant is at most a constant times $\tau(D_0)$ by (1).

All thresholds have polynomial bit length. Within a phase Hermite bases relative to $L_W$ have entries bounded by the index, a power of three of polynomial bit length. At a rank drop the retained prefix has basis lengths at most $2^{O(n)}T$ by the backward Gram–Schmidt inequalities and size reduction. In input coordinates these vectors have polynomial bit length by the inverse Gram bound. Recompute each saturation by integer normal forms. The number of kernels per step is at most $3^n-1$, each evaluated deterministically in single-exponential time. This proves the theorem.

The construction derandomizes the dense-sublattice search in the cited preprint. Its separate moment estimates for convex bodies still involve randomness.
