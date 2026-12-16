# One division value attains every subfield threshold

The construction here joins the analytic results to the exact ramification and power thresholds. It uses a single original division value when starting from one. No group-algebra change of basis is needed.

## Theorem

Take $x,L,E$ and an error tolerance as in [All integer powers](PowerTraces.md), Theorem 1, and put $n=[E:K]$. There is a modified generator $x'$ as there, with the same uniform error guarantee, for which the trace-one vector

$$
 b=\frac{\operatorname{Tr}_{L'/E}x'}{\operatorname{Tr}_{L'/K}x'}
$$

satisfies assertions 1–3 of [Every power threshold](Synthesis.md) on **all** collections of subfields of $E$ simultaneously. It extends to the coherent primal and dual families of [Trace coherence](Towers.md), Theorem 1, with this exact starting vector and no additional prescribed places. All the conclusions about nonzero powers of the traces and their duals in [All integer powers](PowerTraces.md) hold as well.

Explicitly, take any collection of distinct subfields $T$ over $K$, with compositum $W$. Let $X$ be the union of their character groups inflated to $\widehat{\operatorname{Gal}(W/K)}$. Let $s$ be the minimum positive number of summands from $X$ needed to cover the whole group. For $b_T=\operatorname{Tr}_{E/T}b$ the sum $\sum_T b_T$ has normal positive powers exactly from $s$ onwards. Every negative power is normal. Every asserted normal power and its dual are completely normal. Products allow all independent positive exponents, and arbitrary nonzero signed exponents for an irredundant family. This applies, in particular, to all the fields from any finite list of the [splitting problems](Wild.md) inside $E$.

For a single initial mark at most $4n(n-1)$ fresh prime factors suffice. This bound is independent of the number of collections, exponents and local precisions. There is nothing to prove for $n=1$.

## 1. Synchronized unit prescriptions

Write $H=\operatorname{Gal}(E/K)$ and $D=n\varphi(n)$. For a vector $Y$ in the split algebra of $E$ use unnormalized coordinates $r_\chi(Y)=\sum_{g\in H}\chi(g)^{-1}Y_g$. We work with trace-one vectors so $r_1=1$. The initial vector $b^{(0)}=\operatorname{Tr}_{L/E}x/\operatorname{Tr}_{L/K}x$ has all coordinates $r_\chi$ nonzero. All congruences below are at finitely many distinct sufficiently large rational primes $p$ splitting completely in finite normal extensions specified in the proof. We may require finitely many fixed nonzero algebraic numbers to reduce to units that are $D$th powers by adjoining their $D$th roots before invoking Chebotarev. In particular include all $r_\chi(b^{(0)})$ and the roots of unity of order $n$ in the splitting data.

Use the local lemma of [All integer powers](PowerTraces.md). Its proof uses exactly $2n+\operatorname{ord}(u)-1$ factors for each $u\in H\setminus\{1\}$, even for the identity prescription, since the Fourier argument gives products of exactly $2n$ factors before the reserved lifts. Thus at all our test primes we can impose independent arrays of unit multipliers with trivial entry one and $D$th power residues, to any finite precisions, using the **same** ordered list of $u$ labels. At position $u$ the factor at a given test prime is

$$
V_u(t)_\chi=(t-\chi(u)^{-1})/(t-1).
$$

Combine the choices of $t$ by the Chinese remainder theorem. For the product $M$ of the required test prime powers, $E$ and $\mathbf Q(\mu_M)$ are linearly disjoint over $\mathbf Q$. Indeed their intersection is unramified at each test prime, whereas the inertia factors there generate the cyclotomic group. Hence one can prescribe Frobenius $u$ in $E/K$ and the combined unit norm class modulo $M$ independently. Chebotarev supplies arbitrarily large distinct primes of $K$ for each position. The same conclusions hold for any extra positions with arbitrary unit $t$ for which $t-1$ is a unit, even if some numerator is no longer a unit. Formula (37) of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1) acts on $r_\chi$ by the indicated multiplier when the fresh prime is appended to all levels.

## 2. Equal positive valuations on all nontrivial frequencies

One test prime must realize the near-constant vector used in [Every power threshold](Synthesis.md). We need the same positive valuation at every nontrivial frequency. Separate factors that vanish at selected characters do not automatically provide this equality for characters of different orders.

For every $d>1$ dividing $n$ put

$$
w_d=1-\frac{\mu_{\rm Mob}(d)}{\varphi(d)}
$$

with $\mu_{\rm Mob}$ the Möbius function. These rational numbers are positive. Choose a positive integer $C$ making all $Cw_d$ integers. Append one extra position for each $u\ne1$ and each $z\in\mu_{\operatorname{ord}(u)}\setminus\{1\}$. At the distinguished prime prescribe

$$
 t\equiv z+p^{Cw_{\operatorname{ord}(z)}}\pmod {p^{Cw_{\operatorname{ord}(z)}+1}} .
$$

Take higher precision if needed. For a character of order $d>1$, precisely $n/d$ elements $u$ give each possible $z=\chi(u)^{-1}$. The valuation of the total extra multiplier is therefore

$$
\frac{nC}{d}\sum_{a\mid d,\ a>1}\varphi(a)w_a=nC,
$$

since the sum of the totients over divisors is $d$ and the sum of the Möbius values is zero. The trivial multiplier stays one.

After division by $p^{nC}$ at nontrivial frequencies, the leading residues are products of fixed nonzero algebraic numbers. The individual contributions are $1/(z-1)$ at the vanishing numerator and $(z-\chi(u)^{-1})/(z-1)$ elsewhere. At all other test primes prescribe $t=2$ at these extra positions, giving fixed nonzero units for sufficiently large primes. Include these constants, and $1/n$, among the $D$th powers required in §1.

The synchronized unit multipliers can now make the final $r_\chi$ congruent to $p^{nC}/n$ modulo $p^{nC+1}$ for all $\chi\ne1$. This is exactly the Fourier prescription of

$$
\frac{1+p^{nC}\mathbf 1_{g=1}}{n+p^{nC}}\pmod {p^{nC+1}} .
$$

The proof in [Every power threshold](Synthesis.md) uses $p^2$ in place of $p^{nC}$. It works unchanged for every depth $nC\ge2$. The gap for a term of degree $k>l$ after dividing by the leading term is at least $(nC-1)(k-l)$ by the same binomial estimates. Take the distinguished prime outside the finite exclusions on the leading rational coefficients there. This proves the sum threshold, including the negative powers, and all common nonzero powers of the product.

## 3. All the other local tests

Use one further prime for the trace-one vector with distinct nonidentity valuations in $(M_0,2M_0)$ from [All integer powers](PowerTraces.md), with $M_0>n$. Its Fourier residues are all one. Another prime with the vector reducing to the identity delta gives the product assertion with independent positive exponents.

For each collection and each allowed mixed sign pattern use a separate prime. We explain why the prescriptions in [Every power threshold](Synthesis.md) can be met with every Fourier coordinate a unit. Work first over the rationals at residue level, replacing the desired identity entry $p$ at each negative field by zero. For such a field $T$ let $J_T$ be the nontrivial subgroup acting on $T$ while fixing all the other fields. Prescribe zero at the identity and coset sums on $J_T$ equal to the identity delta on the quotient. The affine space contains a vector with all other entries nonzero, by distributing one equally over the other members of the identity coset and using nonzero entries summing to zero in every other coset. Each Fourier functional is nonzero somewhere on this space, since the point mass at any nonidentity member of $J_T$ belongs to it. Avoiding finitely many proper affine subspaces gives a rational vector with both properties.

Inflate the corrections to the identity delta as in that proof, dividing by the relative degrees so they descend by ordinary trace. Each correction has zero trace on every other specified field. Thus its Fourier support is confined to the characters of its own field that occur in none of the other fields. The supports are disjoint. All the unnormalized Fourier coordinates of the final trace-one vector on $E$ are consequently nonzero algebraic constants, either one or a coordinate of one of the chosen vectors. Include their $D$th roots in the splitting data. At the chosen prime, lift each negative field's identity entry from zero to $p$, subtracting $p$ at one other member of $J_T$. The required coset sums are unchanged. Prescribe this vector to precision $p^2$. All other entries required to be units remain units. The unique dominant coordinate argument of [Every power threshold](Synthesis.md) now applies to all signed exponents in that pattern simultaneously.

The number of extra positions in §2 is at most $(n-1)^2$. Together with §1 this is less than $4n(n-1)$, regardless of the number of test primes. The complex change tends uniformly to zero as the norms go to infinity by [Deformation](Deformation.md). For a combination, repair any loss of normality at the top by primes split in $E$ appended to the last modulus only, as in [All integer powers](PowerTraces.md), §3. These repairs leave the trace-one vector unchanged. This proves the theorem. $\square$
