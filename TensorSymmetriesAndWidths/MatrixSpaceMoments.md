# Stabilizer moments of random matrix spaces across the width range

*Research note with informal proofs*

Fix a finite field of order $q$, write $N=n^2$, and choose a uniform $m$-dimensional subspace $W\subset M_n(\mathbb F_q)$. Let $S$ be the size of its stabilizer under $X\mapsto AXB^{-1}$ divided by $(q-1)^2$. Put $k=\min(m,N-m)$ and

$$
 B=\frac{k(N-k)}{2N}.
$$

**Theorem.** Uniformly for $3\le k\le N/2$, for each fixed $0<\epsilon<1$ and all real $0\le b\le(1-\epsilon)B$,

$$
 0\le\mathbb E S^b-1\le q^{-\Omega_\epsilon(kn)}.
$$

The same estimate for $b=1$ holds throughout the range. Thus both the fraction with extra symmetries and the relative error in the orbit count obtained by dividing the number of subspaces by the effective group order are exponentially small. For $k=o(N)$ and $b\ge(1+\epsilon)B$ we have $\mathbb E S^b\ge q^{\Omega_\epsilon(kN)}$. At the midpoint we prove concentration below $(1-\epsilon)N/8$ and divergence above $(1+\epsilon)N/7$. The interval between these two midpoint constants remains open here.

These statements concern the number of symmetries and do not bound the time to find a transformation. Width duality here uses elementary finite-field annihilators. For a related geometric framework see [Derksen, Makam and Walter, §3](https://arxiv.org/pdf/2011.03849#page=10).

## 1. Invariant subspaces of one operator

Orthogonal complementation under the entrywise dot product replaces a pair of transformations by their inverse transposes, so it suffices to take $m=k$. Let $L$ be any invertible operator on an $N$-space with largest geometric eigenspace of codimension $s$. We claim

$$
 \Pr(LW=W)\le q^{-k(N-k)s/N+O(k)}. \tag{1}
$$

Represent $W$ by the columns of an injective map $F$ from a $k$-space. There are at least $c_q q^{Nk}$ such maps, with $c_q=\prod_{j\ge1}(1-q^{-j})>0$. Invariance gives $LF=FJ$. Over the algebraic closure let $x_{\lambda,j}$ and $y_{\lambda,j}$ count Jordan blocks of length at least $j$ for $L,J$ respectively. An injection requires $y\le x$ coordinatewise. Indeed the block count is the dimension of the kernel of the shifted operator intersected with the image of its $(j-1)$st power, and the injection preserves this inclusion.

There are at most $2^k q^k$ rational canonical forms of $J$ by listing degrees and monic polynomials. Each class has size at most $q^{k^2-\sum y_i^2+k}$, using a single index for the block counts. To see this, the matrix centralizer has dimension $\sum y_i^2$ by the rule that two blocks contribute the smaller size at equal eigenvalue and zero otherwise. Its units have fraction at least $q^{-k}$. The determinant restricted to its coordinates is nonzero at identity. Reduce by $t^q=t$ and induct on the leading coefficient in the last variable, using $q-j\ge q^{1-j}$ choices for last degree $j$. The same block rule gives $\dim\{F:LF=FJ\}=x\cdot y$.

Consequently the loss in the exponent before the $O(k)$ allowance is at least

$$
 k(N-k)-y\cdot(x-y).
$$

Set $u=y/k$ and $v=(x-y)/(N-k)$. Both are probability vectors. We have $u\cdot v\le\max_i x_i/N$. Indeed one of $\|u\|^2,\|v\|^2$ is at least $u\cdot v$. Take the dot product of that vector with $x/N$, a convex combination of $u,v$. It is at least $u\cdot v$ and at most the largest coordinate. Since $\max x_i=N-s$, this proves (1).

## 2. Charging the moment to ordered group elements

For an ambient pair let $D=2n^2-c(A)-c(B)$, with $c$ the matrix centralizer dimension. The largest eigenspace of $X\mapsto AXB^{-1}$ has dimension at most $\sqrt{c(A)c(B)}\le N-D/2$ by the block rule and Cauchy–Schwarz applied to $AX=\lambda XB$. Thus (1) gives probability at most $q^{-BD+O(k)}$.

We need the following uniform count of effective group elements with $D\le D_0$ for thresholds containing at least one nonscalar pair,

$$
 \#\{g:D(g)\le D_0\}\le q^{(1+o(1))D_0}.
$$

For $D_0\ge n^{3/2}$ the class calculation in §1 gives $q^{D_0+O(n)}$. Otherwise for each component let $r$ be its largest eigenspace codimension. The sum of squared block counts is at most $n(n-r)$, so each $r\le D_0/n<\sqrt n$. Its dominant eigenvalue is rational by Frobenius and uniqueness. Also $c\le(n-r)^2+r^2$ by concentrating all remaining counts. Hence $D\ge 2(n-\sqrt n)(r_A+r_B)$. Factor each difference from its dominant scalar through its rank. There are at most $q^{2+2n(r_A+r_B)}$ choices at given ranks. Summing polynomially many rank pairs proves the assertion as every positive $D$ is at least $n$.

Order the quotient group by nondecreasing $D$, with identity first, and give an element its one-based index $I(g)$. For $b\ge1$,

$$
 S^b-1\le b\sum_{1\ne g\text{ stabilizes } W} I(g)^{b-1}.
$$

Indeed the $j$th stabilizing element has index at least $j$, and $j^b-(j-1)^b\le b j^{b-1}$. This ordering avoids spending an additional power of the group count on a union bound. Taking expectations and grouping by positive $D$ gives

$$
 \mathbb E S^b-1\le b\sum_{D\ge n}^{2N} q^{-BD+b(1+o(1))D+O(k)} .
$$

Since $B\ge k/4$ and $D\ge n$, this proves the upper bound in the stated range. For $k\ge3$, $B\ge 3(1-3/N)/2$ by monotonicity, so $b=1$ is covered with a fixed margin for large $n$. Smaller nonnegative powers follow by monotonicity. Markov applied to $S-1$ gives the probability assertion. Orbit-stabilizer gives the count assertion.

## 3. Subspaces with many symmetries

A particular $k$-space has probability at least $c_q q^{-k(N-k)}$ by the Gaussian binomial product. Set $r=\lceil\sqrt k\rceil$ and choose one $k$-space inside an $r$ by $r$ corner. Both ambient actions in the tensor product description can fix the chosen coordinate $r$-spaces pointwise. Each admits $q^{n(n-r)}\prod_{j=1}^{n-r}(1-q^{-j})$ extensions. Thus

$$
 \log_q\mathbb E S^b\ge -k(N-k)+b(2N-2nr-O_q(1))-O_q(1).
$$

This proves the lower bound when $k=o(N)$.

For dense widths write $k=an+t$, $0\le t<n$. Take a flag $U_a\subset U_{a+1}$ of indicated dimensions in the first space and a $t$-space $V_t$ in the second. The sum

$$
 U_a\otimes\mathbb F_q^n + U_{a+1}\otimes V_t
$$

is preserved by the flag and subspace stabilizers. The cost $t(n-t)$ of preserving $V_t$ can be large. In the midpoint case instead take $k=\lfloor N/2\rfloor$. For even $n$ we have $t=0$ and the first subspace stabilizer costs $N/4$ in the exponent. For odd $n$ use the following modification, which also handles every dense width.

Start with $a'=\max(0,a-1)$ full rows for $a\ge1$. The remainder $k-a'n<2n$ fits in an $r'\times r'$ block for $r'=\lceil\sqrt{2n}\rceil$ using rows disjoint from the first $a'$ for sufficiently large $n$. Choose any subspace of the required remaining dimension there. Preserve the full-row subspace in the first factor, and fix the new coordinate blocks pointwise in both factors. The former condition costs $a'(n-a')+O_q(1)$ in the exponent by the Gaussian binomial count. The latter costs at most $2nr'$ more by counting images of ordered tuples. At $k=\lfloor N/2\rfloor$ this leaves log stabilizer at least $7N/4-O(n^{3/2})$, whereas specifying the space costs $N^2/4+O(1)$. This proves the stated midpoint divergence. More generally if $k/N\to\rho\in(0,1/2]$, the same example forces divergence above any fixed multiple of $N$ strictly greater than $\rho(1-\rho)/(2-\rho(1-\rho))$.

## 4. Changing the sampling law for complete listing

Let $F$ be any exact deterministic algorithm listing all ambient equivalences of two matrix spaces. Write $H_F(W)$ for its maximum time over all presentations of the source in its orbit and every target of the given width. For each fixed $0<\epsilon<1$ there is an exact algorithm $J$ using polynomial additional space such that, for all sufficiently large $k$ and $n$ depending on $\epsilon,q$,

$$
 \frac{\mathbb E[S^b H_J]}{\mathbb E S^b}
 \le O(\mathbb E H_F)+q^{-\Omega_\epsilon(kn)}
 \qquad (0\le b\le(1-\epsilon)B).
$$

In particular $b=1$ gives a uniform equivalence class by orbit-stabilizer. A starting bound with any specified time exponent transfers with the same exponent. This includes width $\lfloor n^2/2\rfloor$. The claim imposes no efficiency requirement on sampling the weighted law.

Choose an integer $u>2/\epsilon$ and $r=5u$. Use an auxiliary algorithm working on the smaller width by orthogonal complementation, translating ambient answers by inverse transpose when necessary. For an ordered basis of the smaller source space let $A_1,\ldots,A_r$ be its first $r$ matrices and put

$$
 Z=|\{(P,Q):PA_i=A_i Q,\ 1\le i\le r\}|,
$$

including singular pairs. Under a uniform space with a uniform ordered basis, $\mathbb E Z^u=O_{q,u}(1)$. The first $r$ matrices are uniform independent entries conditioned on linear independence, an event of probability bounded below. Before conditioning expand the moment into $u$ pairs. If $a$ is the maximum eigenspace codimension among the $2u$ matrices, at most $(a+1)^{2u}q^{2u+4una}$ choices occur by rank factorization for $a<n/2$ and trivial counting otherwise. An attaining pair imposes at least $na$ equations per random matrix, by triangularizing the opposite side and solving successively by columns or transposing first. Summing with factor $q^{-rna}$ proves the assertion.

Minimize this endomorphism count over independent ordered $r$-tuples of source matrices. This minimum is unchanged by ambient transformations since the two endomorphism coordinates change by conjugation. For each possible ordered independent target image tuple $B_i$, solve $P A_i=B_i Q$ for the chosen minimizing tuple. Skip spaces whose dimension differs from the minimizing dimension, since any invertible solution identifies the two spaces by componentwise left multiplication. Enumerate retained solutions, testing invertibility and equality of the transformed entire space to the target. Every valid pair determines its target tuple uniquely. This is a polynomial-space algorithm with maximum cost $H_C\le q^{rk} Z\operatorname{poly}(n)$ even with $Z$ evaluated in the original random basis. Both tuple scans have at most $q^{rk}$ iterations and occur sequentially.

Race $F$ against this auxiliary procedure including all preliminary work, suppress output, then replay the first to finish. This costs a constant times the smaller time in a fixed multitape model. Charge $F$ on $S=1$. On the complement, Hölder with exponents $u,u/(u-1)$ bounds the weighted cost by

$$
 O(q^{rk}\operatorname{poly}(n))
 \left(\mathbb E[S^{bu/(u-1)}\mathbf1_{S>1}]\right)^{1-1/u}.
$$

The moment order is at most $(1-\epsilon/2)B$. The parenthesis is exponentially small by the theorem and the probability bound. This absorbs $q^{rk}$ and proves the assertion. No random choices are made by the listing algorithm.
