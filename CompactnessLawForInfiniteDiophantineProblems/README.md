# A compactness law for infinite Diophantine problems: where Σ⁰₁, Π⁰₁, Π⁰₂, Σ⁰₂ and Σ¹₁ come from

**Status: informal, not independently audited.** The tools are classical: König's lemma,
Tychonoff, ω-saturation, Kleene's normal form. The contribution is one placement law, which
recovers the arithmetical and analytical levels found separately across the Manin and
Hilbert-tenth programme, and two predicted cases. The first predicted case is proved: the hyperreal
field has the same first-order theory as `ℝ`, yet infinite concurrence realisability drops
there from `Σ¹₁`-complete to `Π⁰₁`.

## Setting

Let `K` be a structure (a ring or field in the language of rings with integer constants). An
**infinite Diophantine instance** is a computable set `Φ` of quantifier-free formulas
(polynomial equations and inequations over `ℤ`), each in finitely many of countably many
variables `x_0, x_1, …`. It is *realisable* in `K` if some assignment `ℕ → K` satisfies all of
`Φ`. Finite instances are `H10`-type problems. Infinite point-line configurations, periodic
chains, difference systems over `K^ℕ` with the shift `σ`, systems over countable products, and
pointwise systems over function rings are all infinite instances. The levels below are for
families of instances given by indices.

`Th_∃(K)` denotes the set of existential sentences true in `K`. For a field, inequations are
existential (`x ≠ 0 ⟺ ∃y xy = 1`), so `Th_∃(K) ≡_m H10(K)` with inequations allowed.

## The law

| Witness structure | Level of realisability | Mechanism |
|---|---|---|
| finitely many witnesses (finite instance) | `Σ⁰₁(Th_∃ K)` | search |
| countably many witnesses, **with finite character**: `K` ω-saturated, or witnesses range over a compact space and `Φ` defines closed sets | `Π⁰₁(Th_∃ K)` | compactness: realisable iff every finite part is |
| countably many **uncoupled** finite blocks (disjoint variables) | `Π⁰₂(Th_∃ K)` | `∀` block `∃` witness |
| function-ring witnesses in a **σ-compact** family (growth bounds) | `Σ⁰₂` | `∃` compact piece, then compactness |
| countably many **coupled** witnesses, no finite character | `Σ¹₁` | `∃` path through a tree with infinite branching |
| witnesses restricted to a Turing ideal `𝒞` | "computable tree has a path in `𝒞`" | ladder |
| witnesses in a non-Polish space | no analytical bound (can be independent of ZFC) | ceiling |

**Theorem 1 (compactness law).**
1. If `K` is ω-saturated, an infinite instance `Φ` is realisable in `K` iff every finite
   subset of `Φ` is. Hence realisability of computable infinite instances is
   `Π⁰₁(Th_∃ K)`.
2. The same conclusion holds if every variable ranges over a compact Hausdorff space (for
   example a finite ring, `ℤ_p`, `𝔽_q[[t]]`, or a product of such) and every formula of `Φ`
   defines a closed set.
3. If `Φ` is a disjoint union of finite blocks in pairwise disjoint variables, realisability
   is `Π⁰₂(Th_∃ K)`.
4. For countable computable `K`, realisability of computable infinite instances is `Σ¹₁`.

*Proof.* (1) Realise the variables one at a time. Suppose `a_0,…,a_{n−1}` are chosen so that
every finite subset of `Φ(a_0,…,a_{n−1}, x_n, x_{n+1}, …)` is realisable in `K`. The set
`q_n(x_n) = {∃ x_{>n} ⋀Ψ : Ψ ⊆ Φ finite}` is a type in one variable over finitely many
parameters. Every finite part of it is realisable (conjunctions are again of this form), so
ω-saturation realises it by some `a_n`, and the invariant is preserved. The assignment
`(a_n)` satisfies every formula of `Φ`, because each formula mentions finitely many variables
and is in `q_n` for the largest of them. The finite parts are existential sentences, so the
condition is `∀ finite Ψ ⊆ Φ: ∃⋀Ψ ∈ Th_∃(K)`, which is `Π⁰₁` in `Th_∃(K)`.
(2) Tychonoff: the sets defined by finite parts of `Φ` are closed in the compact product and
have the finite intersection property.
(3) `∀` blocks `∃` realisation of the block.
(4) An assignment is a function `ℕ → K`; satisfying `Φ` is arithmetical (indeed `Π⁰₁` relative
to the assignment and the diagram of `K`); existence of such a function is `Σ¹₁`. ∎

Fact (1) is the standard realisation of countable types in ω-saturated models; the point here
is what it does to the levels in the Manin programme. Part (1) is a precise form of the
"finite character" condition used informally in `InfiniteConcurrenceAnalyticalHierarchy`
(`fd386c0`): ω-saturation is a sufficient intrinsic criterion for finite character.

**Theorem 2 (every row is attained by a result of the programme).**

| Row | Instance | Exact level | Source |
|---|---|---|---|
| finite | `H10(ℤ)`, finite configurations over `ℚ(t)`, Manin 7.2 | `Σ⁰₁`-complete | DPRM; `BilinearDiophantineUndecidability` |
| finite character, compact | countable products of finite prime fields | `Π⁰₁`-complete | `DiophantineLatticeTransferLaws` (`930e733`) Thm III.1(2) |
| finite character, combinatorial | infinite configurations of concurrence degree `≤ 2` | `Π⁰₁`, field-independent | `fd386c0` |
| finite character, finite field | periodic chains / `H10(𝔽_q^ℕ, σ)` | decidable (`≤ Π⁰₁`) | `fd386c0` |
| finite character, saturated | periodic chains over algebraically closed fields | decidable (`≤ Π⁰₁`) | `fd386c0` |
| uncoupled | pointwise systems with evaluation, interpolation, integrality | `Π⁰₂`-complete | `AnalyticCompletenessOfDiophantineProblemsInTwoVariables` (`d47a92e`), item 4 |
| uncoupled | countable products of computable subrings of `ℚ` | `Π⁰₂`-complete | `930e733` Thm III.1(1) |
| σ-compact | `H10` over entire functions of exponential type with `z_j, e^{2πiz_j}` | `Σ⁰₂`-complete | `GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo` (`1d9f3f2`) |
| ladder | the same systems with computable witnesses | `Σ⁰₃`-complete; `Σ⁰_{n+3}` for `0^{(n)}`; `Π¹₁` for HYP | `WitnessEffectivityLadderForAnalyticHilbertTenth` (`a5b297c`) |
| coupled | `H10(O(ℂ²))` with `z_j, e^{2πiz_j}` (lines `z₂ = n` coupled at `(n,n), (n+1,n)`) | `Σ¹₁`-complete | `d47a92e` |
| coupled | periodic chains of concurrence degree `≥ 3` over `ℝ`, `ℚ`, `ℝ_alg` | `Σ¹₁`-complete | `fd386c0` |
| coupled | zero sets with a Diophantine copy of `ℤ` (`sin πz`, `1/Γ`, …) | `Σ¹₁`-complete | `ZeroSetCriterionForAnalyticCompleteness` (`0200007`) |
| non-Polish | Sierpiński ring `𝔽_2^{ℝ²}/(V+H)`; ultrapowers with a named element | `1 = 0` iff CH; continuum many values | `CeilingTheoremsForHilbertTenthProblems` (`36eaad3`) |

Two further rows are explained by the same mechanism, read as a *basis* statement. A countable
computable family `D` of witnesses is a **computable basis** if every realisable instance has a
realisation in `D`. With a computable basis the level drops to `Σ⁰₁` (search `D`).
- The semialgebraic section principle `SSP_0` (finite fibres, semialgebraically locally trivial
  families) is a computable basis for continuous witnesses, which is why `C⁰` and `C^k` problems
  in those classes are `Σ⁰₁` (`SemialgebraicSectionPrincipleScopeAndSmoothFailure`, `b675f15`;
  `MyhillCollapseForDiophantineProblems`, `5530c26`). Its failure for `C^∞`
  (`y² = x g²`, `y(1) = 1`) is the reason those rings are still placed only at `Σ¹₁`.
- Over a computable large perfect field one smooth point yields infinitely many, so "infinitely
  many solutions" has the existence witnesses as a basis and collapses from `Π⁰₂` to `Σ⁰₁`
  (`InfinitelyManyPointsAcrossRings`, `58407d0`). Over `D[T]` there is no such basis and the
  problem is `Π⁰₂`-complete (same package).
- In the opposite direction, realisable periodic chains of degree `≥ 3` over `ℝ` with no
  hyperarithmetic realisation (`GodelianConfigurationsAtConcurrenceThree`, `f26e069`) are the
  absence of a HYP basis. By Kleene's basis theorem this absence is the expected signature of
  `Σ¹₁`-completeness.

The `Σ¹₁` rows all sit where **two things fail together**: there is no compactness (no
saturation, no bound) and the witnesses are coupled (each coordinate constrains the next).
Dropping either one gives a lower row. `d47a92e` item 4 (uncoupled, `Π⁰₂`) and `fd386c0`
(`Δ ≤ 2`, compact combinatorics, `Π⁰₁`) are the two one-sided controls, and both were observed
in those packages without being connected to each other.

## Predicted cases

**Theorem 3 (same theory, different level).** Let `*ℝ = ℝ^ℕ/U` and `*ℚ = ℚ^ℕ/U` be
ultrapowers by a nonprincipal ultrafilter. Then:
1. Realisability of periodic chains of concurrence degree `≥ 3` over `*ℝ`, and `H10(*ℝ^ℕ, σ)`,
   are `Π⁰₁`. Over `ℝ` the same problems are `Σ¹₁`-complete (`fd386c0`), although
   `Th(*ℝ) = Th(ℝ)`.
2. The same problems over `*ℚ` are `Π⁰₂` (`Π⁰₁` relative to `Th_∃(ℚ)`, which is `Σ⁰₁`). Over
   `ℚ` they are `Σ¹₁`-complete, unconditionally (`fd386c0`).
3. Over the ultrapower `*ℚ_p`, they are `Π⁰₁` (`Th_∃(ℚ_p)` is decidable by
   Ax–Kochen–Ershov/Macintyre).

*Proof.* Countably incomplete ultrapowers are `ℵ₁`-saturated, and `Th_∃` is preserved by Łoś.
Apply Theorem 1(1). Tarski gives decidability of `Th_∃(ℝ)`. For a periodic chain, or a
difference system over `K^ℕ` with the shift, the realisation is an infinite instance whose
finite parts are prefixes. ∎

So the analytical level of infinite concurrence and of difference-ring `H10` is **not** a
function of the first-order theory of the field. It is a function of the theory together with
saturation. This explains the open `ℚ_p` case of `fd386c0`: `ℚ_p` is locally compact, but the
non-degeneracy conditions of a configuration are open, not closed, so Theorem 1(2) does not
apply, and `ℚ_p` is not ω-saturated. The law therefore leaves `ℚ_p` in the same position as `ℝ`.

**Conjecture 4.** Periodic chains of concurrence degree `≥ 3` over `ℚ_p` are
`Σ¹₁`-complete. *Evidence:* the `ℝ` proof needs only unbounded witnesses plus coupling, and
both are available in `ℚ_p` (unbounded valuations). The obstacle is the lack of an order for the
von Staudt bookkeeping. The ultrapower `*ℚ_p` is `Π⁰₁` by Theorem 3, so any proof must use
non-saturation of `ℚ_p`.

**Theorem 5 (compact difference rings).** For every compact ring `O` whose finite quotients
`O/𝔪^k` are uniformly computable finite rings (for example `ℤ_p`, `𝔽_q[[t]]`), `H10(O^ℕ, σ)`
with integer coefficients is `Π⁰₁`. Each truncation `H10((O/𝔪^k)^ℕ, σ)` is decidable.

*Proof.* A difference system is an infinite instance with closed conditions in the compact
space `O^ℕ` (Theorem 1(2)). Its solvability is therefore equivalent to solvability of every
finite part. Solvability modulo `𝔪^k` for all `k` suffices: if every truncation has a solution,
the images of the solution sets of the deeper truncations are nonempty compact sets forming an
inverse system with nonempty limit. A truncation is a finite-alphabet shift of finite type,
since the equations involve finitely many shifts. Such a shift is nonempty iff its finite
transition graph has a cycle, which is decidable. ∎

Whether `H10(ℤ_p^ℕ, σ)` is decidable needs a Greenberg-type bound for difference systems.
We leave it open.

## Status of the law

- **Proved:** Theorem 1, Theorem 3, Theorem 5, and the placement of every row of Theorem 2.
  The levels themselves are imported from the cited packages, which are informal and not
  independently audited.
- **Necessary, not sufficient.** By Theorem 1, a `Σ¹₁`-complete problem over a field with
  arithmetical `Th_∃(K)` cannot have finite character. The converse fails. `ℚ̄` is not
  ω-saturated: the type "`x` is transcendental" is finitely realisable but not realised. Yet
  `fd386c0` reports periodic chains decidable over algebraically closed fields. So lack of finite
  character is necessary for the `Σ¹₁` row but does not by itself produce it. Coupling must also
  be present, and the periodic restriction can remove it.
- **Counterexample to the naive form** "compact witness space ⇒ decidable": countable products
  of finite prime fields are compact and `Π⁰₁`-complete (`930e733`). Compactness gives
  `Π⁰₁`, not decidability. Decidability over `𝔽_q` and over algebraically closed fields comes
  from periodicity together with finiteness or quantifier elimination, not from compactness alone.

## Open questions

1. Are periodic chains of degree `≥ 3` over `*ℝ` decidable, or `Π⁰₁`-complete?
2. Conjecture 4 (`ℚ_p`).
3. Is `H10(ℤ_p^ℕ, σ)` decidable?
4. Placing `C^∞(ℂ)`-type rings: is there a computable basis of `ℝ_exp`-definable witnesses (the
   conjecture of `b675f15`)? A positive answer would move them from `Σ¹₁` to `Σ⁰₁`.

## Credits

König, Tychonoff, Kleene (normal form, basis theorem); Chang–Keisler for saturation of
ultrapowers; Tarski; Ax–Kochen, Ershov, Macintyre for `ℚ_p`. Prior packages:
`InfiniteConcurrenceAnalyticalHierarchy` (`fd386c0`), `GodelianConfigurationsAtConcurrenceThree`
(`f26e069`), `AnalyticCompletenessOfDiophantineProblemsInTwoVariables` (`d47a92e`),
`GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo` (`1d9f3f2`),
`WitnessEffectivityLadderForAnalyticHilbertTenth` (`a5b297c`),
`ZeroSetCriterionForAnalyticCompleteness` (`0200007`), `CeilingTheoremsForHilbertTenthProblems`
(`36eaad3`), `SemialgebraicSectionPrincipleScopeAndSmoothFailure` (`b675f15`),
`MyhillCollapseForDiophantineProblems` (`5530c26`), `InfinitelyManyPointsAcrossRings`
(`58407d0`), `DiophantineLatticeTransferLaws` (`930e733`).
