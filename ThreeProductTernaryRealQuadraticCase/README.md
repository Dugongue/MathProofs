# Three product constraints with five arguments: the real quadratic case is decidable, without any Riemann hypothesis

Status: **written proof, not independently audited; conditional results depend on the cited GRH statements** (there
are none in this package: every result is unconditional). See [Proof.md](Proof.md).

H_3 asks for integer solutions of a linear system plus three constraints l·l' = l''. The stratum

    γpq = L(x) + c₁,   Q₃(x) = αp + βq + c,   (p, q, x) in a lattice coset, x ∈ Q³,

(Q₃ a nondegenerate indefinite isotropic ternary form, discriminant d) has fibres over q that are ternary quadrics
Q₃(Y) = h(q), h(q) = βq³ + cq² + (αc₁/γ)q + K, carrying a genuine integral Brauer–Manin obstruction. The packages
ThreeProductTernaryFibresDecidable and ThreeProductTernaryRealPlace decided it for α ≠ 0 except when
h = q^j ρ w(q)² with j even and Q(√(−dρ)) real quadratic. This package closes that case.

## Results

| Statement | Status |
|---|---|
| The open case consists of three shapes: h = ρ, h = ρ(q − a)² (a ≠ 0), h = ρq². On every fibre the Brauer class is the single quaternion algebra (B(Y, u), δ), δ = −dρ > 0, with fixed real quadratic splitting field | PROVED |
| Shape h = ρ(q − a)²: an inert prime ℓ of Q(√δ) dividing q − a makes the class take both values on ℓ-adic integral points; choosing q ≡ a (mod ℓ) by Dirichlet kills the obstruction. Solvable iff an exceptional fibre (an H_2 instance) is solvable or every local condition at the finitely many bad primes holds | PROVED, given Colliot-Thélène–Xu |
| Shapes h = ρ and h = ρq²: the class has invariant 0 at every place outside an explicit finite set D, at every admissible local point, whatever q. Solvable iff an exceptional fibre is solvable or there are admissible local data at the primes of D whose invariants sum to 0 — a decidable Brauer–Manin condition supported on D | PROVED, given Colliot-Thélène–Xu |
| The condition is genuine: x₂ = pq, x₃² + x₁x₂ = p + 2 with p ≡ 3 (mod 8) is locally solvable everywhere and has no integer solution (every odd prime dividing p is ≡ ±1 mod 8) | PROVED |
| Corollary: every instance of the stratum with α ≠ 0 (or β ≠ 0) and h ≢ 0 is decidable | PROVED, given Colliot-Thélène–Xu |
| No form of the Riemann hypothesis is needed anywhere in the three ternary-fibre packages; neither the Lean-verified Dirichlet GRH nor the announced ERH changes the decidability status of the stratum | PROVED (inspection of the proofs) |

## Known vs new

Known: strong approximation with Brauer–Manin obstruction for integral points on quadrics (Colliot-Thélène–Xu),
the fibration-method device of a place where the class takes both values, decidability of Q_ℓ. New: the
classification of the residual case into three shapes, the steering prime for h = ρ(q − a)², the vanishing of all
invariants off D for h = ρ and h = ρq², and the resulting decision procedure.

## Weakest step

The quoted Colliot-Thélène–Xu theorem and generator of Br X/Br Q (used exactly as in the two earlier packages); and
Lemma 2.1 for h = ρq² at primes dividing q (a square-class computation for Q₃ ≅ H ⊥ ⟨λ⟩, λ ≡ −d).

## Open questions

- h ≡ 0 (fibres are cones): in coordinates λy² = p(α − κqs) with (p, q, s, y) in a lattice coset.
- α = β = 0: product conditions on integral points of one fixed ternary quadric.
- The other one-relation configurations of H_3; H_3 itself.

## Credits

- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 145, 2009, arXiv:0712.1957).
- Dirichlet; Hensel; Hilbert reciprocity; J. Ax, S. Kochen and Yu. Ershov.
- Fibration method: Colliot-Thélène, Skorobogatov, Swinnerton-Dyer; Harari's formal lemma. No priority is claimed for methods.
- Context: L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026; L. Alpöge and
  coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. Neither is used in the proofs.
- Builds on ThreeProductTernaryFibresDecidable, ThreeProductTernaryRealPlace, FreeThreeProductSystemsDecidable.
