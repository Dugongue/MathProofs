# Witness-pair closures of Diophantine representations

Status: written proof, not independently audited.

Take a Diophantine representation U(x, ȳ) of S ⊆ N with polynomial-height witnesses. Consider the Zariski closure of all witness pairs (x, ȳ), and its generic fibre over the x-line. For one representation this generic fibre has no invariant geometry: the set N alone has representations whose generic witness fibre is a point, or a curve of general type of any genus, all linked by polynomial witness maps. The minimum dimension δ(S) of this fibre over all representations is a genuine invariant. δ(S) = 0 exactly for the sets that are, up to a finite set, x-coordinates of integral points on finitely many genus-0 curves with at most two points at infinity (by Siegel's theorem). Such sets are in P, and the primes, composites, squarefree numbers and sums of two squares all have δ ≥ 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Adding a free unknown inside the height box raises the generic witness fibre dimension by 1 (equivalent representation) | PROVED |
| 2 | N has equivalent representations with generic witness fibre a point, or the affine genus-g curve y₂² = y₁^{2g+1} + y₁ + x² for every g ≥ 1; so birational type, Kodaira dimension and speciality are not invariant | PROVED |
| 3 | δ(S) = 0 ⟺ S = finite ∪ x-images of integral points on finitely many Siegel curves | PROVED (uses Siegel's theorem, KNOWN) |
| 3.1 | δ(S) = 0 ⟹ S ∈ P with polynomial-time witness search; S contains an infinite progression or has counting function Θ(X^{1/d}) (d ≥ 2) or O(log X) | PROVED (uses classical genus-0 integral point structure, KNOWN) |
| ex | δ ≥ 1 for primes, composites, squarefree numbers, sums of two squares | PROVED |
| 4 | δ ≥ 1 for NP-complete sets | CONDITIONAL on P ≠ NP (immediate from 3.1) |
| Q | Some NP-complete set with δ = 1? δ bounded on NP? A non-special generic witness fibre for every S? | OPEN |

## Known versus new

KNOWN and cited: Siegel's theorem on integral points; the structure of integral points on genus-0 curves with one or two points at infinity (polynomial parametrisation; Pell / unit groups); polynomial-time integer root finding; Landau's theorem; Agrawal–Kayal–Saxena; Manders–Adleman. Not found in the literature: the invariant δ and Theorems 2–3 in this form. Theorem 3 is a short consequence of Siegel's theorem.

## Weakest step

Corollary 3.1(2–3) relies on the classical description of integral points on genus-0 curves with two places at infinity (O(log X) counting). This is cited, not reproved. The density argument in Proposition 2 uses irreducibility of uv = y₁^{2g+1} + y₁, which is checked directly.

## Open questions

1. Is there an NP-complete set with δ = 1? A negative unconditional answer would be a geometric constraint on NP-hard sets of exactly the kind sought; a positive one kills the dimension route at its first nontrivial level.
2. Is δ bounded on NP?
3. Can every S be given an equivalent representation with non-special generic witness fibre (done here for S = N)?
4. Characterise δ(S) ≤ 1.

## Credits

C. L. Siegel; K. Manders and L. Adleman; A. K. Lenstra, H. W. Lenstra and L. Lovász; E. Landau; M. Agrawal, N. Kayal and N. Saxena; F. Campana.
