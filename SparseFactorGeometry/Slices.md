# One small coefficient slice and a deterministic factorization bound

Let $F$ be nonzero with $s$ terms in $n$ variables, individual degree at most $d\ge1$ and affine support dimension $N>0$. Write $\kappa=s/N$, let $\ell$ denote sparse input bit length, and use binary logarithms. We remove the largest monomial first, recording its factors. The field is $\mathbb Q$ or a fixed prime field. Output is by division-free arithmetic circuits with multiplicities and scalar, as in [Ye's factorization theorems](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper).

**Theorem.** Suppose $N^2>192s$ and $N^2>4s\log(2s)$. In deterministic bit time

$$
 \ell^{O(1)}\, 2^{O_K((d+1)^4\log^2(2+\kappa))}
 \tag{1}
$$

one can extract **every** irreducible of affine dimension at most $N/2$, with its exact multiplicity, and produce the remaining quotient as a circuit. Over the rationals, or when the characteristic exceeds $d$, this gives complete factorization. The same conclusion holds under the residue-class condition of [the two-factor theorem](Faces.md).

In particular, for any fixed $0<\delta<1/2$, if

$$
 s/N\le 2^{(\log(2s))^{1/2-\delta}},
$$

complete factorization in these cases takes $g_{K,\delta}(d)\ell^C$ bit operations. Indeed $(d+1)^4(\log(2s))^{1-2\delta}$ is at most $\log(2s)$ plus a computable function of $d,\delta$ by splitting at a sufficiently large threshold. Failures of the two dimension inequalities in this range have bounded $s$ in terms of $\delta$ and can use Ye directly. There is no assumption on total degree or a tree decomposition.

## 1. Finding the slice

For a divisor $G$ with difference span $V$ of dimension $r$, group the terms of $F$ into cosets of $V$ over the rationals. Each nonzero group is a Laurent multiple of $G$: translate $G$ by a monomial to give it support in $V$, and group its cofactor. There are at least $N-r+1$ groups by projection. Each group has dimension exactly $r$ because it is contained in an affine copy of $V$ and has the Newton polytope of $G$ as a Minkowski summand up to translation. In particular $s\ge(r+1)(N-r+1)$.

Every edge direction of the Newton polytope of $G$ occurs as a direction of a pair of support points in **each** group. To see this, in the hyperplane of functionals constant on the edge take an exposing functional in the relative interior of its normal cone, avoiding all ties between cofactor vertices whose difference is not parallel to that edge. The exposed sum face is a segment parallel to the chosen edge. This also works when the summand is itself a segment.

Form a subspace $W$ spanned by all lines of differences of support pairs for which at least $N$ support points have a second point on their parallel line. This requires only pair enumeration and rational linear algebra. For $r\le N/2$ each edge direction of $G$ qualifies since the groups are disjoint. Edge directions span $V$, so $V\subseteq W$.

To bound $\dim W$, extend a linearly independent selection of qualifying directions to a rational basis and express a uniform random support point in it. The conditional entropy in bits of each selected coordinate given all others is at least $N/s$: on the qualifying fibers the distribution is uniform on at least two points. The sum of these conditional entropies is at most the full entropy $\log s$ by the chain rule and monotonicity under conditioning. Hence $\dim W\le (s/N)\log s<N/2$.

There are at least $N-\dim W+1$ occupied cosets modulo $W$. A smallest group $U$ has $u\le2s/N$ terms. Every divisor of dimension at most $N/2$ divides $U$ in the Laurent ring. Strip the monomial from $U$ as well. Nonvariable primes are unchanged by this localization. The construction of $U$ works even when small characteristic prevents the last irreducibility conclusion.

## 2. Getting short candidate lists in the original variables

Factor $U$ by Ye in $u^{O_K(d)}\operatorname{poly}(n,d,\ell)$ time, with the one-term case immediate. All its prime factors have dimension at most $\dim W<N/2$. We need their actual terms for a divisibility test against $F$. Here is a direct enumeration argument using the approximate Carathéodory method of [Bhargava, Saraf and Volkovich](https://arxiv.org/abs/1808.06655).

Let $P$ be the Newton polytope of $U$ and $a=\dim P\le u-1$. Choose $a$ coordinates injective on its affine hull by linear algebra. Every integer point in the projected polytope can be obtained by rounding a mean of $O(d^2\log(2+a))$ projected support points with repetitions. Indeed sample independently from a convex combination for the point. The bounded-variable tail bound for the sample mean gives probability at most $2\exp(-m/(2d^2))$ of error at least $1/2$ in any specified coordinate with $m$ samples. Take a union bound and choose $m$ making the failure probability below one. Enumerating the ordered samples, rounding and solving for the unique lift therefore covers all integer points of $P$. Extra candidates can be discarded by linear programming or retained after checking integrality and the box.

For any prime factor $h$ of $U$, translate its support by one cofactor exponent to put it inside $P$. Hence its sparsity is at most

$$
 L=(2+u)^{O(d^2\log(2+u))}.
$$

The translation need not be found. Use the following deterministic interpolation directly on each circuit. Encode exponents as base-$(d+1)$ integers and reduce the place weights modulo a prime $l$. Some prime among the first $1+\lceil L^2 n\log(2+d)\rceil$ primes separates all occurring codes modulo $l$, since every nonzero difference has fewer than $n\log(2+d)$ distinct prime divisors. These primes have polynomial numerical size in the displayed count by the standard elementary prime-counting bound. Substitute $X_i=T^{w_i}$ with the least nonnegative reduced weights. Compute each univariate by dense circuit arithmetic and maximize its number of terms. An injective specialization attains the original term count, and any maximizer must have no collisions of ordinary integer weights. For each coordinate repeat the winning substitution with the weights multiplied by $d+1$ and that coordinate's weight increased by one. Taking quotients and remainders of the new exponents by $d+1$ matches the old terms and recovers the coordinate. This uses no tests of equality of coefficients.

The univariate degrees are polynomial in $n,d,L$ including at intermediate gates by Ye's polynomial formal-degree bound. Rational heights are polynomial in the bit parameters and $L$ by the same common-denominator and convolution estimates used in Ye's rational reconstruction. In particular the prime-field method never assumes the coefficient field contains a large cyclic subgroup.

## 3. Testing multiplicities without raising the large input to powers

For each recovered nonconstant prime $h$ choose an occurring variable $Y$. Test $h^j$ for $1\le j\le d/\deg_Y h$ by pseudo-division in $Y$. The polynomial $h$ is primitive over the ring of the other variables, so Gauss's lemma makes this exact. The divisor has at most $L^j$ terms. At each step multiply the current dividend by the leading coefficient of the divisor and subtract a shifted multiple of the divisor cancelling the leading term. There are at most $d+1$ steps and each grows the table by at most $2L^j$. This costs

$$
 \operatorname{poly}(\ell,n,d)\,(2L)^{O(d^2)}
$$

including rational bit costs: every expression is linear in input coefficients and has degree $O(d^2)$ in coefficients of $h$, with logarithmic summand counts polynomial in the same parameters. The number of candidates is at most $nd$. Substituting the bound on $L$ proves (1).

Let $B$ be the product of the recovered primes with the verified multiplicities. To obtain $F/B$ find a point $\alpha$ where $F$ is nonzero by successive sparse specialization over a large enough field. Then $B(\alpha)\ne0$. In the auxiliary variable $T$ compute

$$
 F(\alpha+T(X-\alpha))\,
 \frac{1}{B(\alpha)}
 \sum_{i=0}^{nd}\left(1-\frac{B(\alpha+T(X-\alpha))}{B(\alpha)}\right)^i
 \pmod {T^{nd+1}} .
$$

Coefficient arrays and convolution give a division-free circuit, since the inverse is a scalar. Evaluation of the truncated array at one gives exactly the quotient by its total degree bound. Over a small finite field perform the calculation in an extension of polynomial cardinality for fixed characteristic, then take the base coordinate using multiplication tables, as the quotient belongs to the base field. Whether it is constant follows by degree additivity. In the complete-factorization cases the nonconstant remainder is the unique large prime up to scalar by (1) of [the geometric argument](Faces.md). Use the quotient itself as representative, or its value for the output scalar if constant. Restore the variable factors.

The truncated inverse uses the degree bound only for circuit size. No expansion of the large remaining factor is required.
