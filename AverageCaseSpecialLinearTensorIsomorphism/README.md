# Average-Case Special-Linear Tensor Isomorphism ($\mathrm{TI}_{\mathrm{SL}}$)

These notes study when a tensor isomorphism can be chosen with determinant one in every mode. They cover orbit counts, witness recovery, invariants and running times for specified tensor formats and source classes.

**Scope and verification.** The arguments are informal and have not been independently audited or formally verified. The average-case and generic results do not resolve the worst-case reduction in Open Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang (arXiv:2306.03135). The Python suites check selected examples and identities. They do not establish the stated density or complexity bounds.

## Package Contents

| File | Scope | Key Results |
| :--- | :--- | :--- |
| [EvenOddFiniteFields.md](EvenOddFiniteFields.md) | Even $d \ge 4$, odd $d \ge 5$, rectangular $n^{\otimes 2m} \times m_0$, arbitrary determinant subgroups $H \le (\mathbb{F}_q^\times)^d$ | Exact root-free closed-form decision & count $g^{d-1}$ ($g = \gcd(n, q-1)$) for arbitrary $q = p^e$; SNF solver for $H = \ker(\chi_M)$; Galois-cohomology $H^1(\mathrm{Gal}, \mu_{n'}^{d-1})$ lower bound proving $g$-th root extraction equivalence on every $\mathrm{GL}$-rigid tensor; uniform $1 - C_d/\log n$ even-order $\mathrm{TI}_{\mathrm{SL}}$; unconditional deterministic $q^{n-1}\mathrm{poly}(n^d, \log q)$ odd-order $\mathrm{TI}_{\mathrm{SL}}$ ($d \ge 5$). |
| [ThreeTensorsFiniteFields.md](ThreeTensorsFiniteFields.md) | Balanced $n \times n \times n$ and rectangular $n \times n \times m$ $3$-tensors over $\mathbb{F}_q$ | Exact $\mathrm{SL}$ Grassmannian duality $m \leftrightarrow n^2 - m$; $\mathrm{poly}(n, \log q)$ for $m \in \{2, 3, n^2-3, n^2-2\}$ (including a characteristic-$2$ half-discriminant covariant $\Delta_F$ at $m=3$); deterministic $q^{\min(m, n^2-m) - 1}\mathrm{poly}(n, \log q)$ across $3 \le m \le n^2-3$ (deterministic poly-time for $m \le c\log_q n$ and $m \ge n^2 - c\log_q n$); sharpened balanced $n \times n \times n$ singular-slice algorithm in zero-error $q^{n-2}\mathrm{poly}(n, \log q)$ and one-sided Monte Carlo $q^{(n-2)/2}\mathrm{poly}(n, \log q)$; exact $(q-1)\gcd(n,q-1)^2$ orbit splitting. |
| [InvariantsAndBarriers.md](InvariantsAndBarriers.md) | Direct relative-determinant / charge extraction and odd-order structural barriers | Exact geometric/Kummer quotient $(\mathbb{F}_q^\times)^d / S_{n,d}(q) \cong \mathbb{F}_q^\times \times (\mathbb{Z}/g\mathbb{Z})^{d-1}$; sharp $m \le 4$ vs. $m \ge 5$ Macaulay resultant smoothness boundary for $n \times n \times m$ (plus Hessian resultant at $m = 3$); Kronecker minimum degree $w \ge \lceil n^{1/(2m)} \rceil$; generalized sharp defect threshold $n^{m+1} - n^m$ and finite-group rank obstruction across all odd $d = 2m+1 \ge 3$; worst-case nullcone vs. average-case non-nullcone separation. |
| [GlobalAndInfiniteFields.md](GlobalAndInfiniteFields.md) | $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$, and number fields $K$ | Anchor-rigid generic class $\mathcal{G}_{n,d}(K)$ for even $d = 2m \ge 4, n \ge 3$ (sharpness at $n=2$, Vandermonde witness proving $\mathcal{G}_{n,d} \neq \emptyset$, bounded-height density $1 - O(d\, n^{m+3}/H)$); unconditional deterministic $\mathrm{poly}(n^d, \log H)$ $\mathrm{TI}$ & $\mathrm{TI}_{\mathrm{SL}}$ over $\mathbb{Q}$ and number fields (zero eigenvalues, zero GRH, zero Grunwald–Wang restriction); sharp $(\mathbb{Z}/2)^{d-1}$ sign obstruction over $\mathbb{R}$ for even $n$; global-to-local mod-$\mathfrak{p}$ transfer for odd $d \ge 3$ and explicit Grunwald–Wang Hasse counterexample at $n=8, K = \mathbb{Q}(\sqrt{7})$. |
| [verify_even_odd.py](verify_even_odd.py) | Verification suite for `EvenOddFiniteFields.md` | 5,812/5,812 tests passed against brute-force $\mathrm{Scalar}_d(q)$ enumeration across $q \in \{2,3,4,5,7,8,9,13\}$. |
| [verify_3tensor.py](verify_3tensor.py) | Verification suite for `ThreeTensorsFiniteFields.md` | Five suites ran. All assertions passed. The singular-slice experiment matched 51 of 51 eligible slices, with 41 of 51 passing the additional transporter check. |
| [verify_global.py](verify_global.py) | Verification suite for `GlobalAndInfiniteFields.md` | Exact `Fraction` $\mathbb{Q}$-algorithm verified across all 5 orbit regimes for $n=3,4$ at $d=4$; Vandermonde witness verified for $(n,d) \in \{(3,4),(4,4),(5,4),(3,6),(4,6)\}$; Grunwald–Wang local-global failure verified across all 45 odd primes $p \le 200$, $\mathbb{R}$, and $\mathbb{Q}_2(\sqrt{7})$. |

## Reported bounds for average-case $\mathrm{TI}_{\mathrm{SL}}$

| Format & Field | Density | Decision & Exact Count Complexity | Explicit $\mathrm{SL}$-Witness & Notes |
| :--- | :--- | :--- | :--- |
| Even $d = 2m \ge 4$, $n^{\otimes d}$ over $\mathbb{F}_q$ | $1 - C_d / \log n$ (uniform in $q \ge 2$) | Det. $\mathrm{poly}(n^d, p, \log q)$ / LV $\mathrm{poly}(n^d, \log q)$ (exact count $g^{d-1}$) | Root-free iff $g = \gcd(n, q-1) = 1$; equivalent to $g$-th root extraction in $\mathbb{F}_q^\times$ for $g > 1$. |
| Odd $d = 2m+1 \ge 5$, $n^{\otimes 2m} \times m_0$ ($2 \le m_0 \le c\log_q n + 1$) over $\mathbb{F}_q$ | $1 - (\log n)^{-\Omega(m_0)}$ | Unconditional Det. $\mathrm{poly}(n^{2m+c})$ (count $g^{2m-1}\gcd(n, m_0, q-1)$) | Unconditional Det. $\mathrm{poly}(n^{2m+c})$ witness extraction ($p \le q \le n^c$ automatic). |
| Odd $d = 2m+1 \ge 5$, $n^{\otimes d}$ over $\mathbb{F}_q$ | $1 - (\log n)^{-\Omega(n)}$ | Unconditional Det. $q^{n-1}\mathrm{poly}(n^d, \log q)$ (coordinate-slice Shoup absorption) | Exact count $g^{d-1}$; witness via $g$-th root extraction. |
| $3$-tensors $n \times n \times m$ ($m \in \{2, n^2 - 2\}$) over $\mathbb{F}_q$ | $1 - O(n q^{2 - n})$ | LV $\mathrm{poly}(n, \log q)$ (Det. for $q \le \mathrm{poly}(n)$) | Exact $\mathrm{SL}$ Grassmannian duality $m \leftrightarrow n^2 - m$; Weierstrass stabilizer gcd $g_A$. |
| $3$-tensors $n \times n \times m$ ($3 \le m \le c\log_q n$ or $n^2 - c\log_q n \le m \le n^2 - 3$) over $\mathbb{F}_q$ | $1 - O(q^{-(m^*-1)}) - q^{-\Omega(n)}$ | Det. $\mathrm{poly}(n, \log q)$ (and LV $\mathrm{poly}(n, \log q)$ at $m = 3$ for large $q$ in all char. incl. $p = 2$) | 1-slice inverse-Gram record; char-$2$ half-discriminant covariant $\Delta_F$ at $m=3$. |
| Balanced $3$-tensors $n \times n \times n$ over $\mathbb{F}_q$ | $1 - q^{-\Omega(n)}$ | Zero-error LV $q^{n-2}\mathrm{poly}(n, \log q)$; 1-sided MC $q^{(n-2)/2}\mathrm{poly}(n, \log q)$ | Singular-slice operators on $\mathcal{D}_A$; exact $(q-1)g^2$ orbit splitting on density $1 - q^{-\Omega(n^2)}$. |
| Even $d = 2m \ge 4$, $n \ge 3$ over $\mathbb{Q}$ / number field $K$ | $1 - O(d\, n^{m+3} / H)$ on $[-H, H]^{n^d}$ | Unconditional Det. $\mathrm{poly}(n^d, \log H)$ (over $K$: $\mathrm{poly}(n^d, [K : \mathbb{Q}], b)$) | Zero eigenvalues, zero GRH, zero Grunwald–Wang restriction; exact $n$-th root test in $K^\times$. |
| Even $d = 2m \ge 4$, $n \ge 3$ over $\mathbb{R}$ / $\mathbb{C}$ | Full Lebesgue measure (Zariski open) | Algebraic $\mathrm{poly}(n^d)$ | Over $\mathbb{C}$ or odd-$n$ $\mathbb{R}$: $\prod \det A_k = 1$; over even-$n$ $\mathbb{R}$: sharp $(\mathbb{Z}/2)^{d-1}$ sign obstruction $\det A_k > 0$. |

## Running the checks

Use Python 3.11 with NumPy installed. From this directory, run

```sh
python verify_even_odd.py
python verify_3tensor.py
python verify_global.py
```

The first script uses only the standard library. The global-field suite uses rational arithmetic for the rational examples and floating-point calculations for the Vandermonde examples.
