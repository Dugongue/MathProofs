# Poincaré duality and first Whitehead pairings: CP²#CP² is the only highly connected number-ring target

**Status.** Informal, not independently audited. Full proofs are in [Proof.md](Proof.md).

## Which problem of Manin's paper this addresses

This package concerns Manin, *Rational homotopy type and computability*, arXiv:2007.10632v3, §8, where the extension problem for CP²#CP² is identified with Hilbert's tenth problem over ℤ[i] via Example 7.6. The paper then says that "one can construct similar (though perhaps less natural) examples for other number rings".

Below we classify the bilinear maps that arise from manifolds whose first rational relation lies in the top degree. Duality then forces the pairing to be "everything modulo one tensor". As a result, CP²#CP² cannot be generalised in this natural class: among highly connected manifolds the only ring of integers that occurs is ℤ[i], and it occurs only in dimensions 4, 8 and 16. Other number rings need relations below the top degree. The packages [WhiteheadPairingRealisation](../WhiteheadPairingRealisation/README.md) and [HomogeneousSpaceWhiteheadPairings](../HomogeneousSpaceWhiteheadPairings/README.md) supply those, and they also cover Remark 7.11.

Notation and the equivalence ∼ follow [WhiteheadPairingRealisation](../WhiteheadPairingRealisation/README.md). W_M denotes the first Whitehead pairing. μ_R denotes the multiplication of a commutative ring R with 1 that is free of rank r over ℤ.

## Results

**Proposition 1 (top-degree constraint).** Let M be a closed oriented simply connected n-manifold whose first rational relation is in degree n = d + 1. Then in every bidegree (a, b), the rational kernel of W_M^{a,b} on π_a ⊗ π_b ⊗ ℚ is the part forced by graded symmetry plus at most one further line. Graded symmetry forces Λ² when a = b is even, Sym² when a = b is odd, and nothing when a ≠ b.

Consequently, suppose W_M^{a,b} ∼ μ_𝒪 for an order 𝒪 of degree δ in a number field. Then either a ≠ b and δ = 1, or a = b is even and δ ≤ 2.

**Theorem 2 (highly connected manifolds).** Let M be a closed (a−1)-connected 2a-manifold with a ≥ 2, let r = b_a(M), and let G be its intersection matrix on H^a. Then W_M is the quotient of ℤ^r ⊗ ℤ^r by a saturated kernel N_M, as follows:
- **a even, r ≥ 2:** d = 2a − 1, κ = 2, and N_M = {X : X + Xᵀ ∈ ℚG}. Rationally, N_M = Λ² ⊕ ℚG.
- **a odd, r ≥ 4:** N_M = {X : X − Xᵀ ∈ ℚG}, where G is the symplectic form. Rationally, N_M = Sym² ⊕ ℚG.

For a odd and r = 2 there is no relation in degree 2a; in that case M is rationally S^a × S^a.

**Theorem 3 (which rings).** For M as in Theorem 2, W_M ∼ μ_R for some commutative ring R of rank r if and only if a is even, r = 2, and (G, R) is one of the following:

| intersection form | ring R | discriminant | 4-manifold |
|---|---|---|---|
| ±I₂ | ℤ[i] | −4 | CP²#CP² |
| H (even, indefinite) | ℤ × ℤ | 1 | S² × S² |
| ⟨1⟩ ⊕ ⟨−1⟩ | ℤ[C₂] = ℤ[x]/(x² − 1) | 4 | CP²#(−CP²) |

The invariant used in the proof is the binary form det restricted to the kernel lattice N. On N_R this is the norm form of R. On N_M it is a² + b², −xy or b² − a² respectively.

**Corollary 4 (complete invariant at r = 2).** For b₂ = 2, the ∼-class of W_M determines the intersection form of a closed simply connected 4-manifold up to sign. By Freedman's classification (cited by name, not opened) it therefore determines M up to homeomorphism and orientation, except for the Kirby–Siebenmann ambiguity on odd forms.

For every r, under symmetric equivalence (P = Q), W_M determines ±G up to congruence.

**Corollary 5 (Remark 7.11 and Hopf invariant one).** Among highly connected 2a-manifolds:
- the pairing is square, meaning p = r, only when r = 2;
- it has full rank in every direction, which is Manin's "most difficult" class, exactly when G is definite, that is, for ℤ[i].

A definite or odd form requires a class with x ∪ x odd. That gives a map of Hopf invariant one, so a ∈ {2, 4, 8} by Adams (cited by name, not opened). Hence:
- the ℤ[i] targets in this class are exactly CP²#CP², HP²#HP² and OP²#OP², up to homotopy of the relevant skeleton and orientation;
- ℤ[C₂] occurs only in the same three dimensions;
- ℤ × ℤ occurs in every even a, via S^a × S^a.

**Corollary 6.** No ring of integers of a number field other than ℤ[i] is the first pairing of a highly connected manifold. No ring of integers of degree ≥ 3 is the first pairing of any closed manifold whose first relation is in the top degree. Manin's CP²#CP² example therefore admits no "natural" generalisation of this kind to other number rings. Every other number ring needs a target whose relations lie strictly below the top degree; such targets exist, and are explicit, in the two companion packages.

## Prior art and credits

- Manin, §8, gives CP²#CP² ↔ ℤ[i].
- The relevant facts about π₃ of simply connected 4-manifolds are classical. That π₃ is Γ(H₂) modulo the attaching class is due to Whitehead, "A certain exact sequence" (cited by name, not opened). Only the rational form is used here.
- The classification of rank-2 unimodular forms is elementary; Serre's classification of indefinite forms is cited by name.
- The identification of these three rings with the three rank-2 forms appears to be new, but it is elementary.

## Open questions

1. In Proposition 1, for closed manifolds that are not highly connected, the extra line need not be unimodular with respect to π_a/T. Which quadratic orders occur there? For example, does ℤ[√−3] occur for some 8-manifold with first relation in degree 8?
2. For r ≥ 3 and independent P ≠ Q, does the ∼-class of W_M determine ±G? The proof here uses P = Q, apart from r = 2.
