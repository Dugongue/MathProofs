# FieldUniformTwoUnknownEquationsAndRankDegrees

**Status: written proof, not independently audited. Results marked "using Alpöge's announced theorems" rely on statements announced in December 2026 whose full proofs are not yet public. Each such result names the exact Lean statement it uses.**

L. Alpöge and a collaborator announced, among other results, an effective Mordell theorem. Its Lean form is `EffectiveMordell.lean`, `Arithmetic.CurveHeights.Plane`. It gives an explicit bound

h(P_j) ≤ (15δd)^{2·10⁹ d} (1 + H + log|disc K|) + (15δd)^{4·10¹⁶ d}

for every K-point P of every plane curve of geometric genus ≥ 2. The bound is stated for every number field K of degree d. This package works out what the explicit **dependence on the field**, through the term log|disc K|, gives:

- for Hilbert's tenth problem posed over *all* number fields at once;
- for the Turing degrees of the problems involved;
- for algebraic points of bounded degree;
- for the rank-stable curves behind Hilbert's tenth problem over rings of integers.

An earlier package, TwoUnknownEquationsAndMordellWeilRanks, proved two facts:
- for each fixed K, equations in two unknowns over K are decidable exactly when Mordell–Weil ranks over K are computable;
- RANK(K) ≤_T D_2(K) holds unconditionally.

Neither is re-proved here. Both are used as inputs.

## Results

Notation:
- D2U is the set of pairs (K, f), with K a number field given by a minimal polynomial and f ∈ K[x, y], such that f has a zero in K².
- DIM1U is the same for finite systems in any number of unknowns whose zero set has dimension ≤ 1.
- RANKU is the function (K, E) ↦ rank E(K) for elliptic curves.
- RANK_AV(Q) is the function A ↦ rank A(Q) for abelian varieties over Q, given by projective equations and group law.
- R≥(K) is the set {(E, r) : rank E(K) ≥ r}.

| # | Statement | Status |
|---|---|---|
| 1 | DIM1U ≡_T D2U ≡_T RANKU, uniformly in K. The genus ≥ 2 part of DIM1U (systems in which every positive-dimensional component is geometrically of genus ≥ 2) is decidable uniformly in K, and all its solutions are computable | RANKU ≤_T D2U ≤_T DIM1U: PROVED, unconditional (the first reduction is from TwoUnknownEquationsAndMordellWeilRanks). DIM1U ≤_T RANKU and the decidability: PROVED using Alpöge's announced theorems (EffectiveMordell.lean `Plane`) |
| 2 | R≥(K) is c.e. and RANK(K) ≡_T R≥(K), uniformly. So D_2(K) is a c.e. set of c.e. degree: either decidable, or c.e. of intermediate degree, or Σ₁-complete. D_2(K) ≡_T 0′ iff RANK(K) ≡_T 0′ | c.e.-ness and RANK ≡_T R≥ PROVED (unconditional). Trichotomy and the iff PROVED using `Plane` |
| 3 | RANKU ≤_T RANK_AV(Q) ≡_T RANK_AV over all number fields (Weil restriction). Hence a single oracle over Q, ranks of abelian varieties over Q, decides two-unknown equations over every number field | first part PROVED (unconditional). Second part PROVED using `Plane` |
| 4 | Height–discriminant comparability. For a plane curve C/Q of geometric genus ≥ 2 and degree δ, and every algebraic point P of degree n: h(P) ≤ (15δn)^{2·10⁹ n}(1 + H + log\|D_{Q(P)}\|) + (15δn)^{4·10¹⁶ n}. Conversely, unconditionally (Silverman), log\|D_{Q(P)}\| ≤ c_n(h(P) + 1). So h(P) ≍ log\|D_{Q(P)}\| up to constants depending on n and C, on points of large height | PROVED using `Plane` (upper bound). KNOWN (lower bound) |
| 5 | For every (C, n, X), the set of algebraic points of C of degree ≤ n with \|D_{Q(P)}\| ≤ X is finite and computable. In particular, so are the points of degree ≤ n whose field is unramified outside a given finite set S | PROVED using `Plane`. Finiteness is KNOWN (Hermite + Faltings) |
| 6 | Squarefree parts. Take f ∈ Z[x] squarefree of degree m ≥ 5 and F(a, b) = b^{2⌈m/2⌉} f(a/b). Then for coprime a, b with F(a, b) ≠ 0 and M = max(\|a\|, \|b\|) > exp(A(1 + H_f) + B), the squarefree part s of F(a, b) satisfies \|s\| ≥ e^{−1−B/A} M^{1/A}, where A = (15m)^{2·10⁹}, B = (15m)^{4·10¹⁶} and H_f = log max\|coeff f\| | PROVED using `Plane` (d = 1; the quadratic-field route through the disc term gives the same shape). Under abc the exponent is m − 2 − ε (Granville; KNOWN-IMPLICATION) |
| 7 | Reverse direction (consistency). The dependence of `Plane` on the field is linear in log\|disc K\|, and that cannot be improved: points on y² = f(x) over K = Q(√f(a)) have h ≥ (1/m) log\|disc K\| − O(1) for infinitely many K. Any bound of the form o(log\|disc K\|) is false, and the coefficient must be ≥ 1/δ. `Plane` passes this test, with a huge constant | PROVED (unconditional) |
| 8 | Rank-stable route. Relative to RANKU, the map K ↦ (a Diophantine definition of Z in O_K) is computable. So the many-one reduction H10(Z) ≤_m H10(O_K) is RANKU-computable from K. Contrast: over O_K everything is Σ₁-complete, whereas over K the two-unknown fragment sits exactly at the degree of RANK(K) | PROVED (elementary, from the existence theorems of Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman and Zywina, and the construction of Shlapentokh and Poonen). No Mordell input; recorded for the comparison |

## Strongest statement

Using the announced `Plane`: two-unknown Hilbert's tenth problem over all number fields together (D2U), and its extension to all systems of dimension ≤ 1 (DIM1U), is Turing-equivalent to computing ranks of elliptic curves over number fields. That in turn is bounded by one oracle over Q, ranks of abelian varieties over Q.

Each D_2(K) is c.e. and has the Turing degree of the c.e. set R≥(K). So D_2(K) is Σ₁-complete if and only if ranks over K compute the halting problem.

## Known versus new

KNOWN and cited:
- Mahler's discriminant inequality, as used by Silverman (lower bounds for heights);
- Hermite;
- Faltings;
- Weil restriction;
- computability of Néron–Tate heights (Silverman; Cremona–Prickett–Siksek; Müller–Stoll for Jacobians);
- Shlapentokh's criterion and Poonen's explicit construction;
- the rank-stability existence theorems of Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman and Zywina;
- abc ⇒ lower bounds for squarefree parts (Langevin, Granville, Elkies via Belyi).

New here, to our knowledge (we ran a limited search):
- the field-uniform equivalences 1 and 3;
- the c.e.-degree trichotomy 2;
- the explicit squarefree exponent 6 derived from an effective Mordell bound alone;
- the sharpness test 7.

All are short.

## Weakest step

Result 3 needs an explicit description of Res_{K/Q} E as a projective abelian variety over Q, with its group law, in the input format of RANK_AV(Q). This is standard (Weil), but the computation is quoted, not written out.

Result 8 quotes the existence theorems in the form "for every number field K there are finitely many rank-stable data from which a Diophantine definition of Z in O_K follows". We did not re-check which of the three papers yields which tower.

## Open questions

1. Is RANKU ≤_T RANK(Q)? Equivalently, using `Plane`: does two-unknown H10 over Q compute two-unknown H10 over every number field? Both would follow from finiteness of Sha.
2. Is RANK_AV(Q) ≤_T RANKU? That is, are ranks of abelian varieties over Q reducible to ranks of elliptic curves over number fields?
3. m-degrees: is D_2(K) ≡_m R≥(K)? The Turing reduction RANK ≤_T D_2 makes many queries.
4. For K ⊂ L, is D_2(K) ≤_T D_2(L)?

## Credits

L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Lean statements: alpo.ge/statements_only.tar.gz, file EffectiveMordell.lean (`Arithmetic.CurveHeights.Plane`).

Classical and recent authors: K. Mahler; J. H. Silverman; C. Hermite; G. Faltings; A. Weil; A. Shlapentokh; B. Poonen; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; D. Zywina; J. Cremona, M. Prickett and S. Siksek; J. S. Müller and M. Stoll; M. Langevin; A. Granville; N. Elkies.
