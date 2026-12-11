# Proofs

Conventions. pp-formulas are ∃ȳ (conjunction of atomic formulas), parameters allowed. A relation R ⊆ X × Y, with X = Mᵏ and Y = Mˡ, is *rectangular* if (a, c), (a, d), (b, c) ∈ R imply (b, d) ∈ R. M is *rectangular* if every pp-definable R ⊆ Mᵏ × Mˡ (for all k, l, any split of the variables) is rectangular. A *Mal'tsev polymorphism* is m : M³ → M with m(x, y, y) = x = m(y, y, x) for all x, y, preserving every basic relation (applied coordinatewise).

*Programmable* is as in FullGateLawForExistentialUniversality: a pp-formula φ(s, t; z̄), a pp-interpreted group (Q, +), p₁, p₂ ∈ Q and b̄ with M ⊨ φ(e·p₁, n·p₂; b̄) ⟺ n ∈ W_e for all e, n. *pp-fixed-instance universal* is (U2) of UniversalityLadderAndTheIndependenceProperty with φ a pp-formula.

## Lemma 0 (Mal'tsev ⇒ rectangular)

Polymorphisms preserve every pp-definable relation (standard: apply m coordinatewise to witnesses of the existential quantifiers). Let R be pp-definable and (a, c), (a, d), (b, c) ∈ R. Apply m coordinatewise to the triple ((b, c), (a, c), (a, d)): the X-part is m(b, a, a) = b, the Y-part is m(c, c, d) = d. So (b, d) ∈ R. ∎

## Theorem 1 (rectangular structures are never programmable)

Let φ(x̄; ȳ) be pp and R = {(x̄, ȳ) : M ⊨ φ(x̄; ȳ)}, rectangular. Suppose sections R_c = φ(M; c̄) and R_d = φ(M; d̄) share a point a. For any b ∈ R_c we have (a, c), (a, d), (b, c) ∈ R, hence (b, d) ∈ R, i.e. b ∈ R_d. So R_c ⊆ R_d, and by symmetry R_c = R_d. Any two sections are equal or disjoint.

Programmability gives, for fixed b̄, sections S_e = {n : M ⊨ φ(e·p₁, n·p₂; b̄)} = W_e as e varies, all sections of the single pp-relation R(t; s, z̄) :⇔ φ(s, t; z̄) (with t in the X-part, (s, z̄) in the Y-part) restricted to the set {n·p₂}. Choose e, e′ with W_e = {0}, W_{e′} = {0, 1}. Then the sections at (e·p₁, b̄) and (e′·p₁, b̄) both contain 0·p₂ and differ at 1·p₂ (note n·p₂ ≠ m·p₂ for n ≠ m is not needed: if 1·p₂ = 0·p₂ the first section would contain 1·p₂, contradicting 1 ∉ W_e). Contradiction with "equal or disjoint". The same argument applies to pp-(U2). ∎

Example. G_S = ℤ[1/p : p ∈ S] with (+, 0, 1) has the Mal'tsev polymorphism x − y + z, so it is rectangular; for S = {p_e : e ∈ K} its pp-theory is Σ⁰₁-complete (UniversalityLadderAndTheIndependenceProperty, Theorem 2). So Theorem 1 is independent of the decidability of the pp-theory.

Coset structures of groups. For any group G, m(x, y, z) = x y⁻¹ z is a Mal'tsev operation, and a subset of Gᵏ is closed under it (coordinatewise) iff it is empty or a left coset of a subgroup: if 1 ∈ X is closed then X is closed under x y⁻¹ z, so under x z (y = 1), y⁻¹ (x = z = 1); translate in general. Hence (G; any family of cosets of subgroups of powers of G) is rectangular and never programmable.

## Theorem 2 (a nonzero product breaks rectangularity)

Let the graph of f and the point 0 be pp-definable, f(0, y) = 0 for all y, and f(a, b) = c ≠ 0. Put R(x, z) :⇔ ∃y f(x, y) = z. Consider the sections in z: R^0 = {x : ∃y f(x, y) = 0} and R^c = {x : ∃y f(x, y) = c}. We need one more fact: 0 lies in the image of f(x, ·) for each x. For biadditive f this holds (f(x, 0) = 0); for the commutator, [x, 1] = 1; for ring multiplication, x·0 = 0. Under this hypothesis R^0 is everything. Now a ∈ R^0 ∩ R^c, while 0 ∈ R^0 and 0 ∉ R^c (since f(0, y) = 0 ≠ c). So R^0 and R^c meet without being equal, and R (viewed with z in the Y-part) is not rectangular by the proof of Theorem 1. ∎

Precise hypothesis used: f(0, y) = 0 for all y, and for every x some y with f(x, y) = 0. Biadditive maps, ring multiplication, and the group commutator (with 0 = 1) all satisfy it.

## Theorem 3 (independence of the two necessary conditions)

Programmable ⇒ not rectangular (Theorem 1) and programmable ⇒ IP (FullGateLawForExistentialUniversality, Theorem T; UniversalityLadderAndTheIndependenceProperty, Theorem 1).

- (ℤ, +, <): the pp-relation x ≤ y has sections {x ≤ 0} and {x ≤ 1}, which meet and differ: not rectangular. Presburger arithmetic is NIP.
- G_S: rectangular, stable (module).
- (ℤ, +, |): x | y has sections Div(2), Div(3) meeting in ±1 and differing: not rectangular. It has IP (x | y shatters any finite set of primes) and decidable existential theory (Lipshitz).
- A full interface whose only multi-additive map is torsion-valued but nonzero: not rectangular (Theorem 2), pp-theory decidable (FullGateLawForExistentialUniversality, Theorem D). ∎

## Theorem 4 (the counting line)

For a finite relational structure Γ: Γ has a Mal'tsev polymorphism iff every pp-definable binary relation (between powers) is rectangular (standard for finite structures; the direction ⇒ is Lemma 0). Bulatov–Dalmau: if #CSP(Γ) is not #P-hard then Γ has a Mal'tsev polymorphism; so one non-rectangular pp-definable relation makes counting #P-complete. Bulatov, and Dyer–Richerby: with a Mal'tsev polymorphism, #CSP(Γ) is in FP iff Γ is strongly balanced (otherwise #P-complete). Cited by name; the companion package CancellationAbsorptionOrderLadderForFeasibleProblems quotes the Dyer–Richerby statements it uses. ∎

## Remark (heaps)

A heap is a set with a ternary operation satisfying m(x, y, y) = x = m(y, y, x) and para-associativity; every heap is a torsor under a group and conversely (Prüfer, Baer). Solution sets of linear systems over groups and modules, rational points of torsors under algebraic groups, and Selmer-type sets are heaps. This is the sense in which the linear-shadow law's rigid side is the rectangular rung; we do not claim a theorem there.
