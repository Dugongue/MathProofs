# An explicit integer point requiring large separating equations

Let $X_d$ be the complex determinant orbit closure from [the degree theorem](DetDegrees.md).

**Theorem.** For every sufficiently large $d$ there is a deterministic polynomial-time construction of a sparse integral form outside $X_d$ at which every equation of $X_d$ of degree below $\exp(c d^2)$ vanishes, for an absolute $c>0$. This holds also for the underlying polynomial of degree at most four in $2d+1$ variables against the size-$d$ border determinantal complexity locus. The latter input can be written densely in polynomial time. In both cases the nonzero coefficients can be taken to have polynomial bit length.

The argument uses [the Schubert intersection lemma](SchubertLines.md), with its row of 64 conditions. Put $k$ a positive multiple of 32, $h=k/2$, $w=k/32$, $U=\mathbb C[z]_{<2k}$ and $E_j(u)=\{p\in U: \operatorname{ord}_u p\ge j\}$. These polynomial spaces describe linear-algebra data only. The matrix variables in the determinant construction are separate.

Use the following subspaces on the first color side of the trilinear construction in Sections 1 and 3 of the degree theorem.

* A $k$-plane $P$ in $U$.
* For $1\le i\le64$, an $h$-plane $P_i$ in $U_i=E_{k-h+w}(i)$, required to be contained in $P$.
* A line $R$ in another copy of $U$, required to be contained in $P$, with every polynomial $p\in R$ satisfying
$$
        p^{(j)}(s)=0 \quad(0\le j<k-1),\qquad
        p^{(k-1)}(s)-\theta H(p)=0.
$$
Here $s,\theta\in\mathbb C$ and $H\in U^*$ are external parameters.

Implement each inclusion in $P$ by the bilinear evaluation test with the annihilator of $P$. Use the paired labels for every prescribed dimension. On the second color side the fixed subspaces in the primal labels are as follows.

1. Use $E_k(0)$ at $P$.
2. Use $E_{k+w}(i)$ at $P_i$.
3. Use the kernel of $p\mapsto p^{(k-1)}(0)$ at $R$.

On the dual labels take the corresponding annihilators of these fixed spaces. The Schubert lemma gives complementarity for the first two choices at every solution of the 64 conditions. Indeed the second fixed space has dimension $k-w$, exactly the codimension of $P_i$ in $U_i$, and its intersection with $P$ is zero. For the third choice we have complementarity at $s=0$ for every solution of the 64 conditions with $R=P\cap E_{k-1}(0)$. Since there are finitely many such $P$, the same holds for general $s$ and $R=P\cap E_{k-1}(s)$.

The construction therefore gives, for general $s,H$, exact determinants at the $N\ge \exp(\Omega(k^2))$ parameters of the Schubert lemma, by sufficiency in the degree theorem. At $s=\theta=0,H=0$ the first-color conditions alone are impossible. The border implication of the degree theorem rules out membership there. Since the trilinear coefficients are polynomial in $s,H,\theta$ and affine in $\theta$, the same holds for the constructed polynomial and its homogenization. The specialization argument of the Schubert lemma proves vanishing of all equations of degree below $N$ at this explicit outside point.

Only $O(k)$ label dimensions are used. There are 66 variable subspaces of dimension and ambient dimension at most $2k$, with dual labels. There are $O(k)$ linear and bilinear tests, each using a bounded number of fresh labels, including all tests for the fixed second-color subspaces. Order all labels and index their markers by successive positive integers. Choose the largest admissible $k$ fitting inside size $d$ and use extra pairs for the remaining capacity. This yields $k=\Omega(d)$.

For the explicit specialization use monomial bases in $U$, shifted monomial bases $(z-i)^j$ with $k-h+w\le j<2k$ in $U_i$, and dual bases throughout. All indicated subspaces fixed on the second color are coordinate subspaces. The tests use coordinate selections, inclusions with binomial expansions, derivatives up to order $k-1$, and the integer markers and their reciprocals. All entries have polynomial bit length and the construction uses only polynomially many such operations. Clearing denominators by a common scalar independent of the parameters preserves the argument, since both loci are cones and exact determinants permit row scaling. Homogenization to degree $d$ changes no coefficient. This proves the theorem.
