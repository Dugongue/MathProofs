# Gluing two decidable groups along a semilattice creates a bilinear bridge

**Status:** informal, not independently audited. Written proofs. The hardness direction uses only the Davis–Putnam–Robinson–Matiyasevich theorem (integer multiplication is the bilinear map, so Koymans–Pagano is not needed). Nothing here is Lean.

## Results

Let F_k (k ≥ 2) be free, Y a finite semilattice with top 1, and S = [Y; G_α; φ] a Clifford monoid with G_1 = F_k and every other G_α a finitely generated abelian group A_α. Write ψ_α = φ_{1,α}: F_k → A_α and Ψ = (ψ_α)_{α≠1}: F_k → ∏ A_α. Let ρ = rank of the abelian group Ψ(F_k) (its torsion-free rank). Problem: solvability of finite systems of equations with constants over S (terms in ·, ⁻¹, constants).

| ρ | Status | Reference |
|---|---|---|
| 0 | decidable | Theorem 2 |
| 1 | **open** (free-group analogue of word equations with length constraints) | §4 |
| ≥ 2 | Σ⁰₁-complete | Theorem 1 |

Every component is decidable on its own: F_k by Makanin (1982), abelian groups by integer linear algebra. So the "join rule" of the companion package [CliffordSemilatticeBackEnds](../CliffordSemilatticeBackEnds/) (decidability of S = join over components, valid for virtually nilpotent components) fails as soon as a free component is present: **the structure maps alone produce a bridge for integer multiplication.**

The smallest case: Y = {1 > 0}, S = F_2 ⊔ Z², structure map the abelianisation.

In the bridge interface (recalled in CliffordSemilatticeBackEnds §0): free groups fail clause (G3) on their own, because their commutator pairing lands in the quotient γ₂/γ₃ which the group cannot equate (and indeed their equations are decidable). Here the lower component is a quotient that S *can* equate, since its elements are elements of S. The bilinear map is not the commutator pairing but the **exponent pairing of cyclic centralisers**: (n, m) ↦ nm read from (aⁿb)^m.

---

## 1. Preliminaries

- In F_k every nontrivial element g has cyclic centraliser C(g) = ⟨r⟩, r the root of g. A primitive element (member of some free basis) is its own root.
- Fix basis elements a, b. For every n ∈ Z the pair {a, aⁿb} is again part of a basis (Nielsen move), so aⁿb is primitive and C(aⁿb) = ⟨aⁿb⟩. Also C(a) = ⟨a⟩, C(b) = ⟨b⟩, C(ab) = ⟨ab⟩.
- The identity of S is 1 ∈ F_k (since 1·s = e_α s = s for s ∈ G_α). For x ∈ S, x x⁻¹ = 1 iff x ∈ F_k. This is the **pin** used below; without it an equation x a = a x is also satisfied by every x in a lower (abelian) component.
- For x ∈ F_k and α ≠ 1: e_α x = ψ_α(x) ∈ A_α. An equation e_α s = e_α t with s, t ∈ F_k says ψ_α(s) = ψ_α(t). Imposing it for every α ≠ 1 says Ψ(s) = Ψ(t).

**Lemma 1.1.** If ρ ≥ 2, some two elements a, b of the fixed free basis have Ψ(a), Ψ(b) linearly independent over Z (no nontrivial integer relation).

*Proof.* Pass to Ψ(F_k) ⊗ Q, of dimension ρ ≥ 2, spanned by the images of the basis. If every two images were dependent over Q, all nonzero images would lie on one line and the dimension would be ≤ 1. Two Q-independent images have no nontrivial integer relation. □

## 2. Theorem 1 (ρ ≥ 2 is Σ⁰₁-complete)

**Theorem 1.** If ρ ≥ 2, solvability of systems of equations with constants over S is Σ⁰₁-complete. The constants needed are 1, a, b and the idempotents e_α.

*Proof.* Membership: S is computable, so solvability is c.e. Hardness: reduce Hilbert's tenth problem over Z, in the normal form "systems of equations u = 1, u + v = w, u·v = w in integer unknowns", which is undecidable by Davis–Putnam–Robinson–Matiyasevich. Choose a, b by Lemma 1.1.

*Integers.* For each integer unknown u introduce X_u ∈ S with
  X_u X_u⁻¹ = 1,   X_u a = a X_u.
The pin puts X_u in F_k, and then X_u ∈ C(a) = ⟨a⟩: X_u = a^u for a unique u ∈ Z, and every u arises.

*Unit and sum.* u = 1 becomes X_u = a. u + v = w becomes X_u X_v = X_w (powers of a).

*Product u·v = w.* Introduce Z, Q_v, P_v, each pinned (· ·⁻¹ = 1), and
  Z (X_u b) = (X_u b) Z,   Q_v b = b Q_v,   P_v (ab) = (ab) P_v,
  e_α Z = e_α X_w Q_v   and   e_α P_v = e_α X_v Q_v   for every α ≠ 1.
By §1, Z = (a^u b)^m, Q_v = b^{v′}, P_v = (ab)^p for integers m, v′, p. The lower equations say
  Ψ(Z) = m u Ψ(a) + m Ψ(b) = w Ψ(a) + v′ Ψ(b),   Ψ(P_v) = p Ψ(a) + p Ψ(b) = v Ψ(a) + v′ Ψ(b).
By independence of Ψ(a), Ψ(b): w = mu, m = v′, p = v = v′. Hence w = uv. Conversely, given integers with w = uv, put Z = (a^u b)^v, Q_v = b^v, P_v = (ab)^v; all equations hold.

The translation is computable and preserves solvability in both directions. □

**Bridge reading.** This is a raw bridge (CliffordSemilatticeBackEnds §0) from β: Z × Z → Z, β(n, m) = nm, with one change to the row-gadget criterion: the input sets are not value sets of expressions but solution sets of equations (L = ⟨a⟩ cut out by the pin and x a = a x), which the compilation can add to every instance. Call this (G1′), *definable inputs*; the proof of the criterion is unchanged. The read-out is ι(w) = a^w ∈ F_k, injective; a row Σ c_{ij} n_i m_j = c compiles to one product gadget per pair (i, j) producing T_{ij} = a^{n_i m_j}, then ∏ T_{ij}^{c_{ij}} = a^c.

**Variants (same proof).**
- *Any group with cyclic-centraliser pairs.* Let G be any group with solvable word problem, and a, b ∈ G with C(a) = ⟨a⟩, C(b) = ⟨b⟩, C(ab) = ⟨ab⟩ and C(aⁿb) = ⟨aⁿb⟩ for all n, all of infinite order; let ψ: G → A be abelian with ψ(a), ψ(b) independent. Then the Clifford monoid G ⊔_ψ A has Σ⁰₁-complete equations with constants. This applies to many torsion-free hyperbolic groups and to free products, subject to checking the centraliser hypotheses; we state only the free case as proved.
- *Additivity of rank across the semilattice.* Two rank-one shadows in incomparable components (Y = {1, α, β, 0}, ψ_α, ψ_β: F_k → Z jointly of rank 2) already give Σ⁰₁-completeness, because the proof imposes e_α s = e_α t for every α separately. Rank is a property of the joint map Ψ, not of any single component.

## 3. Theorem 2 (ρ = 0 is decidable)

**Theorem 2.** If Ψ(F_k) is finite, solvability of systems with constants over S is decidable.

*Proof.* Guess the component of every unknown (finitely many choices) and discard guesses under which the two sides of some equation lie in different components (the component of a term is the meet of the components of its letters). Top-component equations involve only unknowns and constants in F_k. An equation in a component γ ≠ 1 reads, after pushing every letter to A_γ (CliffordSemilatticeBackEnds, Lemma 1.1), as an integer linear equation in the values ψ_γ(x_i) of top unknowns, the values φ_{δ,γ}(y_j) of lower unknowns y_j ∈ A_δ, and constants. Guess the finitely many values q_{i,α} = ψ_α(x_i) ∈ ψ_α(F_k) for all top unknowns x_i and all α ≠ 1.
- The top system plus the constraints x_i ∈ ⋂_α ψ_α^{-1}(q_{i,α}) is a system of equations with constants in F_k with recognisable (finite-index coset) constraints. Such systems, even with rational constraints, are decidable: Diekert, Gutiérrez and Hagenah, *The existential theory of equations with rational constraints in free groups is PSPACE-complete*, Inform. Comput. 202 (2005).
- The lower equations become integer linear equations in the y_j with known constants, coupled through the integer matrices φ_{δ,γ}: decidable by Smith normal form.
The two parts share no unknowns once the q's are fixed. □

## 4. The rank-one case

If ρ = 1, after guessing components and finite parts the problem is: equations with constants in F_k, with rational constraints, plus integer linear constraints on the values χ(x_i) of one homomorphism χ: F_k → Z (and on lower unknowns). The proof of Theorem 1 breaks exactly here: a centraliser unknown Z = (aⁿb)^m has one visible number χ(Z) = m(nχ(a) + χ(b)), and nothing ties its hidden exponent m to a second readout.

The free-monoid analogue is classical and has the same shape: word equations with constraints on one length-type homomorphism (|x| = |y|) form a well-known open problem, while constraints on two independent letter counts are undecidable (Büchi and Senger, 1988, quoted from memory). We did not find either a decision procedure or a hardness proof for the free-group rank-one case.

**Open Question 1.** Is solvability of equations with constants in F_2 with linear constraints on the exponent sum in a (one) homomorphism F_2 → Z decidable? Equivalently, is the Clifford monoid F_2 ⊔_χ Z decidable for χ(a) = 1, χ(b) = 0?

## 5. Consequences for the Manin programme

1. The interface clause that free groups fail, (G3), is not an intrinsic obstruction of free groups; it is a statement that a free group alone has no injective read-out. A semilattice that adjoins a quotient as a lower component supplies one. For right-angled Artin groups the analogous truncations A_Γ/γ_{c+1} were already known to be undecidable; Theorem 1 says that even the abelian quotient suffices once it is glued below the group, provided its rank is at least two.
2. The bilinear map obtained is plain integer multiplication, so this route needs only DPRM, never Koymans–Pagano.
3. The threshold structure ρ = 0 decidable / ρ = 1 open / ρ ≥ 2 undecidable mirrors the threshold in the number of left unknowns of integer bilinear systems (r ≤ 2 decidable, 3 ≤ r ≤ 11 open, r ≥ 12 undecidable; [FewLeftUnknowns](../ManinThresholdCompanions/FewLeftUnknowns.md)), but it is a different parameter: here the number of unknowns is unbounded and the parameter is the rank of the shadow.

## Open questions

1. The rank-one case (Open Question 1).
2. Lower components that are virtually abelian but not abelian: Theorem 2 extends verbatim when Ψ(F_k) is finite; Theorem 1 needs only an abelian quotient of the image, so the dichotomy should be governed by the rank of the abelianised image. Not written out.
3. Which finitely generated groups G with decidable equations have a Clifford gluing G ⊔ A (A abelian) with undecidable equations? Theorem 1 gives all groups with a cyclic-centraliser pair; virtually abelian G never (CliffordSemilatticeBackEnds, Theorem 3(a)).

## Credits and prior art

Makanin (1982) for free-group equations; Diekert–Gutiérrez–Hagenah (2005) for rational constraints; Davis–Putnam–Robinson–Matiyasevich; Clifford's structure theorem. Encoding multiplication through powers of a primitive element and its cyclic centraliser is a standard device in proofs of undecidability for free groups with extra predicates; the specific statement for Clifford gluing along an abelian shadow, the rank trichotomy and its bridge reading are, to our knowledge, new here, but prior art in the literature on equations in free groups with abelian or Parikh-type constraints is possible and was not exhaustively searched. Companion: [CliffordSemilatticeBackEnds](../CliffordSemilatticeBackEnds/) (commit 654d426).
