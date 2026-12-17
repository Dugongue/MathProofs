# Horn inequalities and finite symbolic containments

For the [two-map orbit closures](OrbitClosures.md) one can express a finite-order containment threshold by the classical Horn cone. The conclusion concerns **integral closures of ordinary powers**. It does not presume normality of the ordinary Rees ring.

Work without flags, with $0\le q<\min(r,s)$, $r+s\le t+q$, $u=\min(m,t)$, $v=\min(t,n)$, $b=\min(u,v)$ and $P$ as in that result. Use all nonzero generators in the three rows of the weighted table, whether redundant or not. For any list $a$ in increasing order write $A_i=\sum_{j=1}^i a_j$, and similarly $B_i,C_i$ for lists $b',c$.

## Exact threshold

Fix $f\ge1$ and put $M=2f+1$. Take three weakly increasing nonnegative lists $a,b',c$ of length $t$. Require that their reversals form a Horn triple, meaning the trace equality and the finite Horn inequalities for a sum of two Hermitian matrices with the first two spectra giving the third. Equivalently use [Fulton, Theorem 7](https://arxiv.org/abs/math/9908012) after clearing denominators for rational lists. Impose also

```math
 a_{u+1}\ge M\ (u<t),\quad b'_{v+1}\ge M\ (v<t),
 \qquad A_{r+1}\ge1\ (r<u),\quad B_{s+1}\ge1\ (s<v),
 \qquad C_{q+1}\ge1 .
```

For each decomposition of total weight $f$ into tagged sizes from the table, take the sum of $A_k$ for size-$k$ first-matrix factors, $B_k$ for second-matrix factors and $C_k$ for product factors. Let $\gamma_f$ be the least of these sums over all decompositions and feasible triples. These are finitely many linear minima on one rational polyhedron. A minimizing rational point exists by linear programming, since the objectives are nonnegative and the constraints are feasible.

Then

```math
 \max\{j:P^{(f)}\subseteq\overline{P^j}\}=\lfloor\gamma_f\rfloor .
```


**Proof.** The minimum is at most $2f$. For a direct witness take the first $u$ and $v$ values both equal to $1/(q+1)$, with $M$ elsewhere, and use $f$ copies of the size-$(q+1)$ product factor.

For a discrete valuation centered on the polynomial ring, normalized so that $v(P)=1$, the minimum valuation of size-$k$ minors is the sum of the $k$ smallest Smith exponents. The three lower bounds on partial sums thus express membership orders of the defining generators. To apply the square matrix theorem, if the first matrix has more than $t$ rows, discard identically zero rows after invertible row operations. Do the dual operation on excess columns of the second matrix. These operations do not alter the determinantal divisors of the product. Complete to square matrices by adding rows or columns divisible by a parameter of normalized value at least $M$, making both nonsingular over the fraction field. This is possible by completing independent rows and columns over that field and scaling. The original matrices have maximal possible rank over the rational function field.

All newly created minors using an added row or column have value at least $M$, also in the product. The $(u+1)$st first-matrix invariant factor, if present, has value at least $M$, since the matrix modulo that threshold has at most $u$ nonzero rows. The analogous column assertion holds on the other side. After scalar normalization the square matrices give a feasible Horn triple by necessity in Fulton's theorem. Their partial sums at the sizes used are lower bounds for the values of the original minors. The symbolic generator formula now gives the lower bound for containment by the valuative criterion.

Conversely clear a common denominator $d$ for a minimizing triple. By sufficiency in Fulton's discrete valuation theorem there are square matrices over $k[[z]]$ with exactly these three lists multiplied by $d$. Apply invertible **outer** row and column operations so that all rows past $u$ of the first and columns past $v$ of the second vanish modulo $z^{dM}$. The product's Smith exponents do not change. Delete these rows and columns and pad by zeros to the desired sizes when needed. Each partial sum used in the minimizing decomposition is at most $2f<M$. Hence its attaining minor cannot have used a discarded position, and its exact order survives. The defining minor inequalities survive as well.

For each factor choose one such attaining minor. Their product belongs to $P^{(f)}$ and maps to a series of order $d\gamma_f$ while all of $P$ maps into $(z^d)$. Integral dependence survives a ring homomorphism, so the next integer above $\gamma_f$ is impossible. The same proof works in every characteristic because the invariant-factor realization theorem applies to arbitrary discrete valuation rings.

## A closed asymptotic expression

For $q<k\le b$ define

```math
 H_k=\max\left\{\frac1{q+1},
 \frac{\mathbf 1_{k>r}}{r+1}+\frac{\mathbf 1_{k>s}}{s+1}\right\}.
```

The asymptotic resurgence is

```math
 \max\left\{1,\ \frac{(r+1)(u-r)}u,\ \frac{(s+1)(v-s)}v,\
       \max_{q<k\le b}\frac{k-q}{kH_k}\right\}.
```

In the last maximum it suffices to test the right endpoints of the nonempty intervals cut out by $r,s$.

Indeed every size-$k$ product minor has normalized value at least $k/(q+1)$ by averaging the first $q+1$ Smith exponents. By Cauchy–Binet its value is also at least the sum of the two size-$k$ determinantal divisor values, which gives the second bound $k(H_k)$ when that branch is larger. For sharpness, over a power series ring choose aligned diagonal blocks of size $k$. On these blocks use constant normalized values $\alpha,\beta$ with $\alpha+\beta=H_k$ and the two individual lower bounds appearing in the sum defining $H_k$. Pad with zeros elsewhere. All generators then have value at least one, and the specified product determinant has value $kH_k$. The analogous individual-matrix bound $k/(r+1)$ for $k>r$ is attained by a constant diagonal block and a zero second matrix, and similarly on the other side.

The least cost per unit tag gives the reciprocal of the stated maximum. The lower bounds on all products imply integral-closure containment at the floor of that cost times $f$. The attaining specializations give the opposite asymptotic inequality by taking powers of a single generator and rounding the repetition count up. Finite normalization of the ordinary Rees algebra removes a bounded additive loss from integral closure to ordinary containment as in [Valuations](Valuations.md). This proves the formula. On intervals with $H_k$ constant the ratio is nondecreasing, proving the endpoint reduction.
