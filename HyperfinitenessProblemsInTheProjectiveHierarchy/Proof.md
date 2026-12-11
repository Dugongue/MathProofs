# Proofs

## Coding conventions

We follow Frisch–Shinko–Vidnyánszky (FSV, arXiv 2409.16445, §1). For a standard Borel space X, the family Δ¹₁(X²) of Borel subsets of X² carries its canonical coding. The domain of this coding is Π¹₁. A Borel map Z → Δ¹₁(X²) is a map with a Borel lift to codes. Every family z ↦ B_z whose uncurrying Z × X² → 2 is Borel is such a map; this is the universality property in FSV §1.

"c codes a CBER" is Π¹₁. "c codes a hyperfinite CBER" is Σ¹₂ (FSV §1.2), because by Dougherty–Jackson–Kechris a CBER is hyperfinite iff it is Borel reducible to E₀.

We write HYP for the coded set of hyperfinite CBERs on a fixed uncountable standard Borel space. A coded set is said to be in a pointclass Γ if the corresponding set of codes is in Γ.

Standard facts used:

- (H1) A restriction of a hyperfinite CBER to a Borel set is hyperfinite.
- (H2) If E ≤_B F and F is hyperfinite then E is hyperfinite. (A Borel reduction to E₀ composes.)
- (H3) E_∞, for example the orbit relation of the shift of F₂ on (2^ℕ)^{F₂}, is not hyperfinite. On the free part, the product measure is invariant and F₂ is non-amenable, so E_∞ is not even measure-hyperfinite.

## Result 1: HYP is Σ¹₂ and Π¹₁-hard

The upper bound is FSV §1.2.

For the lower bound, let Tr be the Polish space of trees on ℕ and WF ⊆ Tr the set of well-founded trees, which is Π¹₁-complete (Lusin–Sierpiński). Let (Y, E) be the shift realisation of E_∞ from (H3), and let X = ℕ^ℕ × Y. For T ∈ Tr define

  (a, y) E_T (b, z) ⇔ (a, y) = (b, z) or (a = b ∈ [T] and y E z).

The set {(T, a, y, b, z) : (a, y) E_T (b, z)} is Borel, since "a ∈ [T]" is closed in (T, a). Each E_T is a CBER. So T ↦ E_T is a Borel map Tr → Δ¹₁(X²).

- If T ∈ WF then [T] = ∅ and E_T is equality. It is smooth, hence hyperfinite.
- If a ∈ [T] then {a} × Y is a Borel E_T-invariant set on which E_T is isomorphic to E. By (H1) and (H3), E_T is not hyperfinite.

So WF is the preimage of HYP under a Borel map. If HYP were Σ¹₁, then WF would be Σ¹₁, which is false. Hence HYP is not Σ¹₁, and in particular not Borel.

Replacing E_∞ by E₀ gives the same conclusion for smoothness: E₀ is not smooth, and smoothness is inherited by Borel restrictions. ∎

## Result 2: no Σ¹₁ representation

Call a *Σ¹₁ representation* of a predicate Q on codes any Borel family c ↦ (W_c, B_c) such that W_c is Polish, B_c ⊆ W_c is Borel uniformly in c, and Q(c) ⇔ B_c ≠ ∅.

Every "compiled system" whose coefficients depend Borel-measurably on c and whose unknowns range over a Polish space is of this form. Examples are finitely many entire functions in O(ℂ²) with the compact-open topology, or elements of W(ℤ) ≅ ℤ^ℕ, with the satisfaction set closed. The set {c : B_c ≠ ∅} is the projection of a Borel set, hence Σ¹₁.

If HYP had such a representation on CBER codes, then WF = {T : B_{E_T} ≠ ∅} would be Σ¹₁, contradicting Result 1. ∎

## Result 3: Π¹₁ representation ⇔ FSV Question 0.1

*Pointclass form.* There is a Borel family (W_c, B_c) with [E_c hyperfinite ⇔ B_c = ∅] for every CBER code c iff HYP is Π¹₁.

- (⇒) The set {c : B_c = ∅} is Π¹₁, and HYP is its intersection with the Π¹₁ set of CBER codes.
- (⇐) If HYP is Π¹₁, its complement in code space is Σ¹₁, hence the projection of a Borel set B ⊆ codes × ℕ^ℕ. Take W_c = ℕ^ℕ and B_c the section of B.

*Ring form.* Let Solv be solvability of polynomial systems over O(ℂ²) in the language {z₁, z₂, e^{2πiz₁}, e^{2πiz₂}}, enlarged by one parameter symbol G for an entire function. Theorem 1 of `AnalyticCompletenessOfDiophantineProblemsInTwoVariables` proves lightface Σ¹₁-completeness. Its mechanism works line by line: integers on each line z₂ = n, and a successor coupling between lines. That mechanism relativises if the oracle q ∈ 2^ℕ is supplied as

  G_q(z₁, z₂) = Σ_{n≥0} q(n) (−1)ⁿ (sin πz₂ / (π(z₂ − n))) e^{−(z₂ − n)²}.

This series converges locally uniformly, by the Gaussian factor, so G_q is entire and depends continuously on q. On the line z₂ = m it is constant, with value q(m). The coupling then lets a system read q ↾ n as an integer on line n, by the recursion c(n+1) = 2c(n) + q(n). So "the tree computable from q has a path" becomes solvability of a system with parameter G_q, uniformly in q.

Granting this relativisation (sketched here, not audited), every boldface Σ¹₁ set A = {c : ∃f ∀n R(p ⊕ c ↾ n, f ↾ n)} is the preimage of Solv under the continuous map c ↦ (fixed system, G_{p⊕c}). Then the pointclass statement transfers: a Borel map with [E_c hyperfinite ⇔ S_c unsolvable] exists iff HYP is Π¹₁.

*Consequence.* FSV Theorem 0.3 (opened) says: if a hyper-hyperfinite non-hyperfinite CBER exists, then HYP is Σ¹₂-complete, and in particular not Π¹₁. Contrapositively, HYP Π¹₁ implies a positive answer to the union problem. ∎

Status: the pointclass equivalence is PROVED. The ring form is PROVED MODULO the relativisation sketched above.

## Result 4: Weiss(Γ) is Σ¹₂ in Γ

*Lemma (universal shift).* Let a countable group Γ act Borel on a standard Borel space X. Fix Borel sets B_n ⊆ X separating points, and define π : X → (2^ℕ)^Γ by π(x)(γ)(n) = 1_{B_n}(γ^{-1}x).

Let Γ act on (2^ℕ)^Γ by the shift (δ·p)(γ) = p(δ^{-1}γ). Then

  π(δx)(γ)(n) = 1_{B_n}(γ^{-1}δx) = π(x)(δ^{-1}γ)(n),

so π is equivariant. It is injective, by the coordinate γ = 1. By Lusin–Souslin π(X) is Borel; it is invariant by equivariance; and π is a Borel isomorphism carrying E_Γ^X onto the restriction of the shift relation to π(X).

By (H1), if the shift relation is hyperfinite then so is E_Γ^X. The shift is itself a Borel Γ-action. Hence Weiss(Γ) ⇔ E(Γ, (2^ℕ)^Γ) is hyperfinite.

Code Γ by a multiplication table on ℕ. The shift relation,

  p E p′ ⇔ ∃γ ∀(n, δ) p′(δ)(n) = p(γ^{-1}δ)(n),

is a Borel subset of the square, uniformly in the table. So Weiss(Γ) is Σ¹₂ in the table by FSV §1.2.

Amenability (a Følner condition) and "the table is a group" are arithmetical in the table. So "every countable amenable group satisfies Weiss" is ∀Γ (arith → Σ¹₂), which is Π¹₃.

*Union problem.* "∀(F_i)_i [ (∀i: F_i is a hyperfinite CBER, F_i ⊆ F_{i+1}) → ⋃F_i is hyperfinite ]."

- The antecedent is Σ¹₂: the Borel reductions to E₀ can be chosen as one sequence, so this is ∃(f_i)_i of a Π¹₁ matrix.
- A code of ⋃F_i is Borel in the sequence, so the consequent is Σ¹₂.

The whole statement is ∀(Π¹₂ ∨ Σ¹₂), which is Π¹₃. ∎

## Result 5: absoluteness

Shoenfield: Σ¹₂(a) formulas are absolute between transitive models M ⊆ N of ZF+DC with ω₁^N ⊆ M and a ∈ M. This covers inner models containing a, and forcing extensions.

1. By Result 4, Weiss(Γ) is Σ¹₂(Γ), so V and V[G] agree on it, and so does any inner model containing Γ.
2. Let Φ = ∀Γ φ(Γ) with φ Σ¹₂ (Weiss for all amenable groups, or the union problem with Γ replaced by the sequence). If M is an inner model with Γ ∈ M and M ⊨ ¬φ(Γ), then V ⊨ ¬φ(Γ). So inner-model counterexamples persist upward, and V ⊨ Φ implies M ⊨ Φ.
3. Martin–Solovay: if every set has a sharp, Σ¹₃ sentences are absolute between V and its set-generic extensions. Φ and ¬Φ are Π¹₃ and Σ¹₃, so Φ is then forcing-invariant. (Cited, not re-derived.) ∎

## Result 6: Weiss passes to subgroups

Let Δ ≤ Γ act Borel on X. Fix coset representatives s₀ = 1, s₁, … of Γ/Δ. Let Γ act on Ind = ℕ_{Γ/Δ} × X by γ·(i, x) = (j, δx), where γ s_i = s_j δ with δ ∈ Δ. This is a Borel action.

The map x ↦ (0, x) is a Borel reduction of E_Δ^X to E_Γ^{Ind}. Indeed γ·(0, x) = (0, y) forces γ s₀ = s₀ δ, that is γ = δ ∈ Δ and y = δx.

So Weiss(Γ) gives E_Γ^{Ind} hyperfinite, and then E_Δ^X is hyperfinite by (H2). ∎

## Result 7: union reduces Weiss to finitely generated groups

Let Γ be countable amenable and Γ = ⋃Γ_n an increasing union of finitely generated subgroups. Each Γ_n is amenable. For a Borel Γ-action, E_Γ^X = ⋃_n E_{Γ_n}^X is an increasing union. If Weiss holds for finitely generated amenable groups and the union problem is positive, then E_Γ^X is hyperfinite. The converse direction is trivial. ∎

## Result 8: Borel boundedness

Definition (Boykin–Jackson, as in Coskey–Schneider Def. 1.2, opened). E on X is Borel bounded if for every Borel φ : X → ℕ^ℕ there is a Borel ψ : X → ℕ^ℕ with (x E x′ ⇒ ψ(x) =* ψ(x′)) and φ(x) ≤* ψ(x) for all x.

- Coskey–Schneider Prop. 3.4 (= BJ07 Lemma 10, opened): if E ≤_B F and F is Borel bounded, then E is Borel bounded.
- Every CBER is ≤_B E_∞ (DJK94). Hence all CBERs are Borel bounded iff E_∞ is.
- Coskey–Schneider Thm 1.3 (= BJ07): an increasing union of hyperfinite CBERs that is Borel bounded is hyperfinite. So "all CBERs Borel bounded" implies a positive answer to the union problem.

*Form.* For a fixed recursive code of E_∞, "E_∞ is Borel bounded" reads ∀φ ∃ψ [codes valid ∧ ∀x, x′ (…) ∧ ∀x (…)]. Evaluating coded Borel functions at points is Δ¹₁ in the codes, and =*, ≤* are arithmetical. So the matrix is Π¹₁, the ∃ψ part is Σ¹₂, and the sentence is Π¹₃. ∎

Thomas showed, under Martin's conjecture for Borel maps, that Turing equivalence is not Borel bounded (as reported by Coskey–Schneider). So under that conjecture the sentence is false. Its truth value in ZFC is open.

## Result 9: the chain

[E_∞ Borel bounded] ⇒ [union positive] by Result 8; [HYP Π¹₁] ⇒ [union positive] by FSV Theorem 0.3; and [HYP Π¹₁] ⇔ [Π¹₁ compiler certificate] by Result 3. ∎

## Result 10: graphic Polish groups

Definition (Arant–Kechris–Lutz, arXiv 2409.08624, Def. 34, opened). A Polish group G is graphic if every Borel action of G on a Polish space has a Borel graphable orbit equivalence relation, that is, one equal to the connectedness relation of a Borel graph.

Their §4 asks whether all Polish groups are graphic, which is open. Known results: S_∞, all tame groups (countable or locally compact), all connected groups (Cor. 43), countable products (Thm 37), and the closure properties of Thm 36. By Hartman–Mycielski every Polish group is a closed subgroup of a connected one. So a positive answer to their Question 3 (are closed subgroups of graphic groups graphic?) gives all Polish groups graphic.

*Form.* For a code of an analytic equivalence relation E, Borel graphability is ∃g [g codes a Borel graph ∧ ∀x, y (x E y ↔ ∃ finite path x = x₀, …, x_k = y in g)]. Both sides of the biconditional are Σ¹₁, so the biconditional is Δ¹₂. The ∀x, y part is Π¹₂, and graphability is Σ¹₃.

"G is graphic" is ∀(continuous action code) (Σ¹₃); by AKL it suffices to check continuous actions (Becker–Kechris). So it is Π¹₄ in a code of G. "Every Polish group is graphic" adds ∀G and is still Π¹₄.

AKL Cor. 16 (opened): no Π¹₃ formula is ZFC-provably equivalent to Borel graphability of analytic equivalence relations. AKL Thm 14 (opened): F₁ is Borel graphable iff there is a non-constructible real, a Σ¹₃ sentence that is false in L and true after adding a Cohen real. So graphability of a single analytic relation can be ZFC-independent. The question about all Polish groups therefore sits at a level where forcing-independence is not excluded by any absoluteness theorem in ZFC alone. Under a proper class of Woodin cardinals, projective statements are absolute for set forcing (Woodin; cited), so it is then forcing-invariant.

No Σ¹₁ representation (Result 2's sense) can capture "G is graphic", even for one fixed G with uniform dependence on the actions. A Σ¹₁ predicate in the action code would make graphability of orbit relations Σ¹₁, while AKL show the natural form is Σ¹₃ and cannot be uniformly Π¹₃. ∎

## Result 11: corrections

- Weiss's question is known for: ℤⁿ (Weiss); finitely generated groups of polynomial growth (Jackson–Kechris–Louveau 2002); abelian groups (Gao–Jackson 2015); locally nilpotent groups (Schneider–Seward); polycyclic groups (Conley–Jackson–Marks–Seward–Tucker-Drob, arXiv 2009.06721, abstract opened); free actions of a class including ℤ₂ ≀ ℤ and virtually solvable groups of finite Prüfer rank (same paper); groups locally of growth exp(O(r^γ)), γ ≈ 0.1523 (Grebík–Marks–Rozhoň–Shinko, arXiv 2608.22565, abstract opened). That list is as given in the introduction of the last paper.
- Gromov hyperbolic groups: the known theorem is hyperfiniteness of the action on the Gromov boundary (Marquis–Sabok; cubulated case Huang–Sabok–Shinko). Free measure-preserving actions of non-amenable groups, for instance Bernoulli shifts, are not measure-hyperfinite and hence not hyperfinite, so "hyperbolic groups give hyperfinite relations" is false without the word *boundary*. ∎
