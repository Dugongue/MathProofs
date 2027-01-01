# Testing a small slice against an arbitrary sparse polynomial

Let $F$ have $s$ terms, individual degree at most $d\ge1$, and sparse input bit length $\ell$. Let $U$ have $u$ terms in the same variables with the same degree bound. Include its input length in $\ell$. Remove monomial factors first. We seek every prime of $U$ that divides $F$, with its full multiplicity **in** $F$, which may be greater than its multiplicity in $U$.

**Theorem.** Over a fixed $\mathbb F_p$ this task with circuit output takes deterministic bit time

$$
 (2+u)^{O_p(\log(2+d))}\operatorname{poly}(\ell,n,d).
$$

Over $\mathbb Q$ the bound is $(2+u)^{f(d)}\operatorname{poly}(\ell,n,d)$ if distinct irreducibles $h$ of $U$ have distinct spaces

$$
 L_h=\{P\in\mathbb Q[X] \mid \operatorname{supp}P\subseteq\operatorname{supp}U,\ h\mid P\}.
$$

Here and below polynomial exponents outside the parameter function are absolute. We also obtain the quotient after removing the detected powers. The input $F$ enters the divisibility tests linearly.

## Prime fields

Use [Xuda Ye, §4, separation and matching of irreducible factors](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) on $U$, retaining the computed numerators over the working finite extension. Each extension prime $h$ has some axis $Y$ with $\partial_Y h\ne0$ by perfection. The recovered power on this axis is one. Ye gives the sparse numerator

$$
 A_h=(U/h)\partial_Y h .
$$

In the polynomial ring in $Y$ over the fraction field of the other variables,

$$
 h\mid P\quad\Longleftrightarrow\quad U\mid A_h P .
$$

Indeed $h$ is primitive on this axis, irreducible over that field and coprime to its derivative. Cancellation and Gauss's lemma prove the equivalence for polynomial $P$. Take $P=D_Y^{[j]}F$, the coefficient of $T^j$ in $F(Y+T)$. The tests for $0\le j<b$ all pass exactly when $h^b\mid F$, by vanishing at the simple generic roots of $h$. It suffices to test through $b=d$. Use Ye's reversed-polynomial division lemma with divisor $U$. The product has individual degrees at most $2d\le d(d+1)$ and at most $s$ times the numerator term bound. The division bound is polynomial in this term count and in $u^{O_p(\log(2+d))}$. All the factorization, matching and circuit reconstruction on $U$ fit the same stated cost. Group conjugates by Ye's finite-field descent. Their multiplicities agree by invariance of $F$.

## Rational masks

Use Ye's rational factorization on $U$ with its separating center and line labels. For a prime $h$ choose a label on an occurring axis $Y$. With $a$ its multiplicity in $U$, lift the corresponding simple root of $D_Y^{[a-1]}U$ at the center, calling the lift $\eta$. It is a root of $h$ because $h$ divides this derivative and the specialized root is simple there. The substitution of the other variables by formal increments about the center embeds their fraction field. Irreducibility in that field gives $h\mid P$ exactly when $P(\eta)=0$, suppressing the other arguments.

Here is how to compute $L_h$ by rational linear constraints. Start with the full space on the $u$ positions. For each current basis member $P$ test the lift identity using the resultant in $Y$ of $D_Y^{[a-1]}U$ and $T-P$. This nonzero annihilator of $P(\eta)$ has coefficients expandable in $(2+u)^{O(d)}$ terms times a degree-dependent factor by the Sylvester determinant. Find the lowest nonzero coefficient in $T$ and a point preserving it by successive sparse specialization. Restrict the other variables to the line from the center to this point. A nonzero $P(\eta)$ remains nonzero and has order at most the total degree of that coefficient. Indeed cancel the lowest power of $T$ in the annihilating equation before restriction if $P(\eta)\ne0$. The remaining constant coefficient survives and is a multiple of the restricted value in the series ring.

Compute to that precision in the quotient by the irreducible line label. A failure supplies a series coefficient and a rational basis coordinate on which the tested polynomial fails. Evaluate that same linear functional on all original monomials and intersect with its kernel. Every member of $L_h$ passes. There are at most $u$ dimension drops and passing a whole basis proves equality. The precision is bounded by a function of $d$ times $1+nd$. Use a fixed small integer grid exceeding the resultant degree for the specialization, independent of the basis coefficients. Thus the original-coordinate constraints have polynomial bit size times a degree factor by the lift bounds of [the line argument, §4](../SparseFactorTests/Squares.md). Recompute the basis from these constraints by minors, avoiding recursive height growth.

For each other prime $g$ of positive $Y$-degree choose a basis element $P$ in one space but outside the other. If $g\mid P$ and $h\nmid P$, use $P$ as a filter. If $h\mid P$ and $g\nmid P$, use

$$
 U/\gcd(U,P^d)
$$

in the univariate fraction-field calculation, clearing coefficient denominators. This removes every copy of $h$ and retains $g$. The product $B$ of the filters is coprime to $h$ and divisible by every competitor on this axis. In characteristic zero the order of $\partial_Y U$ at each such prime, including $h$, is its order in $U$ minus one. Consequently $h\mid P'$ exactly when $U\mid B(\partial_Y U)P'$ over the fraction field. Take $P'=D_Y^{[j]}F$ as before. All gcds, exact quotients and clearings involve only boundedly many univariate arithmetic steps in terms of $d$, on sparse coefficients from $U$ and the masks. Expanding their unreduced rational expressions costs $(2+u)^{f(d)}$ times a fixed polynomial in bit parameters. Pseudo-division for the final tests multiplies only by quantities independent of $F$. This proves the cost.

Pairwise different rational spans of support differences of the primes suffice for the mask hypothesis. For any pair orient it so that some weight $w$ annihilates the differences of $g$ but not those of $h$. The Euler derivation $E_w=\sum w_i X_i\partial_i$ preserves the ideal of $g$ and $h\nmid E_w h$. Indeed divisibility would force a scalar multiple by degree, contradicting the varying weights. For $a$ the multiplicity of $h$, Leibniz's rule gives $E_w^a U$ modulo $h$ equal to $a!(E_w h)^a(U/h^a)$, nonzero there. The derivative $E_w^a U$ has support contained in that of $U$ and is divisible by $g$, as required.

## Consequence for the full factorization

Let $N$ be the affine dimension of the support of $F$. When $N^2>192s$ and $N^2>4s\log_2(2s)$, use [the small slice construction, §1](../SparseFactorGeometry/Slices.md) to find $U$ with $u\le2s/N$ whose primes have dimension below $N/2$ and include every nonvariable prime of $F$ of dimension at most $N/2$. The theorem extracts precisely these factors, subject over the rationals to the mask hypothesis on this slice. Obtain the quotient in either field by the truncated scalar inverse of §3 of the same construction.

By [the two-factor bound](../SparseFactorGeometry/Faces.md) the remainder is constant or a single prime up to scalar in characteristic zero, in characteristic greater than $d$, or when each support residue class modulo $p$ has size at most $N/8$. This yields complete factorization in those cases. In smaller characteristic the extraction statement itself is unconditional.

For each fixed rational $0<\epsilon<1$ the range

$$
 s/N\le 2^{(\log_2(2s))^{1-\epsilon}}
$$

therefore permits deterministic time $g_{K,\epsilon}(d)\ell^C$ in the indicated cases. Indeed $f(d)(\log_2(2s))^{1-\epsilon}$ is at most $\log_2(2s)$ plus a computable function of $d,\epsilon$. If either dimension inequality fails in this range, $s$ is bounded in terms of $\epsilon$, so use Ye directly. Monomials are immediate. This enlarges the previous ratio range in the stated cases without expanding the candidate factors.
