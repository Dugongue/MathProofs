# One fixed pencil for unboundedly many prime choices

[Prescribing rank and subrank over every localization of the integers](Tensors.md) allows arbitrary finite sets of primes, with the tensor format depending on the set and the programs. On a fixed infinite collection of primes even that dependence can be removed.

Let

$$
\mathcal P=\{p>3\mid p\text{ prime},\ p\equiv3\pmod4\}.
$$

**Theorem.** There is a **single** binary tensor $T_0$ of fixed format $n\times n\times r$ with one designated zero, giving the pencil $T(e)=T_0+eE$ in the companion theorem. For every finite $S\subset\mathcal P$ and every pair of monotone families of computably enumerable sets $A_U,B_U$ on $U\subseteq S$, there is a computable injection $x\mapsto e(x)$ such that

$$
R_{D_U}(T(e(x)))=r+\mathbf1_{x\notin A_U},\qquad
Q_{D_U}(T(e(x)))=n-\mathbf1_{x\notin B_U}.
$$

As before set both predicates to all integers for $U\not\subseteq S$. The local and exponential conclusions persist. For products of encoded inputs the two optimality conditions are the conjunctions of the respective tests on the factors, **even when the sets of designated primes and the programs differ between factors**.

Thus the number of independent halting tests visible by changing the coefficient ring of a single tensor has no bound in terms of its format. At the middle layer of a Boolean lattice on $k$ designated primes one may choose $2\binom{k}{\lfloor k/2\rfloor}$ independent program inputs. The encoding here is computable. Its bit length is unrestricted.

## One test for all designated primes

Use $q=3$ throughout the companion construction. Let $h$ be a positive integer coding the complete finite list of programs for both families, the set $S$ and the input $x$, by any effective injective tuple code with decidable range. Set

$$
e=5^h\prod_{p\in S}p.
$$

Replace the separate tests at $S$ on a scalar $v$ by the single equation

$$
L^2+M^2+eN^2=b^2\big(1+64e(8e-1)v^2\big),
\tag{3}
$$

using the nonzero denominator $b$ and fresh witnesses of (1) in the companion proof. For a rational solution and $p\in S$, the valuation of $e$ is one. A negative valuation of $v$ gives odd valuation on the right with leading unit, after removing powers of $p$, equal to the leading unit of $e$ times a nonsquare. Indeed $8e-1$ reduces to $-1$, and $64$ and the other nonzero square factors contribute squares. But the first two squares on the left have sum of even valuation when nonzero. An odd valuation there requires the last term to lead, with unit equal to that of $e$ times a square. Thus $v$ is integral at every $p\in S$.

Conversely (3) has integral auxiliary witnesses for any rational $v$ integral at all primes dividing $2e$. The parenthesis is positive and a local unit square at these primes. Elsewhere the ternary form is nondegenerate modulo an odd prime and isotropic over the corresponding local field, exactly as in the proof of (2). Hasse–Minkowski and the Pell denominator give the assertion. This works also for $S=\varnothing$.

## One polynomial per direction

For each direction use a fixed computably enumerable relation on pairs of integers $(e,m)$. Decode $h$ as the exponent of five in $e>0$, check the code and the formula for $e$, and require $m$ to be the product of a subset $V\subseteq S$. Run the corresponding program on $x$ and accept on membership. This specifies a single relation even if some codes give nonmonotone families. By the Diophantine theorem used in the companion, write it as

$$
\exists z\in\mathbb Z^l,\qquad f(e,m,z)=0
$$

for a fixed polynomial in each direction.

Use this one clause in place of all the subset clauses of Section 1. Impose $f(e,m,z)=0$ and $mu=1$, applying (3) to $m$ and every coordinate of $z$, leaving $u$ untested by (3). For $U\subseteq S$ this forces integral $m,z$, and $mu=1$ is possible over $D_U$ exactly for the accepted products supported in $U$. Here the inverse condition is understood together with the polynomial test. Conversely all accepted integral data lift to the tests. Hence this clause computes the required monotone predicate.

Retain the eight-coordinate clause using (3) on its unknowns. It fails over $D_U$ for $U\subseteq S$ and works over $D_{\{t\}}$ for each prime $t$ outside $S\cup\{2,3,5\}$, since such $t$ is prime to $2e$. For the first system apply the additional individual tests (2) at $q=3$ to all main unknowns including $u$ and the witnesses of (3). All the positive solutions used here are integral at three, so this preserves them. Every rational solution then has the fixed integrality needed for storage.

Use $m_1=2,m_2=5$ as the two extra choices, adding three only in the second system. The remaining storage, gates, two column replacements and matrix construction are unchanged. The occurrences of the parameter in (3) and in the universal polynomials all use the common input wire through its product with the literal. The bound $K$ can be chosen once, using formal degrees with the input as a coefficient. Thus every dimension and fixed entry is independent of the code.

For a fixed $U$, each encoded factor either has both optimal witnesses by the outside-prime argument or has $U\subseteq S$. In the latter case the cancellation arguments of Sections 5 and 6 apply with the full product of the remaining factors as auxiliary tensor. Its third slices are split by tensoring the left inverses. This proves necessity factor by factor. Tensoring optimal witnesses gives sufficiency. No assertion about inputs outside the specified codes is required.
