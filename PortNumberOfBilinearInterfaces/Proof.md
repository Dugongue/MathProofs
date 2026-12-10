# The port number of a bilinear interface: proofs

Status: informal, not independently audited. Universality statements use DPRM, J. Robinson's identity and, where stated, RankLawForIntegralBilinearForms Theorem 2.1. Decidability statements are quoted from the packages named.

## 0. Interfaces with several observations

R is an integral domain with fraction field K. A *scalar-observation interface* is 𝔅 = (R; U = R^m, V = R^n; 𝒢) with 𝒢 a finite family of bilinear forms G : U × V → R (the *observations*). An instance has unknown rows u_i ∈ U, unknown columns v_j ∈ V, constant rows and columns (fixed elements of U, V written into the instance) and *one-term* equations G(u, v) = κ, one observation per equation. A single form (|𝒢| = 1) is the setting of round one (matrix completion with a pinned frame, RankLaw); a vector-valued map B : U × V → R^s observed one coordinate at a time is the family of its coordinate forms. Equations that pin the whole vector B(u, v) at once (*full-value* equations, e.g. prescribed commutators in a class-two group with γ_2 of rank ≥ 2) are not of this kind; see §6.

Variants used for comparison: *t-term* systems (Σ_{k ≤ t} a_kG_k(u_{i_k}, v_{j_k}) = κ) and *d-linear* interfaces (forms in d arguments, one unknown per argument).

## 1. Gates, links, read-outs, ports

All slices below are affine subspaces over K; integer points are taken at the end (§3).

**Realisable slices.** For G ∈ 𝒢 let Φ^U_G = {G(·, k) : k ∈ V} ⊆ U^* and Φ^V_G = {G(k, ·) : k ∈ U} ⊆ V^*. An affine subspace a + P of U is *realisable* if P^⊥ ⊆ U^* (modulo the common left radical) is spanned by elements of ⋃_G Φ^U_G: then a + P is cut out by equations of the instance against constant columns. Same for V.

**Link.** A one-parameter row slice a + Kp and a one-parameter column slice b + Kq are *linked* by G ∈ 𝒢 if

  G(p, q) = 0,  G(p, b) ≠ 0,  G(a, q) ≠ 0.

Then G(a + tp, b + sq) = G(a, b) + tG(p, b) + sG(a, q) is affine in (t, s) and defines a bijection t ↦ s (over K).

**Gate.** A *gate* under G ∈ 𝒢 is a one-parameter row slice a + Kp and a two-dimensional column slice b + Q (the *carrier*) with G|_{U×Q} of rank 2; or the mirror image (row carrier). Choosing q_2 spanning ker G(p, ·)|_Q and q_1 with G(p, q_1) = 1,

  G(a + xp, b + yq_1 + wq_2) = G(a, b) + x G(p, b) + y G(a, q_1) + w G(a, q_2) + xy,  G(a, q_2) ≠ 0.

So a prescribed value forces w = (affine in x, y) − xy/G(a, q_2): one product of two unknowns with a separate output. The *ports* are x, y, w.

**Read-out.** A functional φ ∈ Q^* is *readable* on the carrier b + Q if there are G ∈ 𝒢 and a realisable row slice a′ + Kp′ with G(p′, Q) = 0, G(p′, b) ≠ 0 and G(a′, ·)|_Q = φ: then G(a′ + tp′, b + q) = G(a′, b) + tG(p′, b) + φ(q) is an affine link between the fresh parameter t and φ(q). RO(b + Q) is the span of the readable functionals.

**Port number.** The port x is always linked when rank G ≥ 2 (Lemma 1.2). The port number of a gate is 1 + dim RO(b + Q) ∈ {1, 2, 3}, and π(𝔅) is the maximum over realisable gates (both orientations), or 0 if there is no gate (all forms of rank ≤ 1).

### Lemma 1.1 (what one observation reads)
Let b + Q be a realisable carrier and μ ∈ 𝒢 with right radical K_μ = {v : μ(·, v) = 0}. If dim(Q/(Q ∩ K_μ)) < rank μ, then for b outside a proper subspace μ reads exactly the functionals vanishing on Q ∩ K_μ; otherwise μ reads nothing. Rank-one observations read nothing.

*Proof.* μ(a′, ·)|_Q ranges over the functionals on Q that vanish on Q ∩ K_μ (the image of U in V^* under μ is K_μ^⊥). A partner p′ needs μ(p′, Q) = 0 and μ(p′, b) ≠ 0, i.e. the left annihilator ^⊥Q of Q under μ must not be contained in ^⊥b. Modulo the radicals μ is a perfect pairing of dimension ρ = rank μ, so dim ^⊥Q = ρ − dim(Q/(Q ∩ K_μ)), and ^⊥Q ⊄ ^⊥b holds for b outside the proper subspace Q + K_μ iff this dimension is positive. If rank μ = 1 and dim(Q/(Q ∩ K_μ)) < 1, then Q ⊆ K_μ and the readable functionals are 0. Realisability of the partner slice a′ + Kp′: its annihilator is spanned by the functionals μ(·, k) (k ranging over a complement), which are in Φ^U_μ. ∎

### Lemma 1.2 (the input port)
If rank G ≥ 2, the row slice of any gate under G is linked to some column slice.

*Proof.* G(p, ·) and G(a, ·) are independent on Q, hence on V. Take q′ ∈ ker G(p, ·) ∖ ker G(a, ·) and b′ ∉ ker G(p, ·). ∎

### Theorem 1.3 (single forms)
If 𝒢 = {G}, then π = 0 if rank G ≤ 1, π = 1 if rank G = 2, π = 3 if rank G ≥ 3.

*Proof.* Every slice is realisable (Φ^U_G and Φ^V_G are the full dual spaces modulo radicals). Rank ≤ 1: no gate. Rank 2: a carrier has Q ∩ K_G = 0 and dim Q = 2 = rank G, so by Lemma 1.1 G reads nothing, and π = 1. Rank ≥ 3: take Q with Q ∩ K_G = 0; dim Q = 2 < rank G, so G reads all of Q^*, and π = 3. ∎

So for one form the port number is a function of the rank with the jump exactly at 2 → 3: the round-one threshold. In rank 2 the carrier is *trapped*: any affine partner of a vector with two free coordinates must be orthogonal to both, and in rank 2 only the radical is.

### Theorem 1.4 (diagonal families)
If all forms of 𝒢 are diagonal in one pair of bases, G_λ = Σ_{b ∈ S_λ} c_{λb} u_bv_b, then π = 3 iff some |S_λ| ≥ 3 or the support graph contains a 3-edge path or a triangle; π = 2 iff it is a star forest with a star of ≥ 2 edges; π = 1 iff it is a nonempty matching.

*Proof.* SupportGraphDichotomyForDiagonalInterfaces, Theorem 1 (it uses Lemma 1.1 and realisability; realisability is what makes disjoint blocks harmless). ∎

**Computability.** π is computable for single forms (a rank) and for diagonal families (a graph property). For a general family, π = 3 is the existence of a realisable configuration (λ, μ, μ′, Q, b, partners) subject to finitely many rank conditions and non-vanishing conditions; this is an existential question over K about an explicit constructible set. We prove decidability only in the two classes above. For families of rank-two forms with all slices realisable, Lemma 1.1 gives an explicit criterion: π = 3 iff there are rank-two forms λ, μ, μ′ with right radicals K_λ, K_μ, K_μ′ and r ∈ K_μ ∖ K_μ′, r′ ∈ K_μ′ ∖ K_μ with span(r, r′) ∩ K_λ = 0 (or the mirror condition on left radicals). By irreducibility of K_μ × K_μ′ this holds iff K_μ ≠ K_μ′ and the images of K_μ and K_μ′ in V/K_λ are both nonzero and together span it: a rank computation.

## 2. Port number 3 gives universality

### Theorem 2.1 (diagonal minors)
Let 𝔅 be an interface over ℤ. Suppose there are surjective ℤ-linear maps φ : U → ℤ^k, ψ : V → ℤ^k and a subfamily 𝒢′ ⊆ 𝒢 with G_λ(u, v) = Σ_{b ∈ S_λ} c_{λb}φ_b(u)ψ_b(v) for λ ∈ 𝒢′, such that the diagonal interface (k, 𝒢′) has π = 3 (Theorem 1.4). Then 𝔅 has one fixed instance with two linearly varying right sides realising every c.e. set. Over any domain R with surjective R-linear φ, ψ the same hypothesis reduces POLY(R) to 𝔅.

*Proof.* Instances of (k, 𝒢′) translate into instances of 𝔅 with the same equations: an unknown x ∈ ℤ^k becomes an unknown of U (or V), and a constant x_0 becomes the constant σ(x_0) for a fixed section σ of φ (σ exists since ℤ^k is free; φσ = id). If (u, v) solves the translated instance, (φu, ψv) solves the original (the equations only see φu, ψv; constants map back to themselves). Conversely a solution (x, y) lifts to (σ(x), τ(y)). Now apply SupportGraphDichotomyForDiagonalInterfaces, Theorem 2. ∎

Theorem 2.1 contains every round-one universality theorem for one-term scalar interfaces: an integral form of rank ≥ 3 has, by the Smith reduction, surjective φ, ψ onto ℤ^ρ making it diagonal with one support of size ρ ≥ 3 (RankLaw 2.1). It adds a new mechanism: **the third coordinate may be distributed over several rank-two observations**. Example: the three forms u_1v_1 + u_2v_2, u_2v_2 + u_3v_3, u_1v_1 + u_3v_3 on ℤ³ (a triangle), each of rank two, have one fixed universal instance, while each of them alone, and any two of them, do not supply a full read-out (π = 1 and π = 2).

### Remark 2.2 (why port number 3 is the right condition)
Every DPRM system compiles into products z = xy and successor/copy links once addition is replaced by Robinson's identity z = x + y ⟺ P(x+1, y, z+1) ∧ P(x+2, y, z+2), P(x, y, z): (xz + 1)(yz + 1) = z²(xy + 1) + 1 (valid in every domain). So an interface needs exactly two things: affine links (with shifts), and a product all three of whose ports can be fed and read through links. A gate with an unreadable port contributes, after eliminating the trapped variable, only a projection of the product relation: for xy + w = κ with y trapped, the divisibility x | κ − w.

## 3. The three mechanisms as suppliers of the two missing ports

In rank two the gate (x, 1)·(y, w) = xy + w has port number 1: the input x is linked, the carrier coordinates y, w are trapped. Each mechanism supplies the two missing ports in a different way.

**(M2) Third coordinate.** A third pinned coordinate on the carrier makes both carrier coordinates readable: (1, 0, s)·(y, w, 1) = y + s and (0, 1, s)·(y, w, 1) = w + s. Theorem 1.3. Theorem 2.1 shows the coordinate need not belong to one form.

**(M1) Second term.** A second term places the output of the product in another pair: x_{row}·y_{col} − z_{row}·F = 0 (ThreeMechanismsPhaseDiagram 1.1). There is no carrier; every vector has one free coordinate, all ports are linked, and port number 3 holds already in rank one (one form of rank 1 plus the second term).

**Tensor order.** A trilinear equation involves three vectors. The output goes into the third: ⟨(x, 1), (y, −1), (1, z)⟩ = xy − z for the rank-two trilinear form a_1b_1c_1 + a_2b_2c_2 (TensorRankTwoCompletionIsUndecidable). Again there is no carrier and the port number is 3 at tensor rank 2, while tensor rank 1 has no linear term at all (port number 0): the shift of the threshold from 3 (matrices) to 2 (3-tensors) is the observation that a d-linear product with d ≥ 3 needs no carrier.

**(M3) Units.** A trapped coordinate can be read non-affinely: (a, 0)·(y, w) = ay = 1 links a and y by inversion. Inversion links have infinite domain iff R^× is infinite, and they carry arbitrary ring elements only if the unit labels can encode the ring. That happens for fields with ≥ 8 elements and local rings with residue field ≥ 8 (RankTwoCompletionAndTheUnitsOfTheRing, Thm 2), and for every ring with an integer q in its Jacobson radical with 2q a nonzerodivisor, through the coset 1 + 2qR (UnitCosetsAndRankTwoCompletion, same release). It does not happen through gadgets for any finitely generated domain inside a number field (ℤ[1/p], O_K, O_{K,S}), where the label fragment containing every known unit gadget is decidable (same package, Prop. 4.1). So over ℤ, ℤ[1/p] and every ring of S-integers the units do not supply ports through gadgets.

**Symplectic rank.** A one-family alternating form, used with disjoint row and column families, is a cross form of the same rank. By Theorem 1.3 its port number is 1 for symplectic rank 2 and 3 for symplectic rank ≥ 4 (H_3 versus H_5, OneCommutatorSystemsInClassTwoGroups).

## 4. Recovery table

| round-one threshold | interface | π below | π at/above | decidable below? | universal above? |
|---|---|---|---|---|---|
| matrix rank 2 vs 3 over ℤ | one form, rank ρ | 1 (ρ = 2) | 3 (ρ ≥ 3) | yes (RankLaw 1.1) | yes (RankLaw 2.1; Thm 2.1) |
| rank 1 vs 2 over a field | one form | 0 | 1 + unit links | yes | yes (units) |
| two terms in rank one | rank 1, t = 2 | 0 (t = 1) | 3 | yes | yes (Robinson) |
| tensor rank 1 vs 2 | trilinear | 0 | 3 | yes | yes |
| symplectic 2 vs 4 | alternating, cross | 1 | 3 | yes | yes |
| ℤ vs ℚ in rank 2 | one form, ρ = 2 | 1 (finite units) | 1 + unit links | yes over ℤ | yes over ℚ |
| H_3 × H_3 vs H_5 | coordinate observations on disjoint planes vs one rank-4 form | 1 | 3 | yes | yes |
| new: triangle and 3-edge path of rank-2 forms | diagonal family | — | 3 | — | yes (Thm 2.1) |
| new: 2-edge path (star) | diagonal family | 2 | — | **open** | no construction |

## 5. The law and its weak points

**Product read-out law, port form.** For a one-term scalar-observation interface over a domain R, with constants and with values in a cancellative group: universal ⟺ π_R(𝔅) = 3, where π_R counts ports linked by affine links and by those non-affine pp-definable bijections (inversion and unit-coset links) that carry the whole ring.

Proved: π = 3 ⇒ universal for single forms over every commutative ring (Shitov), for every integral form (RankLaw), and for every interface with a diagonal minor of port number 3 (Thm 2.1). M1, tensor order, and M3 in its unit-coset form ⇒ universal (round-one and this-round packages). Converse proved over ℤ for single forms (RankLaw 1.1) and for diagonal matchings with sign-proportional weights (SupportGraph Thm 3).

Weak points.
1. *Port number 2.* The 2-edge path u_1v_1 + u_2v_2, u_2v_2 + u_3v_3 has π = 2 and no known decidability proof. The law predicts decidable. If it is universal, the law fails and some cruder invariant (coupled dimension) takes its place.
2. *Twisted blocks.* Two non-sign-proportional rank-two forms on one block have π = 1 but are open (the twisted shape of the non-unimodular Gram cell).
3. *Unit links at S-integers.* Over ℤ[1/p] inversion links have infinite but thin domain (±p^ℤ); the label fragment is decidable, so the port law predicts decidable rank-2 completion. But the neighbouring theory (ℤ[1/p], +, |) is undecidable (Martínez-Ranero, arXiv 2611.05687, as opened and reported in HeisenbergFragmentLaw of this release), and the gate xy + w = κ with y trapped yields exactly divisibility x | κ − w between linked values. So the port law is safe over ℤ[1/p] only if rank-2 completion there cannot also produce three-variable addition among linked values. In rank 2 a three-variable linear relation needs a vector with two free coordinates read by a single affine equation, which is exactly the trapped situation; we know of no way to obtain it, but have no proof.
4. *Positivity.* Over ℕ, links and readouts exist but have finite fibres; nonnegative interfaces are decidable at every rank (PositivityKillsTheProductReadout, same release). The law needs links whose fibres are infinite; we build that into "cancellative group".

## 6. Full-value equations and the ring of scalars

If an equation pins the whole value B(u, v) ∈ R^s, the ports must be computed for all coordinates at once, and rank conditions must be taken over the ring of scalars of B. Example (ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion, same release): for H_3(O_K), K imaginary quadratic, viewed over ℤ, every scalar functional of the commutator map has rank 4, so observing any one coordinate alone is universal (Theorem 1.3), while pinning both coordinates at once (prescribed commutators) is rank-2 completion over O_K and decidable. In port terms: with full-value equations the readout partners must annihilate the carrier for all coordinates simultaneously, which over O_K is the rank-2 situation again. The port number of a full-value interface is therefore π of the scalar interface over its ring of scalars. We do not develop this further.
