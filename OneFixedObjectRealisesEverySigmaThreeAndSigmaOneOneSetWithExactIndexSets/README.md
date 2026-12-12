# One fixed object realises every Σ⁰₃ and every Σ¹₁ set, with exact index sets

Status: informal, not independently audited. Proofs in `Proof.md`. Theorems 1 and 2 are PROVED (unaudited). Theorem 3 is PROVED (unaudited) for the rows marked so; two rows have exact upper bounds and two-sided hardness but no completeness, marked OPEN. The arithmetical index-set computations are classical (Soare, *Recursively enumerable sets and degrees*, ch. IV) and are used relativised.

## The question

FixedObjectUniversalityForDecisionProblems (Theorem B, Cor. 2.2) gives one fixed object X* whose answer sets R_e are exactly the c.e. sets, with index sets from Π⁰₁ to Σ⁰₄. Can one fixed object, through *natural* questions, run through every set of a higher level, Σ⁰₂, Π⁰₂, Σ⁰₃, Π⁰₃, or Σ¹₁? And what are the exact complexities of questions about it then?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Counting questions on one object.** Let P have a pinned bilinear interface (B unimodular; general B ⊗ ℚ ≠ 0 modulo the compiler cited in the base package). There are one object X* and four markings m_0, …, m_3 such that, with Sol(e, n, m) := P(X*, m_0 + e m_1 + n m_2 + m m_3), the families {n : Sol(e, n, m) for infinitely many m}, {n : … for finitely many m}, {n : … for all but finitely many m} and {n : … fails for infinitely many m}, as e varies, are exactly all Π⁰₂, all Σ⁰₂, all Σ⁰₃ and all Π⁰₃ sets | PROVED |
| Thm 2 | **Index sets one level up.** For the four numberings of Thm 1, every row of the base index-set table shifts: for the Σ⁰₂ family, "empty" is Π⁰₂-complete, "finite" Σ⁰₃-complete, "cofinite" Σ⁰₄-complete, "Δ⁰₂" Σ⁰₄-complete, "Turing-equivalent to ∅″" Σ⁰₅-complete; for the Σ⁰₃ family, each level rises by one more | PROVED (relativised Soare) |
| Thm 3 | **The Σ¹₁ object** (universal Witt equation 𝔘_{k,a} of UniversalSigmaOneOneDiophantineEquations, sections S_k): "S_k = ∅" and "S_k finite" are Π¹₁-complete; "S_k ≠ ∅", "infinite", "cofinite", "= ℕ" are Σ¹₁-complete; "S_k ⊆ S_{k′}" and "S_k = S_{k′}" are complete for the class 𝔇 = ∀⁰(Σ¹₁ ∨ Π¹₁), which contains Σ¹₁ ∪ Π¹₁ and lies strictly inside Δ¹₂ | PROVED |
| Thm 3 (cont.) | "S_k is hyperarithmetic" lies in ∃⁰(Σ¹₁ ∧ Π¹₁) (by Spector–Kleene boundedness) and is both Σ¹₁-hard and Π¹₁-hard; "S_k is Σ¹₁-complete" lies in ∃⁰𝔇 and is both Σ¹₁-hard and Π¹₁-hard. Exact completeness for these classes | upper and lower bounds PROVED; completeness OPEN |
| Cor 4 | For the one fixed Witt equation, no nontrivial property of the section S_k is decidable, and none of the questions in Thm 3 is even arithmetical. Rice's theorem for a fixed object holds one level up | PROVED |
| Rem 5 | **Degree spectra.** For X* the Turing degrees of sections are exactly the c.e. degrees; for the Σ¹₁ object exactly the degrees of Σ¹₁ sets. Which degrees occur as the degree of the *whole* problem m ↦ P(X, m) of a fixed object of a natural class is not settled here | trivial part PROVED; rest OPEN |

## How it works

- *Thm 1.* The base construction works for any c.e. relation with any number of parameters entering linearly. Take the ternary relation ⟨n, m⟩ ∈ W_e. Counting quantifiers then do the work. A Π⁰₂ set is {n : W_{h(n)} infinite}, and a Σ⁰₃ set is {n : W_{g(n)} cofinite}, both with computable h, g (the classical completeness of Inf and Cof, with uniform reductions). The c.e. index e of {⟨n, m⟩ : m ∈ W_{g(n)}} carries the whole set into one parameter.
- *Thm 3.* Σ¹₁ and Π¹₁ are closed under number quantifiers. Each question either collapses to one of them or, for inclusion, to a number quantifier over a disjunction of the two. The hardness reductions are uniform choices of Σ¹₁ sections, possible because the chain normal form of the source package is uniform.

## Prior art

- Index sets of c.e. sets: Rogers; Soare (ch. IV). Completeness of Fin (Σ⁰₂), Inf (Π⁰₂), Cof and Rec (Σ⁰₃), Cpl (Σ⁰₄).
- Spector–Kleene boundedness (a Π¹₁ set of well-founded trees is hyperarithmetic iff the ranks are bounded below ω₁^CK): Sacks, *Higher recursion theory*, ch. I–II.
- The universal Σ¹₁ Witt equation and the universal analytic system: repository package UniversalSigmaOneOneDiophantineEquations.
- One fixed variety attaining the levels Σ⁰₁, Π⁰₂, Σ⁰₃ and Σ¹₁ through closure tests: MurphysLawForGeometricDecisionProblems and companion. That package realises single complete sets at each level. Thm 1 realises *all* sets of the level on one object, and Thm 2 gives the index sets.
- We found no statement of index-set complexities for a Σ¹₁ numbering of the kind in Thm 3. The proofs are routine.

## Open questions

1. Is "S_k hyperarithmetic" complete for ∃⁰(Σ¹₁ ∧ Π¹₁)? (The arithmetical analogue, "W_e computable" being Σ⁰₃-complete, needs a non-trivial construction; the analytical one should need Π¹₁-rank arguments.)
2. Natural fixed objects for Σ⁰_n with n ≥ 4: iterated counting quantifiers (∃^∞ m₁ ∀^∞ m₂ …) are expected to work. We prove only n ≤ 3.
3. Degree spectra of whole problems: for a class with a pinned bilinear interface, does every c.e. Turing degree occur as the degree of {c : Sol(Γ, c)} for one fixed pattern Γ, with *all* right sides varying? The difficulty is that perturbing the frame equations can encode other problems.

## Credits

H. Rogers; R. Soare; S. C. Kleene; C. Spector; G. Sacks; R. Gandy; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; E. Post.
