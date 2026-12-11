# Charge transport into a fixed orbit: why fixed-object universality does not concentrate OQ 1.9

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135; does special-linear tensor isomorphism TI_SL reduce to TI?) remains open.**

## The question

The Manin programme's fixed-object universality (package FixedObjectUniversalityForDecisionProblems) puts the whole difficulty of a decision problem into one fixed object, with only the markings varying. Is there an analogue for OQ 1.9? One would want a single explicit tensor T* (or a family T*_n), or a single fixed orbit, such that TI_SL ≤ TI holds iff it holds on that orbit. Or a universal fixed charge problem.

## Answer

The difficulty can be relocated but not concentrated, and every algebraic way of relocating it is classified.

| # | Statement | Status |
|---|---|---|
| Thm 1 (fixed-orbit transport) | G connected acting on affine space (or any factorial affine variety with trivial units). Φ is an algebraic G-equivariant map (along ρ : G → G′) from a nonempty open U into a **single** G′-orbit. Then the fixed-orbit charge c(Φ(x)) is equivariant, lies in one component, and is a ratio of semi-invariant polynomials character by character (up to a p^e-th power in characteristic p). A pair (x, g₀x) delivers only the algebraic characters ψ(g₀). Component-group parts of the charge are never transported | proved |
| Cor 2 (OQ 1.9) | Only (d_1d_2d_3)^e is transported. If gcd(n, q − 1) > 1, no algebraic fixed-orbit transport decides TI_SL on any strongly rigid orbit. If gcd(n, q − 1) = 1, algebraic fixed-orbit universality exists and is the same thing as evaluating a semi-invariant ratio f(T′)/f(T) of weight prime to q − 1. Oracle-free it breaks the Ji–Qiao–Song–Yun pseudorandom-action assumption; with a TI oracle it is exactly the open cell of CoprimeInvariantDegreesOfCubeTensors | proved (the PRA consequence is cited from GeometricChargeInvariantsOfThreeTensors, Thm 7) |
| Cor 3 | Alternating forms and class-2 exponent-p groups: only characters d_V^a d_W^b with na + 2mb = 0 are transported. The finite rest of the SL(V)×SL(W) charge is not | proved |
| Cor 4 | GL_n on matrices: det is a cheap algebraic transport into k^×, so the refinement is trivial. This is the only shape algebraic fixed-orbit universality can take | proved |
| Prop 5 (fixed object + marks) | The fixed-object slice at T* of an N-versus-G question is the N-versus-G question for Aut(T*) ⊵ Aut(T*) ∩ N acting on the marks | proved (one line) |
| Cor 6 | Slices of OQ 1.9 are governed by Aut(T*). Rigid T*: torus problem, no universality. Unit tensor: Aut = {(D_1P, D_2P, D_3P) : D_1D_2D_3 = I} (elementary proof over every field), markable, special ≤ ordinary for q ≤ poly(n). T* = 0: the whole question (tautology). Matrix multiplication ⟨k,k,k⟩: q^{O(√n)} queries (remark, relies on the classical description of its symmetry group) | proved except the matrix-multiplication remark |
| §4 | Why the Manin method does not transfer: the special-linear condition enters through the homomorphism π, an **affine** interface in the sense of the affine-ceiling theorem (Theorem C of FixedObjectUniversalityForDecisionProblems), and Theorem 1 shows that algebraic transport keeps it affine. Fixed-object universality needs a bilinear interface with both arguments unknown | structural explanation, not a theorem about all reductions |

## Outward-general content

Theorem 1 holds for every connected group acting on affine space. Its corollaries:
- (i) OQ 1.9: the Kummer part is never transported, and the geometric part is transported only as a semi-invariant ratio.
- (ii) Alternating forms and class-2 groups: the same, with the constraint na + 2mb = 0.
- (iii) The trivial cases, such as det for GL_n on matrices, are exactly the cases where the transport is a cheap semi-invariant.

It is a fixed-orbit form of Kummer conservation (RigidChargeSplittingAndKummerConservation, Theorem 2). There the target orbit varies with the construction. Here it is fixed, and the transport map itself is forced to be a semi-invariant ratio.

## For the decomposition of OQ 1.9

On the generic rigid core with gcd(n, q − 1) = 1, the "speck" can be taken to be one fixed object: the 1×1×1 orbit k^× reached through one fixed semi-invariant f. OQ 1.9 there is "can a TI oracle evaluate f(T′)/f(T) under the orbit promise?". When gcd(n, q − 1) > 1, no fixed orbit reached algebraically suffices. The Kummer residue (Z/gcd(n, q − 1))² needs a non-algebraic reader.

## Prior art

GIT facts used: units of a UFD, connected groups fix boundary divisors, and semi-invariants have characters. All are standard; see Popov–Vinberg, Invariant Theory, for semi-invariants. Kummer conservation and the geometric/Kummer split are from our packages RigidChargeSplittingAndKummerConservation and DeterminantChargeLangDescent. The unit-tensor symmetry group is classical; the elementary proof is included. The same description appears as edge M of SpecialLinearTensorIsomorphismReductionTree (same round), which treats unmarked concise rank-n cubes; the marked slice here is a different problem. We found no earlier statement of Theorem 1 in this form. It is routine for invariant theorists.

## Open questions

1. Non-algebraic fixed-orbit transports, for example finite-group semi-invariants of polynomial size with a Kummer character. Their existence is the open question (b) of RigidChargeSplittingAndKummerConservation.
2. Is there a slice T* with nontrivial, non-markable Aut(T*) on which special ≤ ordinary can be proved? Matrix multiplication is the natural test case.
3. A converse to §4: does every fixed-object-universal orbit refinement need a bilinear (non-abelian) interface?

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9); Z. Ji, Y. Qiao, F. Song, A. Yun (pseudorandom group actions); V. L. Popov, E. B. Vinberg (invariant theory); H. F. de Groote (symmetries of matrix multiplication); our packages FixedObjectUniversalityForDecisionProblems, RigidChargeSplittingAndKummerConservation, RigidTensorSpecialLinearCharge, GeometricChargeInvariantsOfThreeTensors, CoprimeInvariantDegreesOfCubeTensors, NormalSubgroupOrbitLaw.

Proofs: [Proof.md](Proof.md).
