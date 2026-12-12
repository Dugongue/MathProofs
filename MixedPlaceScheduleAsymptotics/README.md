# A computable leading constant for mixed-place visit schedules

**Theorem, conditional written proof.** In the [simultaneous visit problem](../MixedPlaceScheduleGrowth/), let $C(N)$ count distinct time tuples in $[0,N]^r$. If the answer set is nonempty, one can compute the integer $d$, a positive computable real $c$ and a computable modulus of convergence for

$$
C(N)/N^d\longrightarrow c.
$$

In particular the number of hits in a one-parameter problem is either finite and exactly listable or has a computable positive natural density with effective convergence. The algorithm also computes the leading constant and a modulus for each specified joint pattern of answers. It does not need to test equality between two computable reals.

The domain is a Presburger subset of $\mathbb N^r$. Real tests are semialgebraic on $Q+\sum n_j P_j$ on real algebraic abelian varieties with algebraic data. At finitely many fixed odd primes use semialgebraic tests on entries of powers $M^{n_j}$ of rational matrices split semisimple with unit eigenvalues there, with algebraic local parameters. Use the same external assumptions as in the linked argument, namely the [period orbit, 1-motive and p-adic Schanuel inputs](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md) and [effective truncated Vojta](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/383.md). The general period and 1-motive inputs go beyond the listed Lean targets.

## Disjoint parameter grids

Use complete sign and power-class truth patterns after local quantifier elimination, separating zeros, and choose projective charts by first nonzero coordinate. These cases are disjoint on actual time tuples. As in the linked proof, impose the polynomial equalities by taking inverse images under group maps before handling the remaining open tests. Each parameter set after this equality step is Presburger. Use the [disjoint simple linear set theorem, Proposition 2.3](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/dfinite-multivariate-series-with-arithmetic-restrictions-on-their-coefficients/5FD05E0857CEEA88298C5C8057C2A095) to make each decomposition disjoint with linearly independent generators. This is effective even by enumerating candidate decompositions and testing disjointness and equality in Presburger arithmetic.

Split into residue classes of the coefficients as in the simultaneous visit proof. In each piece the times are now uniquely written $n=a+Vt$ for $t\in\mathbb N^s$ with a nonnegative integral matrix $V$ of rank $s$. The real closure is a translate of a compact connected semialgebraic group $G$. Each grid generator acts by translation, and the positive semigroup is dense even after restricting every coefficient to any prescribed arithmetic progression of positive step. At each finite place the parameter is simply $t\in\mathbb Z_p^s$, on which the local open tests are definable by restricted exponentials.

Thus we are testing membership of a dense semigroup orbit in an open product set $U$ on a compact group

$$
K=G\times\prod_p\mathbb Z_p^s.
$$

Use a translation to identify the real coset with $G$. Density follows by fixing finite congruences first and using the real density on the resulting grid. Emptiness of $U$ is decidable by the linked argument. Discard empty pieces. A surviving piece has positive normalized Haar measure $\mu(U)$.

## Computing the frequency without integration

The boundary of $U$ has Haar measure zero. In the real group a semialgebraic boundary has smaller dimension. At a finite place the tested polynomials become restricted power series. A nonzero such series has zero set of measure zero by induction on dimension, using one nonzero coefficient series in the last-variable expansion, Strassmann's theorem on almost every slice and Fubini. Identically zero series give constant atomic answers. Off the zero sets all remaining tests are locally constant.

Average the indicator over the shifts $t\in\{0,\ldots,l-1\}^s$, starting at an arbitrary point of $K$. Let the minimum and maximum of this average be $m_l,M_l$. Both tend to $\mu(U)$. Indeed any weak limit of empirical measures with arbitrary starting points and $l\to\infty$ is invariant under every generating translation by cancellation of opposite faces. By density it is Haar measure. Boundary measure zero gives convergence on the indicator. Compactness gives the assertion uniformly in the starting point.

Both extrema are computable rationals. For a fixed finite box enumerate possible truth patterns under all those shifts at each place. Test their realizability by real closed field decision and, separately, the local exponential decision procedures from [the p-adic argument](../PadicMultipleReachabilityAtArbitraryLogRank/). The real translations are algebraic and the finite shifts integral. Combine realizable patterns across places by taking their pointwise conjunction. Minimize and maximize the successful fraction. Since averaging over starting points gives $\mu(U)$, search until $M_l-m_l$ is below any requested tolerance. This gives a rational enclosure and an explicit block size, even if direct integration of the real semialgebraic set is difficult.

## Returning to the original time box

For $s>0$ put $P=\{u\ge0:Vu\le\mathbf1\}$. This is a full-dimensional bounded rational polytope, with computable positive volume. For fixed $l$, tile the nonnegative orthant by disjoint half-open cubes of side $l$ based at multiples of $l$. On every complete cube inside $\{t\ge0:Vt\le N\mathbf1-a\}$ the hit fraction lies in $[m_l,M_l]$.

The union of these complete cubes lies in $NP$ and contains $(N-B)P$ for $N>B$, where $B=1+\max_i(a_i+l\sum_j V_{ij})$. This follows by rounding to the containing cube and allowing its full side length in each coordinate. All cubes carrying even one admissible lattice point lie inside $(N+B)P$. Each cube has as many lattice points as its volume. Consequently the piece contributes between

$$
m_l (N-B)^s\operatorname{vol}(P)
$$

and

$$
\left(M_l N^s+(N+B)^s-(N-B)^s\right)\operatorname{vol}(P).
$$

These explicit bounds give leading constant $\mu(U)\operatorname{vol}(P)$ and a modulus by first shrinking the block gap and then increasing $N$. Zero-dimensional pieces contribute a single hit once its coordinates fit. Add the constants of the largest-dimensional surviving pieces and bound lower-dimensional pieces using the same upper estimates. Disjointness on successful tuples gives the claimed count.
