# A spectral decision procedure for approximate forward rules on free groups

Let $F:A^d\to A$ be any finite deterministic rule, $d\ge1$. On the free group with generators $s_1,\ldots,s_d$ assign independent uniform $[0,1]$ labels. A factor is a measurable equivariant assignment of states $X_g\in A$ from these labels, using the same translated function everywhere. Use right multiplication for forward neighbours. Its error is

$$
\Pr[X_e\ne F(X_{s_1},\ldots,X_{s_d})].
$$

Call a probability law $p$ attainable if there are factors of error tending to zero whose one-site distributions tend to $p$. The factors may use the whole group.

## The test

Write $S=\operatorname{supp}p$. First require that $F$ of $d$ independent samples from $p$ again has law $p$. In particular $F(S^d)\subseteq S$.

Index a nonnegative matrix $M$ by unordered pairs of distinct elements of $S$. For column $\{a,b\}$ and each position $i$, fill all other positions independently from $p$, using the same fillers in two evaluations. Put $a$ and $b$ respectively at $i$. Add the distribution of the unordered pair of outputs to the column, omitting coincidences. Sum over all $i$.

**Theorem.** The law $p$ is attainable exactly when the first requirement holds and the spectral radius of $M$ is at most one. The empty matrix has radius zero. In that case finite rules using only forward descendants suffice, with marginal exactly $p$. It is decidable from the table whether the infimum error is zero, and whether this is possible with a nonconstant limiting law.

## Why approximate factors force a chain of couplings

For any finite-valued factor $Y$ with marginal $q$ and joint law $\nu$ on the root and its $d$ children,

$$
H(\nu)\ge d H(q).
$$

Here is a counting proof with natural logarithms. On $N$ vertices use independent uniform permutations as generators. For prescribed empirical star frequencies $\nu$ with matching marginals $q$, the expected number of state assignments with these frequencies is

$$
\frac{N!}{\prod_z(N\nu_z)!}
\left(\frac{\prod_a(Nq_a)!}{N!}\right)^d .
$$

Indeed assign the stars first, then match each requested child column to the root column by permutation. Stirling's formula and the polynomial number of types exclude a fixed negative entropy gap with probability tending to one. Yet any neighbourhood of the factor law occurs with probability tending to one. Approximate the factor in probability by a fixed finite-radius function, controlling the star by a union bound. At a uniform vertex a fixed-radius permutation neighbourhood is a tree with probability tending to one, by exposing finitely many permutation entries and bounding each unforced collision probability by $O(1/N)$. Thus the bad fraction tends to zero in probability. Applying the finite function to independent labels gives the desired star means at good vertices and conditional variance $O(1/N)$ for empirical frequencies since only boundedly many label neighbourhoods overlap each given one. This proves the inequality by continuity.

Apply it along a sequence of approximate factors. In any limiting star the parent is determined, so the children have entropy at least the sum of their marginal entropies. Equality forces independence. This proves the first requirement.

For each factor use a second copy of the input, independently at each site retaining the first label with probability $t$ and otherwise refreshing it. Let $P(t)$ be the joint probability matrix of the two root states. This is continuous and nondecreasing in positive semidefinite order from $qq^\top$ to $\operatorname{diag}(q)$, here with $q$ the current marginal. Indeed for any real test function of the state the corresponding quadratic form is the expected square of its conditional mean given the retained coordinates and their labels. Nest the retained sets to obtain monotonicity, and approximate by cylinder functions uniformly in coupling error to obtain continuity.

Reparametrize by linear interpolation of the endpoint traces. This gives equi-Lipschitz paths on $[0,1]$ since a positive semidefinite increment has norm bounded by its trace, and constant trace forces a constant matrix. Take a uniformly convergent subsequence. The limit $P_u$ runs from $J=pp^\top$ to $D=\operatorname{diag}(p)$. Write $R(P)$ for the joint output law from $d$ independent input pairs of law $P$, applying $F$ on both sides. For every $u$ we have

$$
R(P_u)=P_u.
$$

Indeed apply the same entropy argument to the pair factor at the corresponding noise level in each instance. Its error under the paired rule is at most twice the original error. Thus along any converging star subsequence the child pairs are independent.

## Resetting and instability

Fix $0<\delta<1$. Iterate $B(P)=\delta D+(1-\delta)R(P)$ from $J$. The matrices increase to a fixed point $Q\le D$. Indeed $R$ preserves positive semidefinite order on positive semidefinite couplings, since it is a compression of the tensor power by the matrix of the deterministic function, and tensor powers preserve this order by telescoping. Also $R(J)=J$, $R(D)=D$ and $J\le D$ by variance. Bounded monotone convergence follows by testing quadratic forms.

The path forces $Q=D$. The closed set of parameters with $P_u\le Q$ contains zero. At each such point

$$
Q\ge B(P_u)=P_u+\delta(D-P_u).
$$

For $v\ge u$ the increment $P_v-P_u$ lies between zero and $D-P_u$, hence kills its kernel. By continuity on the complementary space it is at most $\delta(D-P_u)$ for $v$ sufficiently close, using the smallest positive eigenvalue there. This proves the assertion by continuation.

Let $z(P)$ list the off-diagonal unordered pair probabilities. For any $\eta>0$ sufficiently small and $P$ sufficiently close to $D$ with marginals $p$,

$$
z(R(P))\ge (1-\eta) M z(P)
$$

entrywise. Retain only outcomes with exactly one unequal input pair. For each other coordinate $P_{aa}/p_a$ tends to one uniformly on $S$. The two orientations give the same unordered output. If the radius $\lambda$ exceeded one, choose $\delta,\eta$ with $(1-\delta)(1-\eta)\lambda>1$. Test the late iterates against a nonnegative nonzero left Perron vector of $M$. Its value starts positive at $J$ and stays positive at every finite step by the same one-disagreement argument since diagonal probabilities stay positive. Eventually it must increase geometrically, contradicting convergence to $D$. This proves necessity.

## Construction including the critical case

Suppose the radius is at most one and $|S|\ge2$. Regard $M^\top$ as acting on distances on $S$. It preserves pseudometrics because each summand is an average of pullbacks under unary functions. For $1<b<1/(1-\delta)$ form the metric

$$
h=\sum_{j\ge0} b^{-j}(M^\top)^j \mathbf{1},
$$

where $\mathbf{1}$ denotes discrete distance. The series converges by the spectral radius assumption and $M^\top h\le b h$. For any coupling of law $p$ to itself,

$$
\mathbb E_{R(P)}h\le\mathbb E_P(M^\top h)\le b\,\mathbb E_P h .
$$

Indeed switch the coordinates of the two input vectors one at a time and apply the triangle inequality. At each switch the other entries are independent samples from $p$ independent of the switched pair. Thus $B$ contracts expected distance to zero at rate at most $(1-\delta)b$.

Use independent marks at each vertex consisting of a reset flag of probability $\delta$ and a fresh sample from $p$. At depth zero use the fresh sample. At depth $n+1$ use that same local sample if flagged, otherwise apply $F$ to the children's depth $n$ values. The disjoint forward subtrees ensure marginal $p$ throughout. The joint law of successive depths obeys exactly the iteration of $B$ from their initial joint law, since both use the same marks. Their disagreement probability tends to zero. The rule error at depth $n$ is bounded by this disagreement plus $\delta$, by comparison with depth $n+1$. Let $\delta$ decrease to zero. Singleton laws satisfying the first test use a constant factor.

Finally enumerate supports. Both tests are first-order over the reals since the entries of $M$ are polynomial in $p$, and one can exclude real eigenvalues greater than one by Perron–Frobenius. Quantifier elimination decides existence. Compactness gives a limiting marginal along a subsequence whenever the infimum error is zero.

For $d\ge2$ the same test works for fair binary labels. Taking differences modulo two along the first two generators gives two independent fair fields since any finite set of these edges forms a forest. One freely chosen bit per component completes any edge prescription uniquely. Split one field repeatedly to obtain countably many independent fields and hence uniform labels. Finite approximations follow by cylinder approximation. Conversely uniform labels supply fair bits.

## Context

The star count belongs to the entropy method for factors of independent labels, as in [Backhausz, Gerencsér and Harangi](https://arxiv.org/abs/1706.04937). Bivariate recursions appear in the [survey by Aldous and Bandyopadhyay](https://arxiv.org/abs/math/0401388). Here the passage from approximate whole-group factors to a monotone path of fixed couplings is what allows instability at the diagonal to exclude all such approximations.
