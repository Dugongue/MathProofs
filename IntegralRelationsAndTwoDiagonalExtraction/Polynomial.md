# Polynomial obstructions of arbitrary degree

This gives a necessary condition on any separation of arithmetic from exact asymptotic restriction. It works for **all nonzero integral targets**, including the two diagonals. The polynomial viewpoint is related to [the Zariski closure argument of Theorem 2.2 and Lemma 2.3 of Asymptotic tensor rank is characterized by polynomials](https://arxiv.org/pdf/2411.15789#page=8). Here we track vanishing multiplicity, integral coefficients and the copy exponent. All logarithms are binary. Write $S_n=S^{\otimes n}$, $T_n=T^{\otimes n}$. Let $\mathcal V_{n,J}$ consist of sums of $J$ rational product-map images of $T_n$ in the output format of $S_n$. Zeros are allowed among the summands.

A homogeneous integral polynomial $P$ on the entries of that output, of degree $d\ge1$, has order greater than $t$ along $\mathcal V_{n,J}$ if the coefficients of $z^0,\ldots,z^t$ in $P(M+zR)$ vanish for every $M\in\mathcal V_{n,J}$ and arbitrary $R$. We use $0\le t<d$. Its height here is $\log\|P\|_1$ with the sum of absolute coefficients in the original coordinates.

## 1. Exact comparison and multiplicity

Let $\rho$ be the exact copy exponent in the [comparison definitions](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md). If $\rho>0$, choose $\epsilon,\gamma>0$ with
$$
             \epsilon+\gamma\log N<\rho,\qquad \gamma<1,
$$
where $N$ is the number of entries of $S$. For each sufficiently large fixed $n$ set $J=\lfloor 2^{\epsilon n}\rfloor$. For **every sufficiently large $d$** there exists a homogeneous integral $P$ of degree $d$ with
$$
           P(S_n)\ne0,\qquad
           \operatorname{ord}_{\mathcal V_{n,J}}P>\lfloor\gamma d\rfloor .
$$

Indeed in the symmetric power of the output space take the span of the first $t+1$ coefficients of $(M+zR)^{\otimes d}$ as above with $t=\lfloor\gamma d\rfloor$. For fixed $n$ the dimension of that symmetric power is polynomial in $d$. Each coefficient is exactly obtainable from at most
$$
                 \binom{d}{j}J^{d-j}N^{nj}
$$
copies at power $nd$, for coefficient index $j$. We keep the binomial cost and take $n$ large enough that $\epsilon+\gamma\log N+1/n<\rho$. Thus, if $S_n^{\otimes d}$ belonged to the span, a rational basis expansion using polynomially many such coefficients would have exact exponent strictly below $\rho$ at length $nd$ for large $d$. This is impossible by submultiplicativity. A rational functional separating the pure power from the span gives the polynomial, clearing denominators. This argument works for every sufficiently large $n$, with threshold on $d$ depending on $n$. Conversely, exact comparison makes $S_n\in\mathcal V_{n,J}$ for every fixed $\epsilon>0$ and all sufficiently large $n$, so even order greater than zero is impossible for a separator.

## 2. Modular comparison forces very large coefficients

**Theorem.** Suppose $S\preceq_M T$. Fix $\epsilon,\gamma,C>0$, $\gamma<1$. For all sufficiently large $n$, simultaneously for **all** $d\ge1$, every integral form of degree $d$ with
$$
 \operatorname{ord}_{\mathcal V_{n,\lfloor 2^{\epsilon n}\rfloor}}P
             >\lfloor\gamma d\rfloor,\qquad
 \log\|P\|_1\le Cnd
$$
vanishes at $S_n$.

Here there is no restriction on the number of monomials, and the proof needs no $d!$ in the coefficient bound.

**Proof.** Fix one leg. By [the slice test and its finite approximation lemma](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md), for any fixed $A$ and all large $n$ there is a ternary list with $J\le2^{\epsilon n}$ whose joint slice span $U$ approximates every real linear combination of target slices modulo the integer lattice to sup error $\delta=2^{-An}$. The exponent needed in that test is fixed since the sliced ambient dimension is at most $N^n$. In each row independently the approximating vector is a real linear combination of at most $Jd_i^n$ integral slices with coefficients reduced into $[0,1)$, where $d_i$ is the target leg dimension. Thus the vector has sup norm at most $Jd_i^n\|T\|_1^n$. The entire space $V$ of tensors with slices in $U$ is in $\mathcal V_{n,J}$ over the rationals by independent row combinations. Polynomial identities of order greater than $t$ extend to $V_{\mathbb R}$ by density.

Walk from zero to $S_n$ on the straight segment in steps of sup length at most $\delta$. At every node choose such a real approximant in $V_{\mathbb R}$ and an integral translate, with the endpoints represented exactly using zero in $V$. Successive differences of the integral translates add to $S_n$. Each difference $Z$ therefore has the form
$$
                 Z=M+E,\qquad M\in V_{\mathbb R},
 \qquad\|M\|_\infty\le 2^{Kn},\quad\|E\|_\infty\le 3\delta ,
$$
for $K$ depending on the fixed formats, supply and $\epsilon$, independent of $A$. The third error contribution is the step itself.

Select a basis $Z_1,\ldots,Z_b$ from these integral differences. Thus $b\le N^n$ regardless of the number of steps. If $P(S_n)\ne0$, then $P(\sum_j x_j Z_j)$ is a nonzero polynomial with integral coefficients. Expand using the corresponding $M_j,E_j$. All terms of total error degree at most $t$ vanish after collecting by error degree, by applying the order hypothesis at $\sum_j x_j M_j$ in direction $\sum_j x_j E_j$. Each remaining coefficient in absolute value is bounded by
$$
           \|P\|_1\,(2b)^d\,2^{Knd}(3\delta)^{t+1}.
$$
Indeed the coefficient sum for each substituted linear entry of either kind is bounded by $b$ times its sup bound. The only combinatorial choice remaining is which factors use errors. Choose $A$ with $\gamma(A-2)>C+\log N+K+2$. Since $t+1>\gamma d$, the displayed bound is less than one, contradicting integrality. $\square$

The proof actually gives one real linear space $V$ working for all these degrees and all such polynomials simultaneously. Its coordinate generators have exponentially bounded entries.

## 3. Consequences

A counterexample to unrestricted comparison would have separators from Section 1 at all large block lengths and all sufficiently large degrees, yet for every fixed $C$ **all** those separators would eventually have log coefficient norm greater than $Cnd$. The limits are in block length, with no upper degree cutoff. Providing a uniform coefficient bound of this order for any one separating family would settle that instance. The existence of rational separating equations alone gives no such bound.

For example, suppose a matrix of homogeneous integral forms of fixed degree $e$ has entries of coefficient norm at most $2^{Kn}$ and matrix size at most $2^{Kn}$ (both side lengths bounded by this). Let its rank at $S_n$ be $r>0$. For any fixed $\eta>0$, modular comparison forces some point in $\mathcal V_{n,J}$ where its rank exceeds $(1-\eta)r$ for all large $n$. Otherwise an $r$-minor nonzero at the target has degree $er$, log norm at most $Knr+\log(r!)$, and vanishes to order at least $\lceil\eta r\rceil$ on the image family by column expansion. Apply the theorem with $\gamma<\eta/e$. A single rational point can be used simultaneously for any finite collection satisfying these uniform bounds, since the nonvanishing conditions pull back to nonempty open subsets of the same affine parameter space.

The height issue complements the [degree examples for coloring pencils](../ArithmeticTensorFrontiers/SharpDegree.md). Growth of degree by itself does not defeat this transfer theorem.
