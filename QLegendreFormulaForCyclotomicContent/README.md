# q-Legendre formula for cyclotomic content

**Status: written proof, not independently audited.**

Several of the newest Hexagon irrationality papers (2612.01210 on $\theta_3(1/b)$, $\theta_4(1/b)$, $\psi(1/x)$; 2612.01216 on Ramanujan's $\sigma(1/b)$ and the mock theta value $f(1/b)$) improve irrationality exponents by the same device: the Padé numerators and denominators are shown to vanish at all roots of unity of *even* order $d\le M$ to order about $\lfloor M/d\rfloor$, which forces a common factor $\prod_{d\ \mathrm{even}}\Phi_d^{\lfloor M/d\rfloor}$ saving $M^2/6$ powers of $b$. We identify this factor exactly and for every level. For a prime power $p^a$, the content $C_{p^a}(M;q)=\prod_{p^a\mid d\le M}\Phi_d(q)^{\lfloor M/d\rfloor}$ equals $\prod_{j\ge a}\prod_{k\le\lfloor M/p^j\rfloor}\frac{q^{p^ak}-1}{q^{p^{a-1}k}-1}$. At $q=1$ this is Legendre's formula for the $p$-part of $M!$. The even content is $\prod_{j\ge1}(-q;q)_{\lfloor M/2^j\rfloor}$, a product of the Pochhammer symbols that already sit in the denominators of $\sigma$ and $f$. For every $m$ the saving is $M^2/(2\psi(m))$, with $\psi$ Dedekind's psi function, and it transfers to the exponent bound $\mu\le1+(\alpha-\gamma_m)/(\beta+\gamma_m)$ with $\gamma_m=1/(2\psi(m))$.

## The law

> **Cyclotomic content law.** Forced vanishing of $q$-approximants at all roots of unity whose order is divisible by $m$ (up to $M$, to order $\lfloor M/d\rfloor-O(1)$) produces a common integer factor of size $b^{M^2/(2\psi(m))+O(M\log M)}$ at $q=b$. For prime powers this factor is a q-deformation of Legendre's formula, and it improves any approximation scheme of type $(\alpha,\beta)$ to $\mu\le1+\frac{\alpha-\gamma_m}{\beta+\gamma_m}$, $\gamma_m=\frac1{2\psi(m)}$.

## Instance table

| # | Known result | Source | Recovered as |
|---|---|---|---|
| 1 | Saving $M^2/2$ from the $q$-factorial $\prod_{k\le M}(q^k-1)$ in $q$-series irrationality proofs | Bézivin; P. Borwein (1991); W. Zudilin (2002); Bundschuh–Väänänen | $m=1$, $\psi(1)=1$ |
| 2 | Even cyclotomic factor saves $M^2/6+O(M)$ for theta values and $\psi(1/x)$ | Hexagon 2612.01210 (as claimed there) | $m=2$, $\psi(2)=3$ |
| 3 | Even cyclotomic factor saves $n^2/6$ for the mock theta value $f(1/b)$; the bound improves from $7/2$ to $3$ | Hexagon 2612.01216 (as claimed there) | $m=2$; the transfer formula sends $7/2$ to $3$ exactly when $(\alpha,\beta)=(5/2,1)$ in units of $n^2$ (our inference, not read from the paper) |
| 4 | Legendre's formula $v_p(M!)=\sum_{j\ge1}\lfloor M/p^j\rfloor$ | Legendre | Theorem 1 at $q=1$ (Corollary 2) |
| 5 | Euler's identity $(q^2;q^2)_N/(q;q)_N=(-q;q)_N$ and the $(-q;q)_n$ denominators of $\sigma$ and $f$ | Euler; Andrews–Dyson–Hickerson | the factor $j=1$ of $C_2$ |

## New cases proved

- The closed form $\deg C_m(M)=M^2/(2\psi(m))+O_m(M)$ for every $m$ (Theorem 3): $m=3$ saves $M^2/8$, $m=4$ saves $M^2/12$, $m=6$ saves $M^2/24$.
- The exact product formulas $C_3(M)=\prod_{j\ge1}\prod_{k\le\lfloor M/3^j\rfloor}(1+q^k+q^{2k})$ and $C_4(M)=\prod_{j\ge2}(-q^2;q^2)_{\lfloor M/2^j\rfloor}$ (Theorem 1).
- The exponent transfer for every level $m$ (Theorem 6).

## Results

| Statement | Status |
|---|---|
| Theorem 1: q-Legendre product for $C_{p^a}$ | PROVED |
| Corollary 2: specialisation to Legendre's formula | PROVED |
| Theorem 3: $\deg C_m=M^2/(2\psi(m))+O_m(M)$ | PROVED |
| Corollary 4: $\log_bC_m(M;b)=M^2/(2\psi(m))+O(M\log M)$ | PROVED |
| Lemma 5 / Theorem 6: exponent transfer | PROVED (standard form) |
| A natural $q$-series (for example a cubic theta function) whose Padé approximants vanish along orders divisible by $3$, giving a new exponent bound | OPEN |
| The exponents $(17+\sqrt{145})/12$ and $2.8420\ldots$ of 2612.01210 / 2612.01216 re-derived from the law | NOT ATTEMPTED (needs the papers' $(\alpha,\beta)$ data) |

**Not-a-renaming test.** The instance papers compute only the even case and only asymptotically. The law gives the exact product for every prime power, the constant $1/(2\psi(m))$ for every $m$, and the Legendre specialisation, none of which is contained in any instance. It does not by itself prove a new irrationality exponent for a named constant.

**Prior art.** That $\Phi_d$ divides $(q;q)_M$ exactly $\lfloor M/d\rfloor$ times is standard, and density computations for floor-function exponents of cyclotomic factors are routine in Zudilin's work on $q$-zeta values. The q-Legendre product and the $\psi(m)$ constant may be folklore; we did not find them stated. Lemma 5 is the standard transfer lemma.

**Score: 3.5/10.** Breadth: a clean identity linking Legendre's formula, Dedekind's psi function and the cyclotomic savings of $q$-series irrationality proofs, useful to specialists, with no new exponent for a named constant.

## Open questions

1. Is there a natural $q$-series (cubic theta functions, $\sum b^{-n(n+1)(n+2)/6}$, third-order mock theta functions at other points) whose Padé approximants vanish along orders divisible by $3$? The law predicts a saving of $M^2/8$.
2. Is the vanishing along even orders in 2612.01210 and 2612.01216 explained by a symmetry $q\mapsto-q$ of the approximants? If so, a symmetry of order $3$ would explain question 1.
3. Can both even and odd orders be forced at once in these schemes, saving $M^2/2$? The paper 2612.01210 reports that its method gives nothing at $z=-1$.

## Credits

Hexagon works: 2612.01210 (S. Krisman, cyclotomic content of Tschakaloff-Padé approximants), 2612.01216 (S. Krisman, cyclotomic content of $q$-Padé approximants; Ramanujan's $\sigma$ and the mock theta value $f$). Cited: A.-M. Legendre; L. Euler; G. Andrews, F. Dyson, D. Hickerson; J.-P. Bézivin; P. Borwein; W. Zudilin; P. Bundschuh, K. Väänänen; R. Dedekind.

Files: [Proof.md](Proof.md).
