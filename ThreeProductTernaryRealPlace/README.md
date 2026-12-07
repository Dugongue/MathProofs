# ThreeProductTernaryRealPlace

**Status: written proof, not independently audited.** See [Proof.md](Proof.md).

## Question

H_3 asks for integer solutions of a linear system plus three product constraints. Consider the stratum with one linear relation among the arguments:

    γpq = L(x) + c₁,   Q₃(x) = αp + βq + c,

with x ∈ Q³ and Q₃ a nondegenerate ternary form. The fibres over q are affine ternary quadrics. Their integral points obey a genuine Brauer–Manin obstruction.

The package `ThreeProductTernaryFibresDecidable` decided this stratum when the fibre discriminant h(q), after removing its power q^j, is not a constant times a square. It left open the "constant splitting field" case h = q^j·ρ·w(q)², where its auxiliary-prime trick is unavailable.

## Results

| Statement | Status |
|---|---|
| **Lemma 1.** On a real two-sheeted ternary quadric with imaginary splitting field, the Brauer class (B(Y, v), −dn), with v isotropic, takes both local values: one on each sheet. | Proved |
| **Theorem.** With α ≠ 0 and h = q^j ρ w², if j is odd, or if j is even and −dρ < 0, then: solvable ⇔ an exceptional fibre is solvable or all local conditions at the finitely many bad primes hold. There is no Brauer–Manin condition left, because the sign of the fibre parameter q is chosen to make the splitting field imaginary, and the real place absorbs the obstruction. | Proved, given Colliot-Thélène–Xu |
| **Corollary.** Every instance with odd j is decidable (e.g. K = 0, c₁ ≠ 0; or c₁ = c = K = 0). So is every even-j instance with −dρ < 0 (e.g. h constant with −dK < 0). Together with the earlier package, the only undecided α ≠ 0 instances have even j and a real quadratic constant splitting field Q(√(−dρ)). | Proved (same input) |
| **Lemma 2.** In the real-quadratic sub-case K = c₁ = β = 0, the local invariant at inert primes is the parity of v_ℓ(p). This is a first step towards a reciprocity law. | Proved |
| Even j with −dρ > 0 a non-square; α = β = 0; other one-relation configurations. | Open |

## Open questions

- The real quadratic constant-splitting-field case. The obstruction is then supported at inert primes of the fixed field Q(√(−dρ)) dividing B(Y, v). Can its parity be steered through the free variable p, as q was steered here, or is it a genuine reciprocity condition?
- α = β = 0: product conditions on integral points of one fixed ternary quadric.

## Credits

- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 145, 2009): strong approximation with Brauer–Manin obstruction for integral points on quadrics, and the form of the Brauer generator.
- Dirichlet; Hilbert reciprocity; J. Ax, S. Kochen and Yu. Ershov.
- The device of using a place where the Brauer class takes both values comes from the fibration method of Colliot-Thélène, Skorobogatov, Swinnerton-Dyer and Harari. No priority is claimed for the method.
- Builds on `ThreeProductTernaryFibresDecidable` and `FreeThreeProductSystemsDecidable`.
