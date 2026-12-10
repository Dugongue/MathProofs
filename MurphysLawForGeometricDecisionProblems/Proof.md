# Murphy's law for geometric decision problems: proofs

Status: informal, not independently audited.

Notation. A *computable Polish space* is a complete separable metric space (𝒲, d) with a dense sequence (q_i) such that d(q_i, q_j) is computable uniformly in i, j. A *name* of x ∈ 𝒲 is a sequence (i_n) with d(q_{i_n}, x) ≤ 2^{−n}. B(q_i, r) denotes a basic open ball, r rational. Φ ⊆ 𝒲 is *effectively closed* (Π⁰₁) if its complement is the union of a c.e. list of basic balls. It is *effectively compact* if, in addition to being closed, the set of finite lists of basic balls covering it is c.e. It is *computably compact* if moreover the set of basic balls meeting it is c.e. Families are *uniform* when the c.e. lists are given uniformly in the parameter.

A *geometric decision problem with witnesses* is P(a) ⟺ ∃w ∈ 𝒦 : w ∈ Φ_a, where a ranges over ℕ (codes of finite data), 𝒦 ⊆ 𝒲 is the *witness class*, and Φ_a is a uniform Π⁰₁ family. Polynomial equations between computable continuous functions of the witness are Π⁰₁, so every H10-type problem over a ring of functions or points with a computable Polish structure has this shape.

A *closure problem* is Q(a) ⟺ closure(D) ∩ T_a ≠ ∅, where D ⊆ {q_i} is c.e. and T_a is a uniform family of test sets.

---

## 1. The witness-class law (upper bounds)

**Theorem 1.** In the notation above:
(W0) If every Φ_a is effectively open (Σ⁰₁) and 𝒦 contains the dense sequence, then P ∈ Σ⁰₁. The same holds if 𝒦 is a c.e. set of points with decidable membership in Φ_a (discrete countable witnesses).
(W1) If 𝒦 is effectively compact, or a finite set of computable points listed uniformly by total programs, then P ∈ Π⁰₁.
(W1′) If 𝒦 is the set of points named by programs from a finite list, some of which may be partial, then P ∈ Π⁰₂.
(W2) If 𝒦 = ∪_j 𝒦_j with 𝒦_j uniformly effectively compact (effectively σ-compact), or 𝒦 is the set of points named by a c.e. family of total programs, then P ∈ Σ⁰₂.
(W3) If 𝒦 is the set of all computable points of 𝒲, then P ∈ Σ⁰₃.
(W4) If 𝒦 = 𝒲, then P ∈ Σ¹₁.
(T2) If the T_a are uniformly computably compact, then Q ∈ Π⁰₂.
(T3) If T_a = ∪_j T_{a,j} with the T_{a,j} uniformly computably compact, then Q ∈ Σ⁰₃.

*Proof.* (W0) An open set meets 𝒦 iff it contains some q_i. Membership of q_i in an effectively open set is Σ⁰₁. The discrete case is an enumeration.

(W1) Φ_a ∩ 𝒦 is effectively compact, uniformly. It is empty iff finitely many enumerated balls from the complement of Φ_a cover 𝒦, which is Σ⁰₁. For a finite list of computable points, x ∈ Φ_a is Π⁰₁ (x lies in no enumerated complementary ball), and a finite disjunction of Π⁰₁ statements is Π⁰₁.

(W1′) "Program e is total and its output is a name" is Π⁰₂, and "the named point lies in Φ_a" is then Π⁰₁. A finite disjunction of Π⁰₂ statements is Π⁰₂.

(W2) P(a) ⟺ ∃j Φ_a ∩ 𝒦_j ≠ ∅, which is ∃ of a Π⁰₁ relation by (W1). For a c.e. family of total programs, use ∃i (Π⁰₁).

(W3) P(a) ⟺ ∃e [φ_e is total and yields a name] ∧ [the point lies in Φ_a]. The bracket is Π⁰₂, so P(a) is Σ⁰₃.

(W4) Names are elements of ℕ^ℕ. "f is a name of a point of Φ_a" is Π⁰₁ in f, so P(a) is Σ¹₁.

(T2) For computably compact T, the relation "d(x,T) < r" is Σ⁰₁ in (x, r): some basic ball meeting T lies within r of x. As in package MurphysLawForTheTopologyOfRationalPoints, Proof §3 (C2), Q(a) ⟺ ∀n ∃q ∈ D: d(q, T_a) < 1/n, by compactness. So Q ∈ Π⁰₂.

(T3) Q(a) ⟺ ∃j (T2 for T_{a,j}), which is Σ⁰₃. ∎

**Corollary 1.1 (no-go statements).** Let P be a decision problem with witnesses.
(a) If P is Σ¹₁-hard, then no effectively σ-compact class, and no c.e. family of total computable points, contains a witness for every positive instance. Nor does the class of computable points.
(b) If P is Σ⁰₃-hard, then witnesses cannot always be found in an effectively σ-compact class.
(c) If P is Π⁰₂-hard, then witnesses cannot always be found among a c.e. family of total computable points.
Each statement is Theorem 1 combined with the strictness of the arithmetical and analytical hierarchies.

---

## 2. Collapse for tame witnesses

**Theorem 2 (countable reduction over ℂ).** Let Σ be a finite system of polynomial equations and inequations with coefficients in \bar ℚ(t_1, …, t_r), with unknowns ranging over ℂ(t_1, …, t_r). Then Σ is solvable over ℂ(t) iff it is solvable over \bar ℚ(t). The same holds with ℂ[t] and \bar ℚ[t] in place of the rational function fields. Hence H10 over ℂ(t_1..t_r) and over ℂ[t_1..t_r], with coefficients in \bar ℚ(t), are Σ⁰₁.

*Proof.* Suppose x = P/Q solves Σ over ℂ(t), with P_i, Q ∈ ℂ[t] of degree ≤ D. Let α ∈ ℂ^M be the vector of coefficients of (P, Q). "Q ≠ 0, and each equation of Σ holds at P/Q after clearing denominators" says that every t-coefficient of finitely many polynomials in (α, t) vanishes; these coefficients are polynomials in α with \bar ℚ-coefficients. "Q ≠ 0" and each inequation of Σ say that some t-coefficient is nonzero. So the set of admissible α is a constructible subset of ℂ^M defined over \bar ℚ. It is nonempty over ℂ, hence has a \bar ℚ-point (Nullstellensatz; equivalently, ACF is model complete and \bar ℚ ≺ ℂ). That point gives a solution over \bar ℚ(t). The converse is trivial. Since \bar ℚ is a computable field, solvability over \bar ℚ(t) is c.e. The polynomial-ring case is the same with Q = 1. ∎

**Remark 2.1.** Over ℂ, ℝ and ℚ_p themselves, existence of algebraic witnesses is decidable (Nullstellensatz, Tarski–Seidenberg, Ax–Kochen–Ershov). These classical facts are the *tame* cells of the law. Compactness or algebraic closure of the witness domain, combined with quantifier elimination, removes every number quantifier.

---

## 3. Realisation on a fixed object at Σ⁰₁

Let R be a commutative ring with a computable presentation. R has a *Diophantine model of ℕ* if there are a Diophantine set N ⊆ R^d and a computable bijection ι: ℕ → N such that the images of the graphs of + and × are Diophantine. Known cases: ℤ (DPRM), the ring of integers O_K of every number field (Koymans–Pagano, arXiv 2412.01768: ℤ Diophantine over O_K), ℚ (Bhargava–Burungale, arXiv 2611.16130), totally real number fields (Bhargava–Burungale, arXiv 2612.08971).

A decision problem P(X, m) on objects X with markings m has a *pattern interface over R* if the following holds. To each finite polynomial system pattern Γ over R, with designated parameter slots, there are computably assigned an object X_Γ (depending on Γ only) and a map λ_Γ from parameter values to markings, such that P(X_Γ, λ_Γ(c)) holds iff the system (Γ, c) is solvable in R.

**Theorem 3.** If P has a pattern interface over a ring R with a Diophantine model of ℕ, then there are one object X* and a computable marking map (e, n) ↦ m_{e,n} with

  P(X*, m_{e,n}) ⟺ n ∈ W_e.

Consequently, for R_e = {n : P(X*, m_{e,n})} and every property 𝒫 of sets of naturals, {e : R_e ∈ 𝒫} = {e : W_e ∈ 𝒫}. In particular R_e = ∅ is Π⁰₁-complete, R_e finite is Σ⁰₂-complete, R_e cofinite is Σ⁰₃-complete, R_e computable is Σ⁰₃-complete, and R_e Turing-complete is Σ⁰₄-complete.

*Proof.* The set U = {(e,n) : n ∈ W_e} is Diophantine over ℤ by DPRM, with one fixed polynomial. Transport it through the model: (e,n) ∈ U iff ∃ witnesses in N satisfying the transported equations, with parameters ι(e), ι(n) ∈ R^d. This is one fixed pattern Γ_U with parameter slots for ι(e), ι(n). Put X* = X_{Γ_U} and m_{e,n} = λ_{Γ_U}(ι(e), ι(n)). The index-set statements are the classical ones for W_e (Soare, Ch. IV). ∎

*Honest comparison.* For polynomial interfaces, Theorem 3 is immediate from DPRM plus the model. The substance of FixedObjectUniversalityForDecisionProblems is that *bilinear* interfaces already suffice, with both arguments unknown. Our Theorem 3 does not supersede that. Without a Diophantine model (general infinite f.g. rings, where only 1-completeness of H10 is known), Theorem 3 gives the weaker uniform statement with X depending on (e,n). The fixed-pattern form is open there; that is Question 3 of the earlier package.

---

## 4. The ladder, cell by cell

Each row gives the witness class or test type, the bound from Theorem 1, and a natural problem on one fixed geometric object attaining it. Rows marked † are proved in the companion package MurphysLawForTheTopologyOfRationalPoints. Rows marked ‡ come from our earlier informal packages on entire functions (PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth and the packages it cites), which have not been re-audited here.

| Cell | Witness class / test | Bound | Attained by (fixed object) |
|---|---|---|---|
| tame | algebraic over ℂ, ℝ, ℚ_p | decidable | classical |
| tame-countable | algebraic over ℂ(t), ℂ[t] | Σ⁰₁ (Thm 2) | H10 over ℂ(t), curve layer (level only; decidability open) |
| Σ⁰₁ | discrete countable | Σ⁰₁ | value sets g(Y(ℚ)) †; R-equivalence on one fixed variety; map extension for one fixed pair; isomorphism to one fixed affine variety; point–line realisability at Δ = 3; fixed-object universality |
| Π⁰₁ | finite list of total witnesses / effectively compact | Π⁰₁ | entire functions, poly-time witnesses of bounded description ‡; "C(Y) misses an open box" † |
| Σ⁰₂ | effectively σ-compact / c.e. family of total witnesses | Σ⁰₂ | entire functions of exponential type or finite order; poly-time witnesses ‡; "C(Y) misses a compact test set" † |
| Π⁰₂ | closure ∩ compact test | Π⁰₂ (T2) | C(Y\*) meets g\*^{-1}(point); weak approximation at a test set † |
| Π⁰₂ | finite list, partial programs | Π⁰₂ (W1′) | entire functions, computable witnesses of bounded description ‡ |
| Σ⁰₃ | closure ∩ σ-compact closed test | Σ⁰₃ (T3) | C(U\*) meets g\*^{-1}(line); Mazur finiteness on value-set fibres † |
| Σ⁰₃ | all computable points | Σ⁰₃ (W3) | entire functions with computable witnesses ‡ |
| Σ¹₁ | all points of a non-σ-compact space | Σ¹₁ (W4) | H10 over O(ℂ²) with e^{2πiz_j}, Witt vectors with Frobenius, shift rings (Hexagon 00734); uncountability of value-set fibres † |

**Corollary 4.1.** In every row where both are known, the Theorem 1 bound equals the completeness level. The only missing cell is a *positive* Π⁰₁-complete problem whose witnesses range over a compact *algebraic* domain, and Remark 2.1 explains why: compact algebraic witness domains over ℝ or ℚ_p are tame and collapse to decidable.

**Corollary 4.2 (where Σ¹₁ comes from).** By Corollary 1.1(a), the Σ¹₁-completeness in the last row forces witnesses of unbounded growth. The witnesses must lie in no effectively σ-compact class, so not among functions of finite order, and must not be computable. This matches the earlier entire-function ladder, which drops to Σ⁰₂ for exponential type and to Σ⁰₃ for computable witnesses. Theorem 1 shows that the drop is forced, not an artefact of the particular proof.

---

## 5. Moduli questions on a fixed variety: where they sit

- *Chains of rational curves (R-equivalence) on a fixed X over ℚ.* The witnesses are finite chains of morphisms ℙ¹ → X over ℚ, which form a discrete countable class, so the problem is Σ⁰₁ by (W0). Completeness on one fixed smooth projective variety is the antecedent result (Hexagon 00539 and extension). Index sets: Theorem 3 applies once the construction is a pattern interface. That condition has not been checked against the antecedent's proof, so we do not claim it.
- *Picard jumps and Hodge loci of one family 𝒳 → S over ℚ.* "ρ(𝒳_s) ≥ r" at an algebraic point s is Σ⁰₁ (witness divisors and a nonzero Gram minor). The rank parameter is bounded by b₂, so the answer set in r is finite and Theorem 3 cannot apply in that parameter. Fixed-object universality would have to come from the base point s. The Noether–Lefschetz and Hodge loci are countable unions of algebraic subvarieties (Cattani–Deligne–Kaplan), so their rational points form a Σ⁰₁ set. Whether that set can be undecidable for one fixed family is open. A positive answer would need an interface carrying unbounded discrete data through Hodge classes, and none is known.
- *Topology of rational points.* Every level from Σ⁰₁ to Σ¹₁ is realised (companion package).
