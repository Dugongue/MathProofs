# The special-linear charge under change of scalars: what moves between fields and rings, and what never does

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135: is special-linear 3-tensor isomorphism TI_SL polynomial-time reducible to ordinary TI?) remains open over every field.** This package asks whether OQ 1.9 over a finite field F_q can be moved to another field or ring where it is easier: an extension F_{q^k}, the algebraic closure, a rational function field F_q(t), a lift such as F_q[ε]/(ε²) or ℤ/p², or a valued field. It proves the transfers that exist, and a conservation law showing that none of them can turn the hard part of the problem into an easy one.

## Setting

n ≥ 3; G = GL_n³ acts on n×n×n tensors; χ(g) = det g₁·det g₂·det g₃. Z = {(aI, bI, cI) : abc = 1}. T is *strongly rigid over a field F* if its F-automorphism group is Z(F). For strongly rigid T and T′ = g₀T the charge c(T,T′) is the class of (det g₀,₁, det g₀,₂, det g₀,₃) in

  Q_F = (F^*)³ / {(a^n, b^n, c^n) : abc = 1},   1 → (F^*/F^{*n})² → Q_F →^χ F^* → 1,

and TI_SL(T,T′) holds iff c = 1. The left term is the **Kummer part**, F^* is the **geometric part** (RigidTensorSpecialLinearCharge, DeterminantChargeLangDescent, RigidChargeSplittingAndKummerConservation in this repository). Over F_q the Kummer part is (ℤ/γ)², γ = gcd(n, q − 1).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Descent along regular extensions.** Let F be finite and K ⊇ F any field in which F is algebraically closed (e.g. F(t), F((t)), any function field over F). For every tensor T, T′ over F (no rigidity) and every smooth F-subgroup H ≤ GL_n³ (GL³, SL³, Sp, O, …): T ≅_H T′ over K iff over F. The same holds for infinite F and K = F(t₁, …, t_m). So OQ 1.9 over F is literally OQ 1.9 over K restricted to F-rational inputs, and Q_F embeds in Q_K; every valuation of K is trivial on the image. | proved |
| 2 | **n-th powers in the degree-n extension.** Every element of F_q^* is an n-th power in F_{q^n} (hence in F_{q^{mn}} for all m ≥ 1). | proved (lifting-the-exponent) |
| 3 | **Base change kills exactly the Kummer part.** If T is strongly rigid over E = F_{q^{mn}} and T, T′ are F_q-rational, then TI_SL,E(T,T′) ⟺ TI_{F_q}(T,T′) ∧ χ(g₀) = 1. So the geometric part of OQ 1.9 over F_q *is* TI_SL over F_{q^{mn}} on F_q-rational pairs. | proved (Hilbert 90) |
| 4 | **TI over an extension reduces to TI over the base.** TI over F_{q^k} reduces to TI over F_q by a Las Vegas polynomial-time many-one reduction (trace form, field-multiplication and module gadgets, O(log k) projective marks on random elements to kill the Galois twist). Under this map the F_{q^k}-charge goes to the F_q-charge by the norm. | proved modulo the tensor-system compiler (CGQTZ Thm 4.1, checked over every field in NormChainReductionForSpecialLinearTI) |
| 5 | **Transfer down the tower.** If TI_SL ≤ TI holds over F_{q^{mn}} on strongly rigid tensors (any one m ≥ 1), then the geometric part over F_q reduces to TI over F_q on F_q-pairs that are strongly rigid over F_{q^{mn}}. If moreover gcd(n, q − 1) = 1, OQ 1.9 itself over F_q follows on those pairs. In particular, for n×n×n tensors the coprime regime gcd(n, q−1) = 1 over **small** fields is implied by OQ 1.9 over **large** fields of size q^{mn}. | proved (from 2–4) |
| 6 | **Lifts to F_q[ε]/(ε²) and ℤ/p².** For a lift T of a strongly and infinitesimally rigid T₀ (p ∤ n), Aut_R(T) = Z(R) and Q_R = Q_{F_q} × (F_q, +). The new additive coordinate U is Σ tr X_i for a transporter g₀(1 + εX). TI_SL over R ⟺ TI_R ∧ [F_q-charge of the reductions = 1] ∧ U = 0. Constant lifts give exactly the F_q problem. On pairs with equal reductions, U is linear algebra. In general d·U is the additive part of f(T′)/f(T) for any semi-invariant f of degree dn (p ∤ d, f(T₀) ≠ 0). No polynomial reader of U of degree < (1 − ρ)q − 1 exists (ρ = density of non-rigid tensors). | proved |
| 7 | **Orthogonality.** Hom(Q_{F_q}, (F_q,+)) = 0 = Hom((F_q,+), Q_{F_q}). The p-primary part added by lifting carries no information about the F_q-charge, and conversely. | proved (orders coprime) |
| 8 | **Kummer conservation under change of coefficients.** Every homomorphism ψ: F^* → F′^* induces a map Q_F → Q_{F′} that sends the Kummer part into the Kummer part. Base change, regular extension, Weil restriction (norm), constant lift and reduction are all of this form. Hence no composite of these moves followed by any reader of the geometric part of the target can decide a Kummer class of F_q. This extends the algebraic-construction conservation theorem of RigidChargeSplittingAndKummerConservation from one field to all changes of field. | proved |
| 9 | **Torsion invisibility.** Any homomorphism from Q_{F_q} (finite) to the unit group of a valued field lands in roots of unity, so every absolute value, archimedean or not, is 1 on it. Every capacity-type covariant (archimedean, p-adic, t-adic; see SpecialLinearTensorIsomorphismOverInfiniteFields) is constant on images of F_q-charges. | proved |

## What this settles and what it does not

- **Settled.** Exactly which transfers exist. The geometric part over F_q is TI_SL over F_{q^{mn}} on rational pairs (Result 3), and OQ 1.9 over F_{q^{mn}} implies it (Result 5). Function fields, the algebraic closure and lifts contain the F_q problem unchanged as a slice (Results 1, 6). No change of field or ring converts the Kummer part into a geometric one (Result 8), and no valued field makes the F_q-charge visible to absolute values (Result 9).
- **Not settled.** OQ 1.9 itself, on any new class over F_q. Result 5 is a conditional transfer, from large fields to small. Because the reverse direction (Weil restriction) acts by the norm, Result 5 cannot be inverted (Result 8). The Kummer part over F_q with gcd(n, q − 1) > 1 is untouched by every move here.
- **Consequence for the residual.** Over finite fields, the rigid-core OQ 1.9 splits as follows. One piece is the geometric part, transferable to any field of size q^{mn}. The other is the Kummer part, which is local to F_q and cannot be transferred. This is the arithmetic node of the reduction tree. The no-route statement is at the level of the transfer grammar: base change, regular extension, Weil restriction and lifts, together with any coefficient homomorphism.

## Prior art

- Lang's theorem, Hilbert 90, Kummer theory: classical. The geometric/Kummer split and "the Kummer part is what finite extensions forget" are in DeterminantChargeLangDescent (Theorem 2). Results 2–3 make that statement exact on the rigid core, and turn it into a reduction.
- TI over an extension field versus TI over the base: we did not find Result 4 stated. It is a routine use of the compiler of Chen–Grochow–Qiao–Tang–Zhang (Theorem 4.1, after Futorny–Grochow–Sergeichuk 2019).
- MethodEliminationLadderForSpecialLinearTI (tower theorem) proves the dynamic counterpart of Result 8. Field-uniform procedures whose TI queries have connected automorphism schemes are base-change stable, so they cannot read the Kummer part. It uses Lemma 2 (or an equivalent extension degree). Result 5 is the field-transfer edge into the GEO leaf of SpecialLinearTensorIsomorphismReductionTree.
- Capacities over valued fields: SpecialLinearTensorIsomorphismOverInfiniteFields. Algebraic-construction Kummer conservation: RigidChargeSplittingAndKummerConservation. Local–global aspects: ArithmeticChargeOfConnectedTensorStabilisers (Ш¹(K, μ_n)², good primes) and the companion GlobalSpecialLinearTensorIsomorphismByReductionModPrimes.

## Open questions

1. A converse to Result 5: does the geometric part over F_{q^{mn}} reduce to data over F_q by any route other than the norm?
2. A Kummer reader over F_q that is not a coefficient homomorphism. By Result 8 it must leave the transfer grammar. By RigidChargeSplittingAndKummerConservation Prop. 4 it must be non-algebraic.
3. Strong rigidity over F_{q^n} of almost all F_q-rational tensors for small q. Generic geometric rigidity is known for n ≥ 7 by a dimension count (CoprimeInvariantDegreesOfCubeTensors); the uniform small-q count is not.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9; Theorem 4.1). V. Futorny, J. A. Grochow, V. V. Sergeichuk (the compiler). S. Lang; D. Hilbert; E. Kummer; J. T. Schwartz and R. Zippel. Earlier packages in this repository as cited above.

Proofs: [Proof.md](Proof.md).
