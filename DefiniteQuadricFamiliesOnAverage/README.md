# Definite quadric families on average

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

The definite family Φ⁺: x² + b(z₁² + ⋯ + z₄²) = A is NP-complete in the worst case (Manders–Adleman type). Its indefinite twin Φ⁻: x² − b(z₁² + ⋯ + z₄²) = A is in NP ∩ coNP. This package works out what the real-place dichotomy looks like for random (A, b), uniform on [1, X] × [1, Y] with Y ≤ X. This includes the n-bit encoding.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Φ⁺ ⇔ ∃x, x² ≤ A, x² ≡ A (mod b); Φ⁻ ⇔ x² ≡ A (mod b) solvable ⇔ local solvability of either family | PROVED (elementary) |
| 1(i) | Pr[locally solvable] = Pr[Φ⁻] lies between ≫ 1/log Y and ≪ (log log Y)^{−1/2} | PROVED |
| 1(ii) | Pr[Φ⁺] ≤ 2√X log(eY)/Y + 2X^{−1/2} | PROVED |
| 2 | Average-case real-place dichotomy: for b ≥ A^{1/2+δ} almost every locally solvable definite instance fails (relative Hasse-failure density → 1); for b ≤ A^{1/2−δ} the failures have density → 0; the indefinite twin never fails | PROVED |
| 2.1 | The definite failures are not Brauer–Manin: Br(X)/Br₀ = 0 for affine quadrics of dimension ≥ 3; they come from the compact real place | PROVED from standard facts |
| 3(i) | Both families are generically decidable in polynomial time, with "don't know" measure ≪ (log log Y)^{−1/2} | PROVED |
| 3(ii) | Under the n-bit encoding, "always no" decides the NP-complete family Φ⁺ with error O(n·2^{−n/2}) (strongly coarse) | PROVED |
| 3(iii) | Given the factorisation of b (samplable with uniform b by Kalai's method), Φ⁺ is decided in expected polynomial time, since E[2^{ω(b)}] = O(log Y) | PROVED (Las Vegas; deterministic from the announced ERH via Bach's non-residue bound) |
| 3(iv) | Φ⁺ stays NP-complete when the factorisation of b is given | PROVED (the reduction chooses the primes) |
| – | Totally real O_K (threshold N(b) ≈ N(A)^{1/2}); the window b ≍ √A; average-case complexity of Φ⁻ without factorisations | OPEN |

Takeaway: in the worst case the real place decides (definite ⇒ NP-hard, indefinite ⇒ NP ∩ coNP). On average the dichotomy appears only above b ≈ √A, and there it reverses: the NP-complete definite family is the one with a trivial coarse algorithm, because definiteness makes solutions rare, not hard to find.

## Known versus new

KNOWN and cited: Lagrange's four squares; Manders–Adleman; Colliot-Thélène–Xu and the vanishing of the Brauer group of higher-dimensional affine quadrics; Eichler–Kneser; Bach's bound; Kalai's sampler; coarse and generic computability (Jockusch–Schupp, Kapovich–Myasnikov–Schupp–Shpilrain). The worst-case dichotomy is from earlier packages of this project. Not found in the literature: the threshold at b ≈ √A for Hasse failures of this family, the strongly coarse decidability of an NP-complete quadric family, and expected polynomial time given factorisations despite NP-completeness with factorisations.

## Weakest step

The lower bound for the density of locally solvable instances is proved only in the crude form ≫ 1/log Y. It suffices for every statement here, but the true order, presumably (log Y)^{−1/2}, is not established.

## Open questions

1. The exact failure proportion in the window b ≍ c√A.
2. Totally real rings of integers such as Z[√2].
3. Is deciding local solvability (quadratic residuosity modulo a composite b of unknown factorisation) easy on average?
4. Threshold pictures for definite binary and ternary families, where class groups and spinor exceptions enter.

## Credits

J.-L. Lagrange; K. Manders and L. Adleman; M. Eichler; M. Kneser; J.-L. Colliot-Thélène and F. Xu; E. Bach; A. Kalai; C. Jockusch and P. Schupp; I. Kapovich, A. Myasnikov, P. Schupp and V. Shpilrain. Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
