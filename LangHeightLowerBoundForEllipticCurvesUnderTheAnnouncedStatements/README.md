# Lang's height lower bound for elliptic curves under the announced statements

**Status: informal, not independently audited.** Results use the announced statements of L. Alpöge and coauthor (Dec 2026; proofs not public), named in each row: 31 = `LangSilvermanConjecture.lean`, 8 and 7 = `SzpiroConjectureSharp.lean` (`OverRationals`, `OverField`). Petsche's theorems (arXiv math/0508160, Theorems 1 and 2 and Proposition 7, opened) are proved, unconditional results. The derivations here are proved. Item 5 is unconditional.

## Question

Lang's conjecture says: there is c(K) > 0 such that ĥ(P) ≥ c(K) log|N_{K/Q} Δ_E| for every elliptic curve E/K and every non-torsion P ∈ E(K). It controls:
- counts of points of bounded height;
- integral points (Hindry–Silverman);
- certificate sizes of Mordell–Weil bases.

Two announced routes give it:
- the Lang–Silverman statement 31 directly;
- the Szpiro statements 7 and 8, through Hindry–Silverman / Petsche.

What constants does each give for elliptic curves? How do they compare as functions of the degree d and of the field? Is the lattice-count clause of 31 a consequence of its gap clause, as an earlier package of ours claimed?

## Results

ĥ denotes the canonical height attached to the divisor (O), ĥ(P) = ½ lim h(x(nP))/n².

| # | Statement | Status |
|---|---|---|
| 1 | **Elliptic content of 31.** For every number field K of degree d, every E/K and every non-torsion P ∈ E(K): ĥ(P) ≥ (1/(3B_d))·max{1, Σ_{w bad} log Nw, h_F(E)}, with B_d = (2d)^{ack(32,1)} and h_F the stable Faltings height. So 31 contains Lang's conjecture in a form uniform over all fields of degree d (no dependence on the discriminant of K). The constant is **polynomial in d**, of fixed degree ack(32, 1) | PROVED given 31 (reading of `LangSilverman` at dim A = 1, with the Weierstrass embedding) |
| 2 | **Over Q, an absolute elementary constant.** Every E/Q has Szpiro ratio σ_E ≤ σ₀ := 11·2^{2^{150}}. Every non-torsion P ∈ E(Q) has ĥ(P) ≥ 2^{−2^{153}}·log\|Δ_E\| ≥ 2^{−2^{153}}·log N_E. The constant from 31 at d = 1 is 1/(3·2^{ack(32,1)}), immeasurably smaller | PROVED given 8 (n = 0) and Petsche Thm 2 |
| 3 | **Over K, Lang with c(K) polynomial in log\|D_K\|.** If E/K has a bad place: σ_E ≤ σ_K := 7 + (7 log\|D_K\| + d·C(d))/log 2, with C(d) = 7·2^{2^{(d+3)!^{160}·42²}} + 72. Then ĥ(P) ≥ log\|NΔ_E\| / (2·10^{15} d³ σ_K⁶ log²(c₂dσ_K²)). Also #E(K)_tors ≤ c₁dσ_K² log(c₂dσ_K²) | PROVED given 7 (m = 0) and Petsche Thms 1, 2 |
| 4 | **Uniform count of points of bounded height over Q.** For every E/Q of rank r and every T ≥ 0: #{P ∈ E(Q) : ĥ(P) ≤ T} ≤ 16·(1 + 2^{2^{152}+1}·√(T/log N_E))^r. In particular the lattice-count clause of 31 (`HeightGap` (ii)) holds for every E/Q, all ranks included | PROVED given 8, Petsche, Mazur |
| 5 | **Correction to AnnouncedHeightLowerBoundsTorsionAndRanks, Prop. 1′.** That package says `HeightGap` (ii), #{P ∈ Γ : ĥ ≤ T} ≤ B(⌊√(BT)⌋ + 1)^r, is the packing consequence of (i) (non-torsion ĥ ≥ 1/B) and uniform torsion. Packing gives #tors·(1 + 2√(BT))^r. The factor 2^r is not a constant. The derivation is valid only for r ≤ log₂(B/#tors). For larger r, (i) ⇒ (ii) for abstract lattices of rank r implies that the lattice packing density in dimension r is at most B·2^{−r}. That is an open problem: the best known upper bound (Kabatiansky–Levenshtein) is 2^{−(0.599+o(1))r}. So in that range (ii) is a separate statement, not a packing corollary. It is not refuted | PROVED (elementary); Kabatiansky–Levenshtein cited by name |
| 6 | **Comparison of the two routes.** Route 31: c(d)^{−1} = 3(2d)^{ack(32,1)}, independent of D_K. Route 7 + Petsche: c(K)^{−1} ≍ d³(log\|D_K\| + d·C(d))⁶·log², tower-type in d and polynomial in log\|D_K\|. Neither implies the other. Route 7 is better whenever 2^{1764·(d+3)!^{160}} ≤ ack(32, 1)/12 and log log\|D_K\| ≤ ack(32, 1)/12, that is, for every field that can be written down. Route 31 is better only for fields of astronomically large discriminant. For torsion, Merel–Parent (unconditional, exponential in d) beats route 7 when the field discriminant is large; 31 and 32 give bounds polynomial in d | PROVED (comparison) |

## Corollaries

- Over Q the minimal non-zero canonical height is ≥ 2^{−2^{153}}·log 11, uniformly over all E/Q. Unconditionally no positive absolute lower bound is known.
- Item 4 gives the "Manin-type" upper bound for elliptic curves: the number of rational points of canonical height ≤ T grows at most like (C·T/log N)^{r/2}, with C absolute. This is the expected shape, uniform in the curve.
- Item 1 also gives uniform lower bounds in degree-d towers. In K = Q(√d₁, …, √d_k) the bound does not deteriorate with the d_i, only with 2^k.

## Prior art

- Lang's conjecture; Hindry–Silverman (Invent. Math. 93, 1988; cited by name, not opened): Szpiro ⇒ Lang with constants exponential in d and σ.
- Petsche (opened): polynomial constants in d and σ; we use his Theorems 1 and 2 verbatim.
- David: transcendence approach (cited by name).
- Merel, Parent, Oesterlé: unconditional torsion bounds (cited by name).
- Our packages: AnnouncedHeightLowerBoundsTorsionAndRanks (item 1 there: uniform torsion from 31; item 4 mentions Hindry–Silverman qualitatively), TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro (the OverRationals clause), AllAnnouncedStatementsAssumedManinProgrammeIndex (Map A lists 31 as E^32 through the genus; at g = 1 it is polynomial in d).
- New here: the explicit absolute constant 2^{−2^{153}} over Q; the field-uniform reading of 31 at g = 1 and its comparison with the Szpiro route; the count of item 4 for all ranks; the correction of item 5.

## Open questions

1. Does some announced clause bound the canonical height of *generators* from above (a regulator upper bound)? None does (earlier package). That bound is what Mordell–Weil computation needs.
2. Over number fields, does `HeightGap` (ii) hold for E/K when c(K) < 16/B_d, i.e. for fields of enormous discriminant? This is not settled by any argument here.
3. Is there an elementary-in-d Lang constant that is independent of D_K, short of 31? Not from 7, whose constant carries log|D_K|.

## Credits

L. Alpöge and coauthor (announced statements 7, 8, 31, 32). C. Petsche. M. Hindry and J. H. Silverman. S. Lang. B. Mazur; L. Merel; P. Parent; J. Oesterlé. G. A. Kabatiansky and V. I. Levenshtein. S. David.

Proofs: [Proof.md](Proof.md).
