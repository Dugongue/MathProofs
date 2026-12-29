# Incomplete orthogonal families and a residue class bound

## Attribution and scope

Xiao-Ye Fu and Zi-Jian Song proved rationality of **every complete finite spectrum** of a set of integers in [Theorem 1.2 of their July 2026 preprint](https://arxiv.org/pdf/2607.19858#page=3). Their theorem applies to all cardinalities. In particular it already implies the conclusions on complete spectra in [the rank-one argument](../RankOneSpectra/Finiteness.md) and [the prime cardinality argument](../PrimeSpectralRationality/Prime.md), including the consequences for periodic spectra by the same integer-fibre reduction. Those are alternative arguments for special cases of a known result. The stronger general theorem makes all nonzero rank cases vacuous for a complete finite spectrum. There is no priority claim for rationality. The remaining question in [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) concerns the equivalence with tiling.

Here we give an application of the height method to **incomplete** orthogonal families, where the inverse matrix used in the full rationality proof need not exist. The [projected orbit estimate](../ProjectedPhaseOrbits/Orbits.md) for polynomial roots is useful in this setting.

## 1. Concentration of the integer set in small fibres

Take $n$ distinct integers $A$ and $m$ phases $z_j$ on the unit circle for which the columns of
$$
 U=(z_j^a/\sqrt n)_{a\in A,\ 1\le j\le m}
$$
are orthonormal. Suppose the ratios generate a multiplicative group of free rank at least two. Let $L=\log\log(10n)$.

**Theorem.** There is a positive integer $H$ such that every nonempty fibre $A_u$ of $A$ modulo $H$ satisfies
$$
 5\le |A_u| \le (n/m)^2\exp(C L^{110}).
 \tag{1}
$$
In particular if $m\ge c n$ for fixed $c>0$, there are at least $n^{1-o(1)}$ occupied residues and each of their sizes is $n^{o(1)}$. In each fibre the polynomial of its rescaled integer set vanishes at the same nonempty list of nontorsion ratios raised to $H$.

The shared zeros and the lower bound on fibre size matter here. Small fibres alone could be obtained by taking a modulus exceeding the diameter. There is no bound asserted for the modulus itself.

## 2. A choice of modulus

Rotate so the largest class of phases modulo roots of unity contains $1$, and denote that class by $T$. Every phase is now an algebraic unit by orthogonality. The projected orbit estimate gives
$$
 |T|\ge m/M,\qquad M=\exp(C_0 L^2),
$$
and each phase has at most $M$ distinct conjugates modulo torsion.

Write $\mu$ for the roots of unity and $K=\mathbf Q(\mu)$. For each outside phase $y$ let $H_y$ be the order of the finite group of $\omega\in\mu$ for which $\omega y$ is conjugate to $y$ over $K$. Set $H=\gcd_{y\notin T}H_y$. The same Fourier separation as in [Section 4 of the prime argument](../PrimeSpectralRationality/Prime.md) gives
$$
 \sum_{a\in A_u} (y/\eta)^a=0\qquad (y\notin T,\ \eta\in T)
$$
for every occupied residue $u$.

Thus with $a_0=\min A_u$,
$$
 P_u(X)=\sum_{a\in A_u}X^{(a-a_0)/H}
$$
vanishes at all $(y/\eta)^H$. All are nontorsion and on the unit circle. A vanishing sum of at most four unit complex numbers requires an opposite pair or an equilateral triple. For four terms, grouping into two pairs with opposite sums proves this, since a nonzero sum determines an unordered pair on the circle uniquely. Either pattern among distinct powers forces torsion, proving the lower bound in (1).

Let $t$ count the distinct $\eta^H$ for $\eta\in T$, and $k=\max_u|A_u|$. On any given fibre the columns in $T$ split into at most $t$ proportionality classes. The restriction of $U$ to those columns and rows is a contraction, so its squared Frobenius norm is at most its rank. Taking a largest fibre gives
$$
 k|T|/n\le t,\qquad k\le(n/m)M t .
 \tag{2}
$$
This uses only orthogonality of columns.

## 3. Reapplying the orbit estimate inside a fibre

Use the polynomial of a largest fibre. For the powered phases $y^H$ the corresponding rotation orders are $H_y/H$. Indeed a conjugate of the power differing by torsion lifts to a conjugate of $y$ differing by torsion, and taking $H$th powers maps $\mu_{H_y}$ onto $\mu_{H_y/H}$. Their gcd is one. Projected orbit sizes stay at most $M$ since powering is injective modulo torsion.

Apply [Sections 2 and 3 of the prime argument](../PrimeSpectralRationality/Prime.md) to the union of the absolute conjugates of the ratios $y^H/\eta^H$ alone. These sections need only the indicated roots of a monic integral polynomial of constant coefficient one. The height budget is now $\frac12\log k$. Hence the number of orbits over $K$ is at most
$$
 B=C_2 L^{26}\log k,\qquad B\ge2.
$$
Grouping by absolute projected orbit, let $R_i$ be the number of relative orbits in each group. For each group the image of the powered torsion phases modulo its rotation group has size at most $R_i$ and every element has order at most $2R_i^4$ by the cyclotomic action. Also $\sum_i R_i\le B$.

With cutoff $B^{1/5}$ the large groups contribute at most $B^{4/5}\log B$ to the log size of the simultaneous image. The other groups jointly contribute at most the logarithm of the least common multiple of the integers through $2B^{4/5}$, since the subgroup generated by the powered torsion phases is cyclic. As the gcd of rotation orders is one this simultaneous image detects all $t$ values. Consequently
$$
 \log t\ll B^{4/5}\log(2B)\ll B^{21/26}
 \ll L^{21}(\log k)^{21/26}
 \le \tfrac12\log k+C_3 L^{110},
$$
where the last estimate follows by Young's inequality, enlarging the constant to absorb the preceding implied constants. Substitution in (2) and enlargement of $C$ give (1).
