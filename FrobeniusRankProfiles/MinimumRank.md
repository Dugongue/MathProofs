# Dedekind zero-free regions from minimum border rank at primes

Fix a finite Galois extension $L/\mathbb Q$ of degree $n$. Let $T$ be the integral symmetric three-tensor of $\operatorname{Tr}_{L/\mathbb Q}(xyz)$ in an integral basis. For each unramified prime $p$ choose **any** positive exponent $m_p$, with no boundedness condition. Write $T_p$ for its reduction and use grouped tensor powers.

**Theorem.** The Riemann hypothesis for $\zeta_L$ is equivalent to
$$
 \sum_{\substack{p\le x,\ p\ {\rm unramified}\\
 \underline R_{\mathbb F_p}(T_p^{\boxtimes m_p})=n^{m_p}}}
 \log p
 =\frac{x}{n}+O_L\big(\sqrt{x}(\log x)^A\big)
 \tag{1}
$$
for some finite $A$. Here border rank uses Laurent series over the indicated field. One may replace border rank by ordinary tensor rank, or require that the tensor be isomorphic over the prime field to the diagonal of that size. In the forward direction $A=2$ suffices. The set of primes selected is independent of all the exponents.

This is a criterion, not a proof of the Riemann hypothesis. In particular the algebraic equivalence at each prime is unconditional. We relate it below to [cyclic Frobenius ranks](CyclicRanks.md), [the earlier separation of analytic hypotheses](../ArtinAndHeckeGRHFromAnnouncedERH/Proof.md) and the trace statement of the anonymous project *gln*.

## 1. A splitting test that survives Laurent approximation

Let $B$ be a finite étale algebra of dimension $N$ over any field $k$. The trace tensor has full flattening rank $N$ by the perfect trace pairing and the unit. In particular $N$ is a lower bound even for Laurent-series border rank. If $B=k^N$ the tensor is diagonal and attains this rank.

Conversely suppose the tensor is the constant term of an integral tensor over $k[[t]]$ admitting $N$ pure summands over $k((t))$. Denote its matrix slice at $a\in B$ by $M_a(t)$. The slice at $1$ has determinant a unit. Thus over the Laurent field the two matrices of second and third factors of the decomposition are invertible and each first factor is nonzero at $1$. Hence the characteristic polynomial of
$$
 M_1(t)^{-1} M_a(t)
$$
splits over $k((t))$, by cancelling those two square matrices to obtain a conjugate of a diagonal matrix of ratios. This polynomial is integral and monic, so its roots lie in $k[[t]]$. At $t=0$ it is the characteristic polynomial of multiplication by $a$, by the perfect trace pairing. That polynomial therefore splits over $k$ for every $a$. If a field factor of $B$ had degree greater than one, choose a primitive element in that factor and zero in the others for a contradiction.

This proves that even minimum Laurent-series border rank is equivalent to splitting, independently of the size of $k$. The argument applies to every positive tensor power since trace tensors multiply under tensor products of finite étale algebras. A power $B^{\otimes m}$ splits only if $B$ splits. For instance the diagonal on the geometric set of embeddings is equivariant and injects it into its $m$-fold Cartesian power. At an unramified prime the reduction of the integer ring is finite étale, and in the Galois case it splits exactly at the completely split primes. These are precisely the primes in (1).


## 2. The analytic equivalence

Let $\psi_L(x)$ sum $\log N\mathfrak p$ over prime ideal powers $\mathfrak p^a$ of norm at most $x$. The terms with prime norm at unramified primes give exactly $n$ times the sum in (1). All terms lying over rational primes $p$ with $p^2\le x$ contribute at most $O_L(\sqrt x\log x)$ in total, since each of at most $n$ primes above $p$ contributes at most $\log x$. Ramified primes cost $O_L(\log x)$. Thus (1) amounts to a square-root error up to logarithms in the prime ideal theorem for $L$.

The forward implication follows from [Grenié and Molteni, explicit prime ideal theorem under GRH](https://arxiv.org/abs/1312.4463). In the other direction partial summation for $\Re s>1$ gives
$$
 -\frac{\zeta_L'}{\zeta_L}(s)
 =\frac{s}{s-1}+s\int_1^\infty (\psi_L(x)-x)x^{-s-1}\,dx .
$$
The integral is holomorphic for $\Re s>1/2$ under (1). Hence the meromorphic logarithmic derivative has no poles there apart from $1$, excluding zeros in that half-plane. The functional equation supplies the other half of the critical strip.

In particular for this one Galois extension, the estimate on the **single minimum-rank event** implies square-root errors up to logarithms for every union of Frobenius conjugacy classes, by [effective Chebotarev under the Riemann hypothesis for the top field](https://arxiv.org/abs/1709.07609). This applies for example to all arrays in [Local profiles](LocalProfiles.md) whose strata are defined over $L$.

## 3. The trace hypothesis and the prime root-count statement

For any number field $K$ and integral primitive generator with minimal polynomial $F$, the number of roots of $F$ modulo $p$ counts degree-one primes of $K$ outside the index and discriminant primes. The same prime-power estimate as above shows that the log-weighted root estimate with main term $x$ is equivalent to the Riemann hypothesis for $\zeta_K$. Thus the all-polynomials statement used in [Cyclic ranks](CyclicRanks.md) is equivalent to the Dedekind hypothesis for all number fields. It is also equivalent to requiring (1) for all Galois fields. For the latter implication apply effective Chebotarev in the splitting field to the fixed-point count on the transitive root set, whose group average is one.

There is a short bridge from a different statement in the source. Compare the anonymous project *gln*, [the definitions of trace cancellation and prime root errors](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/SquareRootCancellation/Statement.lean) and [the comparison file, traceTheorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Motives/AbelianVarieties/Comparison/SquareRootCancellation.lean). Take the trace-cancellation proposition as a hypothesis. Use the permutation representation over $\mathbb Q_2$ on the roots of the irreducible polynomial and exponent zero. This representation is continuous with finite image and unramified away from finitely many primes. The trace of any Frobenius representative at a good prime is the root count, bounded by the degree. Semisimplicity follows in characteristic zero. The zeroth cyclotomic eigenspace is the invariant space, of dimension one by transitivity. The prescribed cancellation formula is therefore exactly the required estimate.

This last implication uses only finite-image permutation representations at exponent zero. It neither requires positive-weight instances nor independently verifies the source argument for trace cancellation.

