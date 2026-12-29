# Rational spectra for sets of sufficiently large prime cardinality

## 1. Result

A spectrum of a finite set $A\subset\mathbf Z$ of size $n$ is a list of phases $z_1,\ldots,z_n$ on the complex unit circle for which $U=(z_j^a/\sqrt n)_{a\in A,1\le j\le n}$ is unitary. Rationality means that all $z_i/z_j$ are roots of unity. Equivalently after shifting one additive frequency to zero, all frequencies are rational modulo one.

**Theorem.** There is an absolute $n_0$ such that for prime $n>n_0$ every spectrum of every $n$-element set of integers is rational.

In particular, a measurable set of measure one in $\mathbf R$ with a periodic exponential spectrum of sufficiently large prime period has rational frequencies after translation. See the [integer fibre argument](../RankOneSpectra/Finiteness.md). This is a rationality result related to [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It leaves the tiling implication and unrestricted periods open. All results here are informal and no explicit numerical cutoff is claimed.

We use the [rank-one theorem](../RankOneSpectra/Finiteness.md) and [projected orbit bound](../ProjectedPhaseOrbits/Orbits.md). The latter bounds the number of different phases modulo torsion but leaves open large multiplicities inside a torsion class. We exploit the absolute Galois action on the relative Galois orbits. A small collection of relative orbits can distinguish only very low order roots of unity. Conversely there are too few large collections to distinguish all the phases of the largest class.

## 2. A bound on the number of relative orbits

Translate $A$ to have minimum zero and divide by its gcd, raising all the phases to that power. Both rationality and the free rank of the ratio group are unchanged. We assume rank at least two, since the rank-one theorem handles the other nonrational possibility for large primes. Write $\mu$ for the roots of unity, $K=\mathbf Q(\mu)$, $G=\operatorname{Gal}(\overline{\mathbf Q}/\mathbf Q)$ and $G_K$ for the subgroup fixing $K$. Write $[x]$ for the projection of an algebraic number $x\ne0$ modulo $\mu$.

Every ratio of distinct phases is an algebraic unit, being a root of $P_A(X)=\sum_{a\in A}X^a$. For any such ratio $x$ of infinite order we have by the projected orbit bound
$$
 |G[x]|\le M,\qquad
 M=\exp(C(\log\log(10n))^2).
 \tag{1}
$$
Here and below absolute constants can be increased. The number of actual phase classes modulo $\mu$ is at most $M$ as well. We use only these bounds and not any control on the rank.

For such $x$ let
$$
 \mu_{H_x}=\{\omega\in\mu:\omega x\in G_K x\}.
$$
It is a finite subgroup since $G_K$ fixes all scalars in $\mu$. Its order is unchanged under multiplication of $x$ by torsion or absolute Galois conjugation. On every fibre of the projection $G_K x\to G_K[x]$ it acts transitively and freely, by conjugating back to $x$. Thus for $k=|G_K[x]|\le M$,
$$
 |G_K x|=kH_x,\qquad [K(x^{H_x}):K]=k.
$$

Let $S$ be the union of the absolute Galois orbits of all infinite-order ratios. The sum of the absolute logarithmic Weil heights of the distinct elements of $S$ is at most $\frac12\log n$, by Jensen and Parseval applied to $P_A$ as in [Section 4 of the rank-one argument](../RankOneSpectra/Finiteness.md). Each relative orbit contributes
$$
 kH_x h(x)=k h(x^{H_x})\gg (1+\log M)^{-13}
$$
by [Amoroso and Zannier, Theorem 1.1](https://iris.unito.it/retrieve/59b71c62-2bb0-4fd7-898a-605880f49e90/Relativo%28corr%2Babstract%29.pdf#page=2) over the cyclotomic extension. The same argument applies to conjugates. Consequently, putting $L=\log\log(10n)$, the number of relative orbits in $S$ is at most
$$
 B=C_1(\log n)L^{26}.
 \tag{2}
$$

## 3. Cyclotomic orders detected by a single projected orbit

Take any class $T$ of phases equal modulo torsion, translating the spectrum multiplicatively to make $1\in T$. Hence $T\subset\mu$. Select one outside phase $y$ for each distinct absolute orbit of projected outside phases $[y]$. Let $R_y$ count the $G_K$-orbits in $S$ projecting into $G[y]$. By disjointness
$$
 \sum_y R_y\le B.
$$
Write $T_y$ for the image of $T$ modulo $\mu_{H_y}$. We claim
$$
 |T_y|\le R_y,\qquad
 \varphi(\operatorname{ord}(\bar\eta))\le R_y^2
 \quad(\bar\eta\in T_y).
 \tag{3}
$$

Indeed the ratios $y/\eta$ with $\eta\in T$ all belong to $S$. Two lie in the same relative orbit exactly when the two $\eta$'s have quotient in $\mu_{H_y}$. This proves the first assertion. For the second let $J\subset G$ stabilize the relative orbit $G_K y$ as a set. The subgroup $G_K$ is normal, so $G$ acts on the collection of relative orbits in this projected absolute orbit, and $[G:J]\le R_y$. For $\sigma\in J$,
$$
 G_K\sigma(y/\eta)=G_K(y/\sigma(\eta)).
$$
Hence distinct values of $\sigma(\bar\eta)$ give distinct relative orbits within our collection. The number of these values is at most $R_y$. The full $G$-orbit has size at most $[G:J]R_y\le R_y^2$. But if $\bar\eta$ has order $m$, the orbit has size exactly $\varphi(m)$ by the cyclotomic character, or by identifying the quotient $\mu/\mu_{H_y}$ with $\mu$ via the $H_y$th power. This proves (3).

Set
$$
 H=\gcd_y H_y,\qquad T_*=\text{image of }T\text{ modulo }\mu_H.
$$
We have
$$
 \log |T_*|\ll \frac{\log n}{L^2}.
 \tag{4}
$$
Indeed this quotient injects into the product of the separate quotients. For $R_y>L^{30}$ there are at most $B/L^{30}$ factors, with total logarithmic contribution at most $(B/L^{30})\log B$. For all the remaining factors, (3) and $\varphi(m)\ge\sqrt{m/2}$ give $m\le2L^{120}$. The elementary totient estimate follows on prime powers by multiplication, with a possible loss only at 2.

Although there can be many small factors, their simultaneous image lies in the image of the **cyclic** group generated by $T$. This image has exponent dividing $\operatorname{lcm}(1,\ldots,\lfloor 2L^{120}\rfloor)$ since this integer kills the image of every generator. The order of the image divides the same integer by cyclicity. Its logarithm is $O(L^{120}\log(2L))$, which together with the large factors proves (4).

## 4. Returning to the rows

For every outside phase $z$ we have $H\mid H_z$ by invariance. For every $\eta\in T$, the mask polynomial therefore vanishes at $\omega z/\eta$ for all $\omega\in\mu_H$. Summing against the characters of $\mu_H$ gives
$$
 \sum_{a\in A_u}(z/\eta)^a=0,\qquad
 A_u=\{a\in A:a\equiv u\bmod H\}.
$$
Consequently the projection $E_u$ onto these rows commutes with the orthogonal projection $P_T$ onto the columns in $T$, since its matrix in the column basis has no entries between $T$ and its complement. By the [idempotent trace argument](../RankOneSpectra/Finiteness.md),
$$
 \operatorname{rank}(E_uP_T)=|A_u|\cdot |T|/n.
 \tag{5}
$$
For prime $n$, $0<|T|<n$ forces every nonempty $A_u$ to be $A$. Primitivity gives $H=1$, so (4) applies to $|T|$ itself. Take a largest class. By (1) this class has size at least $n/M$, contradicting (4) for all sufficiently large $n$. This proves the theorem.

The same proof gives a **composite size restriction** when the rank is at least two. In (5) the column restrictions from $T$ to $A_u$ are proportional within each coset modulo $\mu_H$. Thus the rank is at most $|T_*|$. Every nonempty $A_u$ has size a multiple of $n/\gcd(n,|T|)$, giving
$$
 \frac{|T|}{\gcd(n,|T|)}\le |T_*|\le
 \exp(C\log n/L^2).
$$
For a largest $T$, $|T|\ge n/M$ and $|T|<n$. Consequently $n/\gcd(n,|T|)$ is a divisor of $n$ strictly greater than one and at most $\exp(C'\log n/L^2)$. This condition applies also before dividing by the gcd of $A$, since raising phases to a common positive power preserves the partition by torsion quotients.
