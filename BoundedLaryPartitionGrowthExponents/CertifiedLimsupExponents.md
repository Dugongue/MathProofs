# Exact limsup exponents beyond l^2 (computer-certified)

For k ≥ l^2 the digit-pair argument of [CalkinWilfMaximalGrowth.md](../FrontierOpenQuestionsI/CalkinWilfMaximalGrowth.md) no longer applies, because V stops being an ordinary base-l number. Theorem A in [ResidueMinusOne.md](ResidueMinusOne.md) settles the case k ≡ -1 (mod l). For the other k, this file determines

  α⁺(k) = limsup log b_{k,l}(n) / log n

exactly for every (l, k) in the table below. Each certificate is checked with exact arithmetic in the number field Q(ρ). For example, l = 2 and k = 4 give ρ ≈ 2.5386158. The table makes no claim of priority or of exact values for other pairs.

## Transfer matrices

Put W = k+2 and x(n) = (b(n), b(n-1), ..., b(n-W+1)), with b(n) = 0 for n < 0. The relation b(ln+e) = Σ_{i=0}^{⌊(k-e)/l⌋} b(n-i) holds for all n ≥ 0 and 0 ≤ e < l. It gives nonnegative integer matrices A_0, ..., A_{l-1} with

  x(ln+e) = A_e x(n),   x(0) = e_1.

So if n has base-l digits d_t ... d_0, then b(n) = e_1^T A_{d_0} ⋯ A_{d_t} e_1. (`matrices()` in [verify.py](certificates/verify.py) builds these matrices, and its self-test compares them with a brute-force count of digit sequences.)

## Certificate lemma

For a word w read from left to right, A_w denotes the product applying the digit matrices in that order. Fix ρ > 1 and a finite set V ⊂ R^W_{≥0}. Put

  P = co⁻(V) = {z ≥ 0 : z ≤ Σ λ_v v for some λ ≥ 0 with Σ λ_v ≤ 1}.

**Lemma.** Suppose that:
- (i) for every v ∈ V and every digit e, A_e v / ρ ∈ P;
- (ii) some v* ∈ V has positive first coordinate;
- (iii) some word w of length p ≥ 1 and some 0 ≠ r ≥ 0 satisfy A_w r = ρ^p r.

Then c ρ^m ≤ max_{n < l^m} b_{k,l}(n) ≤ C ρ^m, and hence α⁺(k) = log_l ρ.

*Proof.* For the upper bound, nonnegative matrices preserve coordinatewise order. Thus (i) implies $A_e P\subseteq \rho P$. Choose $v\in V$ with $v_1>0$. Then $v_1 e_1\in P$. After any $m$ digits the first coordinate starting from $e_1$ is at most $\rho^m \max_{z\in V} z_1/v_1$. Leading zeros are allowed since $A_0 e_1=e_1$.

For the lower bound choose $n_0\ge W$. Since $k\ge l-1$, every entry of $x(n_0)$ is positive, so $x(n_0)\ge\delta r$ for some $\delta>0$. Append $j$ copies of the word $w$ to the digits of $n_0$ to form $N_j$. By (iii),

$$
x(N_j)=A_w^j x(n_0)\ge\delta \rho^{pj}r.
$$

Choose $t$ with $r_{t+1}>0$. Then $b(N_j-t)\ge\delta \rho^{pj}r_{t+1}$. If $n_0$ has $h$ digits, take $j=\lfloor(m-h)/p\rfloor$ for $m\ge h$. This gives $N_j < l^m$ and $pj>m-h-p$, proving the lower bound with a fixed constant. Adjust it for the finitely many smaller $m$. The upper exponent follows from the upper bound on each digit window and the lower bound along $N_j-t$, whose logarithm is $pj\log l+O(1)$. ∎

The certificates are produced by the invariant-polytope method of Guglielmi–Protasov, in its version for nonnegative matrices:
1. Search for candidate spectral-maximizing products among words of length ≤ 10 (l = 2), ≤ 6 (l = 3) or ≤ 5 (l = 4, 5).
2. Start V at their Perron eigenvectors, together with their cyclic shifts.
3. Repeatedly adjoin every A_e v / ρ that a linear program cannot place strictly inside P.
4. If this terminates, store the vertex list and, for every pair (v, e), either "equals vertex j" or the explicit rational weights λ (scaled so that Σ λ < 1).

## Exact verification

[`certificates/verify.py`](certificates/verify.py) checks each certificate file independently of the search code. The search code consists of `certify.py`, `poly.py` and `mats.py`. The verifier uses exact rational arithmetic only, with no LP and no floating point. It checks the following.

1. The stored polynomial f is irreducible over Q. The stored rational interval isolates exactly one root ρ > 0. Elements of Q(ρ) are reduced polynomials modulo f, so g(ρ) = 0 exactly when g ≡ 0. The sign of any nonzero element is decided by bisecting the isolating interval with exact rational interval bounds.
2. The explicit vertices are exact elements of Q(ρ)^W. Every other vertex is recomputed as A_e v / ρ from its recorded parent. All entries of all vertices are ≥ 0.
3. For every vertex and every digit there is exactly one check. It either verifies exact equality with a vertex, or verifies Σ λ_i V_i - A_e v/ρ ≥ 0 entrywise, with rational λ_i ≥ 0 and Σ λ_i < 1.
4. Each explicit vertex r of word w satisfies A_w r = ρ^{|w|} r exactly, and some vertex has a positive first coordinate. The verifier requires at least one nonempty eigenword and checks that the lower endpoint of the isolating interval exceeds (k+1)/l.

To check all saved certificates, run the following from the package directory using Python 3 with SymPy. The saved files are directly inside `certificates/`.

```sh
cd certificates
python verify.py
```

The optional search also uses NumPy, SciPy and mpmath. From inside `certificates/` the following commands generate and check three examples in a separate subdirectory. Floating-point computations in the search select candidates only.

```sh
python certify.py 2 10 4 6 8
python verify.py certs/cert_l2_k4.json certs/cert_l2_k6.json certs/cert_l2_k8.json
```

## Results

All rows below passed `verify.py`. In every row ρ > (k+1)/l, so α⁺(k) exceeds the average order. By Theorem B of [ResidueMinusOne.md](ResidueMinusOne.md), b_{k,l} therefore has no single growth exponent at any of these k.

73 certified pairs: l = 2, every even k in [4, 36] except 30 and 32; l = 3, every k ∈ [9, 40] with k ≢ 2 (mod 3); l = 4, every k ∈ [16, 40] with k ≢ 3 (mod 4); l = 5, every k ∈ [25, 45] with k ≢ 4 (mod 5). Each ρ is the root of the listed irreducible polynomial in the isolating interval stored in the certificate. ρ is shown to 12 decimals.

| l | k | extremal words | ρ | α⁺ = log_l ρ | log_l((k+1)/l) | vertices | minimal polynomial of ρ |
|---|---|---|---|---|---|---|---|
| 2 | 4 | 01 | 2.538615763549 | 1.3440420500 | 1.3219280949 | 13 | `x**4 - 2*x**3 - 2*x**2 + 2*x - 1` |
| 2 | 6 | 0, 1 | 3.511547141695 | 1.8121068031 | 1.8073549221 | 14 | `x**3 - 4*x**2 + 2*x - 1` |
| 2 | 8 | 01 | 4.503099421939 | 2.1709183307 | 2.1699250014 | 24 | `x**8 - 3*x**7 - 9*x**6 + 9*x**5 + 5*x**4 - x**3 - x**2 - x + 1` |
| 2 | 10 | 0, 1 | 5.505892424682 | 2.4609764225 | 2.4594316186 | 16 | `x**4 - 5*x**3 - 3*x**2 + x + 1` |
| 2 | 12 | 0, 1 | 6.502167753024 | 2.7009207774 | 2.7004397181 | 18 | `x**6 - 8*x**5 + 10*x**4 - 2*x**3 + 2*x**2 - 1` |
| 2 | 14 | 01 | 7.500105989843 | 2.9069109836 | 2.9068905956 | 44 | `x**14 - 5*x**13 - 25*x**12 + 42*x**11 + 40*x**10 - 28*x**9 + 12*x**8 + 14*x**7 - 16*x**6 + 4*x**5 + 4*x**4 - 2*x**3 - x**2 + x + 1` |
| 2 | 16 | 01 | 8.500057852346 | 3.0874726604 | 3.0874628413 | 50 | `x**16 - 6*x**15 - 30*x**14 + 70*x**13 + 42*x**12 - 42*x**11 + 6*x**10 + 2*x**9 + 6*x**8 - 10*x**7 - 2*x**6 + 2*x**5 - 2*x**4 + 2*x**3 + 2*x**2 - 2*x + 1` |
| 2 | 18 | 0, 1 | 9.500423475794 | 3.2479918222 | 3.2479275134 | 26 | `x**9 - 12*x**8 + 24*x**7 - 2*x**6 - 4*x**5 + 2*x**4 - 4*x**3 + 2*x**2 + 2*x - 1` |
| 2 | 20 | 0, 1 | 10.500373401906 | 3.3923687271 | 3.3923174228 | 30 | `x**10 - 13*x**9 + 26*x**8 + 3*x**7 - 5*x**6 + 8*x**5 - 3*x**4 - x**3 + 2*x**2 - x - 1` |
| 2 | 22 | 01 | 11.500052540044 | 3.5235685473 | 3.5235619561 | 64 | `x**22 - 8*x**21 - 56*x**20 + 168*x**19 + 168*x**18 - 200*x**17 + 36*x**16 - 68*x**15 + 132*x**14 - 76*x**13 + 88*x**12 - 72*x**11 - 8*x**10 - 4*x**9 - 20*x**8 + 16*x**7 - 8*x**6 + 4*x**4 + 4*x**3 + 1` |
| 2 | 24 | 0, 1 | 12.500059459128 | 3.6438630523 | 3.6438561898 | 40 | `x**12 - 16*x**11 + 45*x**10 - 16*x**9 + 6*x**8 - 20*x**7 + 32*x**6 - 4*x**5 + 6*x**4 - 8*x**3 + x**2 + 1` |
| 2 | 26 | 01 | 13.500030820920 | 3.7548907959 | 3.7548875022 | 76 | `x**26 - 9*x**25 - 81*x**24 + 243*x**23 + 437*x**22 - 355*x**21 - 121*x**20 - 167*x**19 - 43*x**18 + 39*x**17 - 51*x**16 + 81*x**15 + 33*x**14 + 15*x**13 + 23*x**12 + 33*x**11 + 23*x**10 - 13*x**9 - 25*x**8 - 7*x**7 + x**6 - 3*x**5 - x**4 + 3*x**3 + x**2 - x - 1` |
| 2 | 28 | 01 | 14.500008747135 | 3.8579818654 | 3.8579809951 | 76 | `x**28 - 10*x**27 - 90*x**26 + 330*x**25 + 462*x**24 - 630*x**23 + 26*x**22 - 58*x**21 - 22*x**20 + 62*x**19 - 346*x**18 - 38*x**17 - 166*x**16 + 82*x**15 - 30*x**14 + 14*x**13 + 70*x**12 - 34*x**11 + 6*x**10 + 14*x**9 - 6*x**8 - 2*x**7 + 6*x**6 + 2*x**5 - 2*x**4 + 2*x**3 - 2*x**2 + 2*x - 1` |
| 2 | 34 | 0, 1 | 17.500006644628 | 4.1292835647 | 4.1292830169 | 201 | `x**16 - 21*x**15 + 58*x**14 + 55*x**13 + 31*x**12 + 28*x**11 + 56*x**10 + 8*x**9 + 4*x**8 + 16*x**7 - 4*x**5 - x**4 - 3*x**3 - 2*x**2 + x + 1` |
| 2 | 36 | 0, 1 | 18.500011699529 | 4.2094542780 | 4.2094533656 | 94 | `x**18 - 24*x**17 + 106*x**16 - 80*x**15 + 28*x**14 - 50*x**13 + 32*x**12 - 42*x**11 + 46*x**10 - 34*x**9 + 22*x**8 - 26*x**7 + 4*x**6 - 2*x**5 + 8*x**4 + 2*x**2 - 1` |
| 3 | 9 | 01 | 3.380857867589 | 1.1087892397 | 1.0959032743 | 26 | `x**4 - 3*x**3 - 2*x**2 + 3*x - 2` |
| 3 | 10 | 1 | 3.732050807569 | 1.1987467376 | 1.1826583386 | 20 | `x**2 - 4*x + 1` |
| 3 | 12 | 1 | 4.424076847035 | 1.3535818322 | 1.3347175195 | 17 | `x**3 - 5*x**2 + 3*x - 2` |
| 3 | 13 | 12 | 4.722045134000 | 1.4129115548 | 1.4021735027 | 50 | `x**4 - 4*x**3 - 4*x**2 + 3*x - 1` |
| 3 | 15 | 12 | 5.359839033164 | 1.5282315343 | 1.5237190143 | 57 | `x**4 - 4*x**3 - 8*x**2 + 4*x - 1` |
| 3 | 16 | 0, 2 | 5.678823030129 | 1.5808525138 | 1.5789019232 | 34 | `x**3 - 6*x**2 + 2*x - 1` |
| 3 | 18 | 1 | 6.340317471268 | 1.6811470803 | 1.6801438592 | 56 | `x**3 - 6*x**2 - 2*x - 1` |
| 3 | 19 | 12 | 6.678964373089 | 1.7285105593 | 1.7268330279 | 73 | `x**4 - 5*x**3 - 12*x**2 + 6*x - 5` |
| 3 | 21 | 12 | 7.344855697034 | 1.8150171663 | 1.8135880922 | 73 | `x**6 - 6*x**5 - 12*x**4 + 17*x**3 - 11*x**2 + 5*x - 3` |
| 3 | 22 | 0, 2 | 7.677095374125 | 1.8552871565 | 1.8540498302 | 37 | `x**3 - 8*x**2 + 3*x - 4` |
| 3 | 24 | 0, 2 | 8.337933710278 | 1.9304493960 | 1.9299470414 | 44 | `x**3 - 9*x**2 + 6*x - 4` |
| 3 | 25 | 0, 1, 2, 01, 001, 011, 0001, 0011, 00001, 00011 | 8.667178637832 | 1.9657010426 | 1.9656472730 | 157 | `x**3 - 9*x**2 + 3*x - 1` |
| 3 | 27 | 01 | 9.333996542905 | 2.0331679339 | 2.0331032563 | 78 | `x**8 - 7*x**7 - 25*x**6 + 28*x**5 + 20*x**4 - 11*x**3 - 10*x**2 - 2*x + 7` |
| 3 | 28 | 1 | 9.668312185520 | 2.0651996854 | 2.0650447521 | 50 | `x**3 - 10*x**2 + 3*x + 2` |
| 3 | 30 | 1 | 10.339576143801 | 2.1262996058 | 2.1257498573 | 43 | `x**5 - 11*x**4 + 6*x**3 + 9*x**2 - 4*x - 5` |
| 3 | 31 | 12 | 10.671220031718 | 2.1550372460 | 2.1546487679 | 104 | `x**8 - 8*x**7 - 32*x**6 + 36*x**5 + 15*x**4 - 13*x**3 + 3*x**2 + x - 1` |
| 3 | 33 | 12 | 11.336730690944 | 2.2101044954 | 2.2098316767 | 112 | `x**8 - 8*x**7 - 40*x**6 + 23*x**5 + 19*x**4 - 6*x**3 - 2*x**2 - 3*x - 2` |
| 3 | 34 | 0, 2 | 11.669597067712 | 2.2364458725 | 2.2362172699 | 45 | `x**4 - 11*x**3 - 8*x**2 + 2*x + 2` |
| 3 | 36 | 1 | 12.336040066559 | 2.2869988718 | 2.2867991282 | 47 | `x**6 - 14*x**5 + 21*x**4 - 6*x**3 + 2*x**2 - 2` |
| 3 | 37 | 12 | 12.669935268765 | 2.3113084675 | 2.3110736128 | 131 | `x**7 - 10*x**6 - 40*x**5 + 80*x**4 - 21*x**3 - 23*x**2 + x + 7` |
| 3 | 39 | 12 | 13.337796056423 | 2.3580673914 | 2.3577627814 | 144 | `x**9 - 10*x**8 - 50*x**7 + 72*x**6 + 17*x**5 - 30*x**4 + 3*x**3 - 20*x**2 - 7*x + 6` |
| 3 | 40 | 0, 2 | 13.672529763711 | 2.3806293814 | 2.3802389660 | 54 | `x**4 - 15*x**3 + 18*x**2 + 3*x - 13` |
| 4 | 16 | 01 | 4.286957802269 | 1.0499771082 | 1.0437314206 | 46 | `x**4 - 4*x**3 - 2*x**2 + 4*x - 3` |
| 4 | 17 | 1 | 4.561552812809 | 1.0947625102 | 1.0849625007 | 24 | `x**2 - 5*x + 2` |
| 4 | 18 | 1, 2, 12, 112, 122 | 4.791287847478 | 1.1302067446 | 1.1239637567 | 46 | `x**2 - 5*x + 1` |
| 4 | 20 | 1 | 5.357947393759 | 1.2108402082 | 1.1961587114 | 26 | `x**3 - 6*x**2 + 4*x - 3` |
| 4 | 21 | 12 | 5.598275169971 | 1.2424912005 | 1.2297158093 | 62 | `x**4 - 5*x**3 - 4*x**2 + 4*x - 2` |
| 4 | 22 | 2 | 5.828427124746 | 1.2715533032 | 1.2617809780 | 40 | `x**2 - 6*x + 1` |
| 4 | 24 | 12 | 6.308899741396 | 1.3286942121 | 1.3219280949 | 68 | `x**4 - 5*x**3 - 9*x**2 + 5*x - 2` |
| 4 | 25 | 2 | 6.590865619421 | 1.3602339779 | 1.3502198591 | 44 | `x**3 - 7*x**2 + 3*x - 2` |
| 4 | 26 | 23 | 6.799121023283 | 1.3826741248 | 1.3774437511 | 107 | `x**4 - 6*x**3 - 6*x**2 + 4*x - 1` |
| 4 | 28 | 2 | 7.274917217635 | 1.4314654157 | 1.4289904976 | 76 | `x**2 - 7*x - 2` |
| 4 | 29 | 23 | 7.524199596856 | 1.4557690601 | 1.4534452978 | 140 | `x**3 - 6*x**2 - 12*x + 4` |
| 4 | 30 | 0, 3 | 7.758840942376 | 1.4779205755 | 1.4770981552 | 62 | `x**3 - 8*x**2 + 2*x - 1` |
| 4 | 32 | 1 | 8.256889824481 | 1.5227992274 | 1.5221970597 | 124 | `x**3 - 8*x**2 - 2*x - 1` |
| 4 | 33 | 12 | 8.518599583167 | 1.5453081389 | 1.5437314206 | 106 | `x**4 - 7*x**3 - 14*x**2 + 10*x - 8` |
| 4 | 34 | 2 | 8.772001872659 | 1.5664530600 | 1.5646415085 | 68 | `x**2 - 9*x + 2` |
| 4 | 36 | 12 | 9.273079903526 | 1.6065242931 | 1.6047266828 | 102 | `x**6 - 8*x**5 - 14*x**4 + 22*x**3 - 16*x**2 + 7*x - 4` |
| 4 | 37 | 2 | 9.541894532472 | 1.6271378701 | 1.6239637567 | 78 | `x**3 - 10*x**2 + 5*x - 6` |
| 4 | 38 | 23 | 9.774656757703 | 1.6445230212 | 1.6427011094 | 153 | `x**4 - 8*x**3 - 18*x**2 + 7*x - 6` |
| 4 | 40 | 2 | 10.278466767842 | 1.6807765848 | 1.6787760023 | 89 | `x**3 - 11*x**2 + 8*x - 6` |
| 5 | 25 | 01 | 5.227620169622 | 1.0276607300 | 1.0243691992 | 72 | `x**4 - 5*x**3 - 2*x**2 + 5*x - 4` |
| 5 | 26 | 1 | 5.449489742783 | 1.0534870379 | 1.0478185835 | 34 | `x**2 - 6*x + 3` |
| 5 | 27 | 1, 2, 12, 112, 122 | 5.645751311065 | 1.0754706774 | 1.0704150713 | 59 | `x**2 - 6*x + 2` |
| 5 | 28 | 1, 2, 3, 12, 13, 23, 112, 113, 122, 123, 132, 133 | 5.828427124746 | 1.0952564000 | 1.0922185342 | 80 | `x**2 - 6*x + 1` |
| 5 | 30 | 1 | 6.307869044954 | 1.1443733831 | 1.1336562150 | 37 | `x**3 - 7*x**2 + 5*x - 4` |
| 5 | 31 | 12 | 6.507491598458 | 1.1637317925 | 1.1533827904 | 85 | `x**4 - 6*x**3 - 4*x**2 + 5*x - 3` |
| 5 | 32 | 2 | 6.701562118716 | 1.1819907041 | 1.1725022969 | 48 | `x**2 - 7*x + 2` |
| 5 | 33 | 2, 3, 23, 223, 233 | 6.854101966250 | 1.1959748713 | 1.1910509858 | 86 | `x**2 - 7*x + 1` |
| 5 | 35 | 12 | 7.269828453925 | 1.2325624241 | 1.2265655051 | 94 | `x**4 - 6*x**3 - 10*x**2 + 6*x - 3` |
| 5 | 36 | 2 | 7.521203252843 | 1.2536837343 | 1.2435894450 | 49 | `x**3 - 8*x**2 + 4*x - 3` |
| 5 | 37 | 23 | 7.699325045971 | 1.2682270331 | 1.2601593585 | 114 | `x**4 - 7*x**3 - 6*x**2 + 5*x - 2` |
| 5 | 38 | 3 | 7.872983346207 | 1.2820855362 | 1.2762988357 | 71 | `x**2 - 8*x + 1` |
| 5 | 40 | 2 | 8.242640687119 | 1.3105946791 | 1.3073720570 | 83 | `x**2 - 8*x - 2` |
| 5 | 41 | 23 | 8.467236324238 | 1.3272982754 | 1.3223447077 | 123 | `x**4 - 7*x**3 - 13*x**2 + 5*x - 1` |
| 5 | 42 | 3 | 8.680955558670 | 1.3427865675 | 1.3369650278 | 82 | `x**3 - 9*x**2 + 3*x - 2` |
| 5 | 43 | 34 | 8.842243569587 | 1.3542247421 | 1.3512492186 | 183 | `x**4 - 8*x**3 - 8*x**2 + 5*x - 1` |
| 5 | 45 | 2, 3, 23, 223, 233 | 9.216990566028 | 1.3800150750 | 1.3788686515 | 112 | `x**2 - 9*x - 2` |

For l = 2 and k ∈ {30, 32, 38, 40}, the search produced no verified certificate. Only the bounds of Theorem B are claimed for those four cases.

## Observations on the table

- Every row has at least one extremal word of length at most two. Several rows also have longer witnesses. For example, l = 3 and k = 25 admit both `0` and `00001`. For l = 3 and k = 10 the word `1` gives ρ = 2 + √3.
- Including the residue class covered by Theorem A, the upper exponent increases strictly at every step on the following intervals. For l = 2 these are [4, 29] and [33, 37]. For l = 3, 4 and 5 the intervals are [9, 41], [16, 40] and [25, 45], respectively. This follows by comparing the upper endpoint for each k with the lower endpoint for k+1, using the exact value (k+1)/l for ρ in Theorem A.
- For l = 2 and k = 36 the difference ρ − (k+1)/l is approximately 0.0000117. The table alone gives no asymptotic decay rate.
