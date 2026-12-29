# Recovering bad Euler factors with a short list of quadratic twists

Let $F$ be totally real and $E/F$ an elliptic curve. Write $B$ for its finite set of bad primes and

$$
k=\max\left(1,\ \max_q |\{v\in B:Nv=q\}|\right).
$$

Take the inner maximum to be zero for $B$ empty. The relevant size is the largest number of bad primes with **the same norm**. Put $d=[F : \mathbf Q]$.

**Theorem.** Fix $0<\delta<1/2$. One can choose a list of $O_\delta(k/\log(2k))$ quadratic characters of $F$, trivial at infinity and unramified on $B$, using only $F,B,\delta$, with the following property. Assume

1. A Hilbert cuspidal newform $f$ of parallel weight two and trivial central character is spherical at every good prime of $E$ and has Hecke eigenvalue $a_v(E)=Nv+1-\#E(\mathbf F_v)$ there, in arithmetic normalization.
2. For more than a fraction $1/2+\delta$ of the listed characters $\chi$, the full finite $L$-series of $E^\chi$ admits a meromorphic completion
$$
C_\chi^{s/2}\Gamma_{\mathbf C}(s)^d L(E^\chi,s)
$$
with a functional equation under $s\mapsto 2-s$ up to a nonzero constant, where $C_\chi>0$.

Then every finite Euler factor of $f$ equals that of $E$. Neither the numbers $C_\chi$ nor the root numbers need be supplied or compared. The twists in assumption 2 are used collectively. The theorem also applies if their functional equations are known only after an unknown set of fewer than $(1/2-\delta)$ of the tests is lost.

We prove this implication by a finite separation argument. In the last section we explain how two specific assertions in the original GL project would supply the hypotheses for [ProofAtlas 60](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). This is an informal transfer and does not independently establish those assertions.

## One family of signs for every norm

There is an $m\times k$ sign matrix $M$, with $m=O_\delta(k/\log(2k))$, for which every nonzero $u\in\{-2,-1,0,1,2\}^k$ has zero dot product with at most $(1/2+\delta)m$ rows.

To see this, take independent fair signs. If $u$ has support $t$, the probability of a zero dot product in a row is at most $1/2$ by exposing one sign last. It is also at most $\binom{t}{\lfloor t/2\rfloor}2^{-t}\ll t^{-1/2}$. Indeed absorb the signs of $u$ into the row. Subsets of its support giving the same weighted sum form an antichain because the weights there are positive. The central binomial bound follows by counting maximal chains through members of the antichain.

For $t\le\sqrt{k}$ there are at most $\exp(O(\sqrt{k}\log(2k)))$ choices, and the probability of failure for each is at most $\exp(-2\delta^2m)$ by Hoeffding's inequality. For $t>\sqrt{k}$ the probability of failure for each is at most $2^m(Ck^{-1/4})^{m/2}$ for large $k$, by a union bound on subsets of rows. There are at most $5^k$ choices. Taking $m=\lceil A_\delta k/\log(2k)\rceil$ with sufficiently large constant makes the total failure probability less than one for large $k$. For bounded $k$ use all sign rows. This is the detecting-matrix method of nonadaptive weighing, here applied simultaneously to local factors. See also [Algorithms for the Coin Weighing Problems with the Presence of Noise](https://eccc.weizmann.ac.il/report/2011/124/).

For each norm separately assign its bad primes distinct column numbers. Reuse the columns at other norms. Realize each row as the values $\chi_v(\varpi_v)$ of an unramified quadratic character at the assigned primes. Indeed prescribe the split or unramified quadratic square class at each completion, and positivity at the real places. These are open conditions, even above 2, so weak approximation supplies a global square class. One may prescribe nonsquareness at an extra prime and distinguish the finitely many rows using further primes. Use the associated quadratic Hecke characters.


## From one functional equation to all factors grouped by norm

Use the arithmetic variable $s$, so the standard unitary automorphic variable is $s-1/2$. Write $P_{v,f}(T)$ and $P_{v,E}(T)$ for the finite inverse factors at $T=(Nv)^{-s}$. They have constant coefficient one. At $v\notin B$ both equal

$$
1-a_v(E)T+Nv\,T^2.
$$

At $v\in B$ the curve polynomial is $1-b_v T$ with $b_v\in\{0,1,-1\}$ according as reduction is additive, split multiplicative or nonsplit multiplicative.

Recall the local alternatives for a cuspidal representation of $\mathrm{GL}_2$ with trivial central character. At a spherical place the polynomial is quadratic with product of reciprocal roots $Nv$. Both reciprocal roots have modulus strictly below $Nv$ by the unitary generic classification, since the complementary exponent is strictly below $1/2$. At a nonspherical place the polynomial is $1-c_vT$ with $c_v\in\{0,1,-1\}$. Indeed the inducing characters of a principal series are inverse to one another and are ramified together. A supercuspidal has trivial standard factor. A special representation is Steinberg twisted by a character squaring to one, giving a nonconstant factor precisely for an unramified twist, with reciprocal root the sign of the twist in the arithmetic normalization. These are the standard local factors of Jacquet and Langlands, *Automorphic Forms on GL(2)*.

Take one row satisfying assumption 2. The automorphic twist has the same archimedean factors and has its own functional equation with reflection about one by the standard functional equation for $\mathrm{GL}_2$. Trivial central character gives self-duality, preserved by quadratic twisting. Outside $B$ the twisted factors agree. At primes newly ramified in the twist both factors become one since an unramified two-dimensional parameter twisted by a ramified character has zero inertia invariants. On $B$ the twist just multiplies the variable by the sign $\epsilon_v=\chi_v(\varpi_v)$.

The quotient $R(s)=L(E^\chi,s)/L(f\otimes\chi,s)$ is therefore the finite product

$$
\prod_{v\in B}\frac{P_{v,f}(\epsilon_v (Nv)^{-s})}{P_{v,E}(\epsilon_v (Nv)^{-s})}.
$$

The equality starts far to the right and continues meromorphically. Every possible zero or pole lies strictly left of $\Re s=1$. On dividing the two functional equations we get $R(s)=c e^{as}R(2-s)$ with $c\ne0$, so its divisor is empty. Both numerator and denominator of the finite product are entire functions of order at most one with identical zero divisors. Hadamard factorization gives $R(s)=e^{b+us}$ for constants $b,u$ here. Since $R(s)\to1$ on the positive real axis, $R=1$.

In particular $f$ cannot be spherical at any prime in $B$. A quadratic factor would contribute some reciprocal root of modulus at least $\sqrt{Nv}>1$, producing a zero with positive real part, whereas every denominator zero has real part zero. Thus the same ternary alphabet works on both sides.

## Separating individual primes

For each successful row the resulting equality of finite Dirichlet polynomials is coefficientwise by uniqueness. At a rational prime $p$ retain only terms supported on powers of $p$, and put $Nv=p^{e_v}$ for $v\mid p$. We obtain the polynomial identity

$$
\prod_{v\in B,\ v\mid p}(1-\epsilon_v c_v X^{e_v})=
\prod_{v\in B,\ v\mid p}(1-\epsilon_v b_v X^{e_v}).
$$

If there is any disagreement over $p$, take its least residue degree $e$. Cancel the common factors of smaller degree. Comparing coefficients of $X^e$ gives $\sum_{e_v=e}\epsilon_v(c_v-b_v)=0$ over the remaining bad primes above $p$ of degree $e$. The nonzero vector of differences, padded by zeros and placed in the assigned columns, contradicts the sign bound. This proves the theorem.

The order of the list size is sharp for separating arbitrary lists of local signs using these products alone. With $k$ places of equal norm and signs in $\{-1,1\}$, a row gives only $k+1$ possible products, according to the number of positive twisted signs. Even without losses one needs $(k+1)^m\ge 2^k$. For $k\ge2$ the half threshold also has a simple obstruction. On at least half the rows the first two columns have a fixed relative sign. On those rows one can flip both of two suitably chosen opposite twisted signs without changing any product. These lower bounds concern abstract factor lists, with no assertion that every list occurs on a global curve.


## Application to the release

Here are the two external inputs, pinned to [the revision examined by A. V. Sutherland](https://math.mit.edu/~drew/gln/).

* Use the first component of [totallyRealEllipticStatement_holds](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Functoriality/SmallRank/EllipticCurves/TotallyRealModularity/Main.lean). The [weight and level definitions](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Functoriality/SmallRank/EllipticCurves/TotallyRealModularity/ModularitySatoTateStatement.lean) specify a single nonzero cuspidal function of trivial central character with open finite stabilizer. At every real place its rotation character has weight two and its lowering operator vanishes. The [cusp and Hecke definitions](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Functoriality/SmallRank/Statements/RamanujanSelbergGL2/Statement.lean) impose boundedness and zero upper-unipotent average. At a good prime the operator is the unnormalized sum over the $Nv+1$ translates for the spherical double coset, with eigenvalue $a_v(E)$. In normalized induction its eigenvalue is $\sqrt{Nv}(\alpha+\beta)$ for Satake parameters $\alpha,\beta$ with $\alpha\beta=1$. This gives precisely the good polynomial above.
* For assumption 2 take the Euler and equation clauses of [Elliptic.IsLFunction](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Statement.lean) supplied by [Elliptic.result](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Main.lean) for each twist after choosing an algebraic model of the number field. Its conductor exponent $(s-1/2)/2$ changes the completion by a constant independent of $s$. The reflection is $2-s$. Only these analytic statements are used from the second input.


For clarity, the first input gives assumption 1 by classical Hilbert newform theory. The bounded cusp function is square integrable modulo the centre by finite volume. On each real factor its weight and lowering equations are the holomorphic lowest weight equations. At fixed finite level one obtains the finite-dimensional space of holomorphic Hilbert cusp forms by the usual adelic realization. In particular separate holomorphy in each upper half-plane variable gives joint holomorphy. In the cuspidal decomposition choose any nonzero irreducible projection of the vector. Projection commutes with all finite compact averages and Hecke operators and with the archimedean action. Thus the same constituent retains the spherical condition and eigenvalues at every good prime, and the weight-two discrete series at every real place. Taking finite newvectors and archimedean lowest weight vectors gives a parallel weight-two Hilbert cuspidal newform. For these conventions see J. Nekovář, [Selmer complexes, p. 431](https://www.numdam.org/item/AST_2006__310__R1_0.pdf#page=440), and W. Casselman, *On some results of Atkin and Lehner*, Math. Ann. 201 (1973), 301–314.

The theorem therefore yields $L(E,s)=L(f,s)$ including all bad factors. The argument makes no use of a local correspondence at the bad primes of the curve. Its purpose is to show how much of the family of functional equations suffices once the good-prime information is supplied. No independent verification of the release or priority claim is intended.
