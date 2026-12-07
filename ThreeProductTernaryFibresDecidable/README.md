# Three product constraints with five arguments: deciding ternary fibres by moving the Brauer class

Status: written proof, not independently audited. See [Proof.md](Proof.md).

H_3 asks for integer solutions of a linear system plus three constraints l·l' = l''. Instances whose six arguments
are independent are decidable (package FreeThreeProductSystemsDecidable). With one linear relation among the
arguments, fibres become affine quadrics in three variables, where integral points obey a genuine Brauer–Manin
obstruction. This package decides the main such stratum.

## Results

| Statement | Status |
|---|---|
| Stratum γpq = L(x) + c₁, Q₃(x) = αp + βq + c with x ∈ Q³, Q₃ a nondegenerate ternary hyperplane section of the split quaternary form: decidable whenever α ≠ 0 and the fibre discriminant polynomial h(q) = βq³ + cq² + (αc₁/γ)q + K, with its power of q removed, is not a constant times a square (and symmetrically in p) | proved, given Colliot-Thélène–Xu strong approximation with Brauer–Manin obstruction |
| In particular all instances with αβ ≠ 0 and L anisotropic for the adjoint form (generic case) are decidable | proved (same input) |
| Key lemma: if v_r(h(q)) is odd at a prime r outside the bad set, the Brauer class of the fibre takes both local values on r-integral points, so the obstruction vanishes | proved |
| Choice of fibres: Schur's theorem gives an auxiliary prime r and a residue class of Dirichlet primes P with v_r(h(gP)) = 1 | proved |

## Open questions

- The constant-splitting-field case h = q^j·c·w(q)² (for example h constant), where the Brauer–Manin condition is a
 genuine condition on the fibre.
- α = β = 0: product conditions on integral points of one fixed ternary quadric.
- The other one-relation configurations (relation through p or q, rank-2 restriction, the three-pair stratum).

## Credits

- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 145, 2009): strong approximation with Brauer–Manin obstruction for integral points on quadrics.
- I. Schur (1912), Dirichlet, Hensel; J. Ax, S. Kochen and Yu. Ershov (decidability of Q_ℓ).
- The fibration method of Colliot-Thélène, Skorobogatov and Swinnerton-Dyer, and Harari's formal lemma, for the idea of choosing fibres where the Brauer class is harmless.
