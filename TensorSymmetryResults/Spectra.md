# Spectra on prescribed form classes and on tensor orbits

The spectral law survives conditioning on a single congruence class, even one of exponentially small probability. In characteristic two the alternating class has a different limit. Every part of the limiting partition splits into two equal parts.

We use the joint estimates and stopped size-biased coupling in [the section on ranked factor degrees](../TensorOrbitCounts/TensorOrbits.md), together with the form counts of [Ganz, equations (29)–(35), (39), (54)–(56)](https://hexagonmath.org/2612.03146v1). The connection with the symplectic Lie algebra is also relevant to [Fulman, Guralnick and Stong (2026)](https://arxiv.org/abs/2611.22082), who enumerate adjoint orbits. Here probabilities are weighted by the number of matrices, and the Gram distribution need not be uniform.

### A uniform dichotomy

Let $K$ be the field of size $Q=q$ for symmetric forms or $Q=q^2$ for Hermitian forms. Take $A$ uniformly in **any one** congruence class of $N$ by $N$ forms of rank $r>0$. Form the polynomial

$$
p_A(x)=x^{-(N-r)}\det(xI_N-A).
$$

Extra zero roots are retained. Factor over $\mathbb F_q$ and rank the degrees, including multiplicities, divided by $r$. Put $\epsilon_q(r)=(1+\log r)(1+\log_q r)/r$. Let $Y$ have Poisson–Dirichlet law with parameter one, and write $\Delta Y=(Y_1/2,Y_1/2,Y_2/2,Y_2/2,\ldots)$.

**Claim.** The ranked sequence admits a coupling of mean $\ell^1$ error $O(\epsilon_q(r))$ with $Y$ for every ordinary quotient type. For an alternating quotient in the symmetric characteristic-two case the target is $\Delta Y$, with the same error. All constants are absolute. In the latter case $p_A$ is exactly a square.

**Reduction.** Write $A=M C M^*$ where $C$ represents the fixed nonsingular quotient and $M$ is uniform among full column rank $N$ by $r$ matrices. Transitivity gives uniformity. The rectangular determinant identity gives

$$
p_A(x)=\det(xI_r-CB),\qquad B=M^*M.
$$

Thus $CB$ is self-adjoint for the ambient form $J=C^{-1}$. The law of $B$ is uniform within each congruence orbit. Its density against uniform forms has bounded second moment by (39) of Ganz, since conditioning on full column rank increases any point probability by at most four. Hence we may retain ordinary orbits of $B$ with radical dimension $u\le r/8$ and $q^{\alpha(u)}\le t^{16}$ at cost $O(t^{-8})$ for any $2\le t\le r$, with $\alpha(u)=u(u+1)/2$ or $u^2$ in the symmetric or Hermitian case. The conditioned form $B$ and the ambient form $J$ play different roles.

For ordinary $J$ the joint estimate with short remainder applies unchanged. In odd characteristic the other determinant type of $J$ merely changes the complementary ambient type in each summand, with the same uniform normalized order bounds (29). Equations (54)–(55) concern $B$ independently of $J$. Taking $t=r$ gives the claim by the stopped coupling. We supply the alternating argument in detail.

### The symplectic calculation

Suppose $J$ is alternating and $q$ is even, and write $r=2m$. The matrix $T=J^{-1}B$ belongs to the symplectic Lie algebra. Every primary summand is nonsingular alternating by orthogonality. For an irreducible $h$ of degree $d$, the semisimple part on the $h$-summand defines scalar multiplication by $E=\mathbb F_{q^d}$. Indeed a sufficiently high power $T^{q^{kd}}$ restricts to this semisimple part, since the eigenvalues lie in $E$ and the nilpotent part vanishes under that power. These scalars are self-adjoint. By trace duality the form on that summand is the trace of an $E$-bilinear alternating form. Explicitly, define $L$ by

$$
\operatorname{Tr}_{E/\mathbb F_q}(aL(v,w))=J(av,w)\qquad(a\in E).
$$

Balancedness gives bilinearity over $E$, and $J(av,v)=0$ follows by moving a square root of $a$ across the pairing. Nonsingularity follows from that of $J$. In particular every primary multiplicity is even, proving the square assertion. Write $p_A=g^2$, with $g$ monic of degree $m$.

A simple occurrence in $g$ has a symplectic plane over $E$. After the scalar action is fixed the nilpotent part is any self-adjoint nilpotent on this plane. In symplectic coordinates these are matrices with rows $(a,b)$ and $(c,a)$ satisfying $a^2=bc$, hence exactly $q^{2d}$ choices. The scalar action with its form is unique up to isometry by the trace description, with centralizer $\operatorname{Sp}_2(E)$. For a prescribed set of distinct simple factors the primary decomposition is unique. Orbit counting therefore gives a weight per prescribed factor

$$
w_h=\frac{q^{2d}}{|\operatorname{Sp}_2(E)|}
=\frac{q^{-d}}{1-q^{-2d}}.
$$

More explicitly, count the labeled orthogonal decompositions by dividing the ambient group order by the orders on each block and the complement. The number of choices on a block equals its group order times $w_h$. Multiply by the number of complementary operators avoiding the factors and divide by $q^{r(r+1)/2}$. This leaves the product of weights, the avoidance probability and the ratio of normalized symplectic orders at $r$ and the remaining dimension $v$. That ratio is $1+O(q^{-v})$.

For avoidance, occurrence of $h$ of any multiplicity yields a minimal invariant $E$-line. It is totally isotropic by the same trace pairing. There are at most $4q^{d(v-d)-d(d-1)/2}$ isotropic $d$-spaces in a symplectic $v$-space by successive perpendicular choices and division by the number of bases. For a fixed one, preservation costs precisely this exponent in linear constraints on the uniform symmetric form. In fact the form must vanish between the space and its perpendicular. The restriction of the operator to the space is then a uniform endomorphism, since arbitrary images there are compatible with symmetry and extend by completing the symmetric form. The probability of characteristic polynomial $h$ on that space is at most $2q^{-d}$ by the companion orbit count. Thus avoidance fails with probability $O(q^{-d})$ per factor.

Set $t=m$ for $m\ge2$, $D=\max(256,\lceil2048\log_q t\rceil)$. Prescribe distinct factors of degrees $d_i\ge D$ leaving $v=2(m-\sum_i d_i)\ge4D$. On a retained orbit of $B$, the prescribed blocks are invertible, so all radical dimensions lie on the complement. For any fixed choices of the blocks, an ordinary complementary quotient gives the required ordinary total quotient. An alternating complementary quotient can contribute only an additional relative $O(q^{-(v-u)})$ by (54), whether or not the prescribed blocks are alternating. By (55) the ratio of the ordinary complement probability to the ambient orbit probability is $1+O(q^{-(v-u-1)/2})$. Restoring avoidance costs $O(t^{17}q^{-D})$ after division by the retained orbit probability. Since $u\le D/128$, this proves

$$
\Pr[\text{all prescribed factors are simple in }g\mid B\text{ orbit}]
=(1+O(t^{-100}))\prod_i q^{-d_i}.
$$

The stopped size-biased coupling now applies at degree $m$ to $g$. To recall the argument, the probability of a prefix of simple degrees at least $D$ leaving at least $2D$ is the product of reciprocals of the successive remaining degrees, up to relative $O(m^{-99})$. This follows by summing the displayed estimate over distinct irreducibles, multiplying by their size-biased selection probabilities and using the irreducible count before (37) of Ganz. Coupling each draw with a uniform integer between one and the remaining mass until the first cutoff costs $O(m^{-98})$ in mismatch probability. The expected mass left just before that cutoff is at most $3D\sum_{i=1}^m 1/i$, by the conditional cutoff bound $3D/s$ at remaining mass $s$ and the expected number of draws $\sum_{i=1}^m1/i$. Rounding independent uniform stick fractions upwards costs at most twice the number of draws in total absolute unnormalized error by telescoping the remainder discrepancy. Sorting contracts the distance. Dividing by $m$ proves the claimed bound since duplicating each part at half size preserves $\ell^1$ distance. Bounded degrees are covered by enlarging the constant.

### Joint law with stabilizer size

Take the tensor flattening $F:K^N\to K^c$, $N=ab$, and put $A=F^*F$, $n=\min(N,c)$. Let $P$ rank the factor degrees of $x^{-(N-n)}\det(xI_N-A)$ divided by $n$. Use the notation $S(W)$ for the pointwise stabilizer order, and $H$ for the stabilizer modulo scalar triples. Assume the exponential orbit comparison across the transition proved in the orbit-count section. In its range $c\ge N-\delta\sqrt N$ we have both for uniform tensors and for uniform tensor orbits

$$
\sup_{|f|\le1,\ \operatorname{Lip}(g)\le1,\ |g|\le1}
\left|\mathbb E[f(|H|)g(P)]-\mathbb E[f(|H|)]\mathbb E[g(Y)]\right|
=O(\epsilon_q(n)).
$$

Here $g$ is Lipschitz for $\ell^1$, and $f$ can be any bounded function on positive integers. This includes rigidity events and arbitrary stabilizer size thresholds, even when the orders grow without bound.

**Proof.** The comparison permits replacing $|H|$ by $S(W)$ and sampling a uniform tensor with weight one or $S(W)$ respectively, at exponentially small cost for bounded joint statistics. Given the image $I=\operatorname{im}F$, the weight is constant and $F$ is uniform among surjections onto $I$. Right multiplication by invertible matrices preserves this law, so $A$ is uniform on its congruence class. Its rank $r$ is the dimension of $I$ less its radical dimension. The preceding dichotomy applies conditionally, with $S(W)$ fixed.

We detail why $n-r$ has bounded mean and alternating quotients have exponentially small probability. Let $E=K^c$ except in even symmetric type where $E=e^\perp$, $e$ the all-ones vector. Write $h=\dim E$, $k=h-N$, $d=\dim W$, $W=I^\perp\cap E$, $j=d-\max(k,0)$. Under either sampling law $j$ has bounded mean and a tail $O(Q^{-\gamma l^2})$ for $j\ge l$ with an absolute $\gamma>0$. Indeed the rank formula gives mass $O(Q^{-d(d-k)})$, and weighting multiplies this by at most a constant times $q^{f_0(d)-f_0(\max(k,0))}$ where $f_0(d)$ is $d(d-1)/2,d(d+1)/2,d^2$ in odd symmetric, even symmetric and Hermitian type. The bound follows by expansion. At fixed $d$ the weighted law of $W$ has bounded density relative to uniform $d$-spaces in $E$, by the same normalized order estimates.

For a uniform $d$-space in $E$, the expected radical dimension is bounded absolutely. The ambient radical contributes at most one dimension. Each vector outside it has membership probability $O(Q^{d-h})$, and given membership its orthogonality to the remaining basis costs $O(Q^{-(d-1)})$ by the subspace count in a hyperplane. Thus the expected number of radical vectors outside the ambient radical is $O(Q)$, and Jensen's inequality for $\log_Q$ gives the dimension bound. Since $W$ has codimension at most one in $I^\perp$, its radical dimension changes by at most one upon extension. The radicals of $I$ and $I^\perp$ coincide, and $n-\dim I\le j+1$. This proves the bounded mean.

In even symmetric type the alternating case requires $e\in I^\perp$. Conditional on $d$ and $\dim I^\perp$, the unweighted space $I^\perp$ is uniform subject to that intersection dimension with $E$. If $e\in E$, membership costs $O(Q^{d-h})$ by uniformity of $W$. Otherwise membership is impossible unless there is an extra line outside $E$ modulo $W$. That line is uniform among $Q^{h-d}$ possibilities, exactly one of which gives membership. The weight at fixed $d$ changes these bounds by at most an absolute factor. As $h-d=\min(h,N)-j$, the claimed exponential bound follows.

Finally $r<n/2$ has probability $O(1/n)$ by the mean estimate. For $r\ge n/2$, restoring $n-r$ linear zero factors and changing the denominator from $r$ to $n$ costs at most $2(n-r)/n$ in $\ell^1$. Averaging the conditional couplings proves the joint bound. No division by the probability of a rare stabilizer event is used.## Transferring the spectral law through every format

Use [the all-order estimate](AllOrders.md) with $N$ the product of the dimensions except one marked largest slot and $n=\min(N,c)$. For the labeled action the proof just given now applies for **all** $c$ and arbitrary order. The bounds on $j$, on the rank defect and on alternating probability used there require no lower bound on $c-N$. Only the comparison of sampling laws had a range restriction, now removed. Its error is $O(Q^{-\eta N})$, absorbed by $\epsilon_q(n)$. The same conclusion holds for any allowed permutation group if one samples a uniform representative after sampling an orbit. This last convention matters if the marked slot can move. The resulting statement is asymptotic as $n$ grows, with no claim of convergence for bounded $n$.

In fact the proof allows $f$ to be any bounded statistic of the image subspace itself, or jointly of that subspace and stabilizer size, under the representative convention. Conditional on the image the factor-degree coupling is unchanged, and all replacements cost only the total variation error plus the exceptional probability. This is a bounded-test estimate, not a uniform relative bound after division by a rare-event probability.
