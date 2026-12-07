# What an atom forbids: necessary conditions for positive transitive operators

Status: written proof, not independently audited.

Setting: an infinite-dimensional Banach lattice with at least one atom (ℓᵖ, Lᵖ[0,1] ⊕ ℂ, …), and a positive operator T with no nontrivial closed invariant subspace. Whether such T exists is open (on ℓᵖ this is the question of Abramovich, Aliprantis and Burkinshaw). On atomless Lᵖ[0,1] it exists: Tradacete (Hexagon 2612.00658) for p = 2, and the companion package *PositiveTransitiveOperatorsOnLp* for 1 ≤ p < ∞.

| Result | Statement | Basis |
| --- | --- | --- |
| Lemma 1 (atom dichotomy) | At an atom e, either e*(Tᵏe) = 0 for all k ≥ 1, and then there is a nontrivial closed invariant ideal (no quasinilpotence needed), or some power Tᵏ dominates c·e ⊗ e* with c > 0. | Elementary. |
| Theorem B | On any Banach lattice of dimension ≥ 2 with an atom, a positive operator that is locally quasinilpotent at some x₀ > 0 has a nontrivial closed invariant ideal. | Lemma 1 makes T compact-friendly; then the Abramovich–Aliprantis–Burkinshaw theorem applies. On ℓᵖ this is their 1993 theorem. Likely known to specialists in this generality; no priority claimed. |
| Theorem C | A positive transitive operator on an infinite-dimensional Banach lattice has r_ess(T) = r(T). With an atom, r_ess(T) = r(T) > 0. | Standard spectral theory of positive operators, plus Lemma 1. |
| Corollary C1 | With an atom, no positive Riesz, power-compact, or (quasinilpotent + compact) operator is transitive. | Theorem C. |
| Corollary C2 | If T is positive and transitive and 0 ≤ S ≤ T with T − S compact, then r(S) = r(T). In ℓᵖ, every compression to a cofinite set of coordinates keeps the spectral radius. | Theorem C. |
| Theorem D (block form at an atom) | For T = [[A,u],[φ,μ]] on F ⊕ ℂe: u, φ ≠ 0, r(T) = r(A) = r_ess(A) > μ, and Σφ(Aᵏu)r(A)^{−k−1} ≤ r(A) − μ. | Schur complement on (r(T), ∞) plus Theorem C. |
| Corollary D1 | Coupling ρI + Q (Q ≥ 0 quasinilpotent, e.g. Tradacete's operator) to an atom by positive rank-one maps never gives a transitive operator. This closes the natural route to L²[0,1] ⊕ ℂ. | Theorem D. |

Proofs: [Proof.md](Proof.md).

## Open questions
- Existence on ℓ² and on L²[0,1] ⊕ ℂ. Any example must not be locally quasinilpotent anywhere, must have r_ess = r > 0, and its compression to the band complementary to the atom must have the same spectral radius and a bounded u-to-φ resolvent there.
- A Metzler-type route: T = λI + R with R quasinilpotent and transitive and λI + R ≥ 0. Finite nilpotent Metzler approximants cannot contain a cycle through the atom (by Perron–Frobenius on its class). So such R could only arise as a limit with no finite-stage cycles.

## Credits
- Y. A. Abramovich, C. D. Aliprantis, O. Burkinshaw: invariant subspaces of operators on ℓᵖ (J. Funct. Anal. 115, 1993) and compact-friendly operators (J. Funct. Anal. 124, 1994). See also Abramovich–Aliprantis, *An Invitation to Operator Theory* (AMS, 2002), Thm 10.55.
- H. H. Schaefer, *Banach Lattices and Positive Operators* (r(T) ∈ σ(T) for positive T).
- P. Tradacete, *A positive operator on L²[0,1] without nontrivial closed invariant subspaces*, Hexagon 2612.00658, which motivates the atomless/atomic contrast.
