# Fidelity audit of eight Left to Solve logic and Busy Beaver results

## 1. MathOverflow 363473: the ProvabilitySystem abstraction

### 1.1 The structure

The accepted Lean statement (lefttosolve2/open-math-agents PR #235931) defines a `ProvabilitySystem` with the following fields:

- a type `Form`;
- connectives `bot`, `imp`, `box`;
- a quantifier `forallForm : (Form → Form) → Form`;
- a predicate `Prov : Form → Prop`.

It requires these axioms:

- modus ponens;
- the axioms `K`, `S` and `((A→⊥)→⊥)→A`;
- `forall_elim : Prov(forallForm P → P φ)` for all `P` and `φ`;
- `forall_intro : (∀φ, Prov(A → P φ)) → Prov(A → forallForm P)`;
- the Hilbert–Bernays–Löb conditions for `box`;
- a Gödel fixed point `G ↔ ¬□G`.

The theorem proves Gödel's second theorem and the answer to the question for every such `S`. It then exhibits one consistent `S` in which `D = ¬∀φ(□φ ∨ □¬φ)` is undecidable.

The rule `forall_intro` ranges over *all meta-level functions* `P : Form → Form` and has infinitely many premises. It is an ω-rule. It forces the following.

**Theorem 1.** For every `ProvabilitySystem S`, the Lindenbaum algebra `𝔅_S = Form/≡`, where `A ≡ B` iff `Prov(A→B)` and `Prov(B→A)`, is a complete Boolean algebra. If `Form` is countable, then `𝔅_S` is finite.

*Proof.*

1. **𝔅_S is a Boolean algebra.** The axioms `K`, `S` and `((A→⊥)→⊥)→A`, with modus ponens, form Church's system P₂. It proves every classical tautology in `→, ⊥`. Hence `Prov` contains all substitution instances of tautologies and is closed under modus ponens. The relation `A ≤ B :⇔ Prov(A→B)` is a preorder, and its quotient is a Boolean algebra: the Lindenbaum–Tarski construction. Meets, joins and complements are given by the usual `→, ⊥`-definable connectives.
2. **𝔅_S is complete.** Let `X ⊆ 𝔅_S` be nonempty, and choose `P : Form → Form` whose image meets exactly the classes in `X`. This is possible because `X` has at most `|Form|` elements: send each formula to a representative of some class in `X`, using every class. By `forall_elim`, `[forallForm P] ≤ x` for all `x ∈ X`. If `[A] ≤ x` for all `x ∈ X`, then `Prov(A → Pφ)` for every `φ`, so `[A] ≤ [forallForm P]` by `forall_intro`. Thus `[forallForm P] = ⋀X`. The empty meet is `[⊥→⊥]`. A Boolean algebra with all meets is complete.
3. **Countable implies finite.** An infinite Boolean algebra contains an infinite antichain of pairwise disjoint nonzero elements `a₀, a₁, …`. If it is complete, the map `Y ↦ ⋁_{i∈Y} a_i` (for `Y ⊆ ℕ`) is injective, since `a_j ≤ ⋁_{i∈Y} a_i` iff `j ∈ Y` by disjointness. So an infinite complete Boolean algebra has at least `2^{ℵ₀}` elements, and a countable one is finite.

∎

**Corollary 2.** No consistent recursively axiomatized theory `F` containing elementary arithmetic is an instance in which `Form` is its set of sentences and `Prov` is `F`-provability. The intended systems of the question are therefore *not* covered by the universal half of the Lean theorem.

*Proof.* `F` has countably many sentences, so by Theorem 1 it suffices to show that its Lindenbaum algebra is infinite. Suppose it were finite. Since `F` is consistent, the algebra is nontrivial and has an atom `[σ]`. Then `F + σ` is consistent. It is also complete: for every `φ`, either `[σ] ≤ [φ]` or `[σ] ≤ [¬φ]`. And it is recursively axiomatized and contains elementary arithmetic. This contradicts the Gödel–Rosser theorem. ∎

**Remarks.**

1. The Lean witness of part (5) is the 8-element algebra `Bool³` with `□(a,b,c) = (1, a, a∧b)`. This is the Magari algebra of a 3-point Gödel–Löb frame. By Theorem 1, every countable witness looks like this.
2. The proofs of parts (1)–(4) in the Lean file are sound for genuine theories, when `forall_intro` is replaced by the uniform internal argument `Prov(□⊥ → ∀x □x)`. The *mathematics* of the answer is right and classical: `F ⊢ D ↔ Con(F)`, so a consistent `F` does not prove `D`. The *formal statement* does not say this about any arithmetic theory.

**Verdict: vacuous for the intended instances.** The abstraction is satisfiable, but only by systems that are not theories of arithmetic. The result proved is classical (Gödel; see also Kreisel's discussion of formalized incompleteness).

## 2. Math Stack Exchange 4932367: Busy Beaver oracle self-consistency

The question asks for relations between values of `Σ(n)` that let one check an oracle's self-consistency. The Lean statement (PR #201484) proves only that adding an unused state preserves every run. This gives the weak monotonicity `Σ(n) ≤ Σ(n+1)`.

**Proposition 3 (strict monotonicity, classical).** `Σ(n+1) ≥ Σ(n) + 1`.

*Proof.* Take an `n`-state champion. Redirect its halting transition, keeping the written symbol and the move, to a new state `h`:

- in `h` on `0`: write `1` and halt;
- in `h` on `1`: write `1`, move right, stay in `h`.

The tape has finitely many 1s, so `h` reaches a `0` and adds exactly one `1`. ∎

**Proposition 4 (no complete computable checker is sound infinitely often).** Let `C(n, v)` be a computable predicate with `C(n, Σ(n))` for all `n`. Then for infinitely many `n` there is a `v ≠ Σ(n)` with `C(n, v)`.

*Proof.* Suppose instead that for all `n ≥ n₀`, `Σ(n)` is the only `v` with `C(n, v)`. Then `n ↦ (least v with C(n, v))` is computable and equals `Σ` on `[n₀, ∞)`. This contradicts Rado's theorem that `Σ` eventually exceeds every computable function. ∎

**Proposition 5.** Let `T` be a c.e. theory that proves only true statements of the form `Σ(n) = v`. Then `T` proves such a statement for only finitely many `n`.

*Proof.* Suppose `E = {(n, v) : T ⊢ Σ(n) = v}` has infinitely many first coordinates. Define `g(m)` by enumerating `E` until a pair `(n, v)` with `n ≥ m` appears, and output `v`. By soundness, `g(m) = Σ(n) ≥ Σ(m)` by Proposition 3. So `g` is a total computable function dominating `Σ`, a contradiction. ∎

Thus an oracle for `Σ` can be checked against any fixed consistent theory only finitely often. Monotonicity-type relations (Propositions 3–4) can never certify it.

**Verdict: weakened and trivial.** The Lean statement is a one-step simulation lemma and answers only a weak form of the follow-up question.

## 3. MathOverflow 515596: universal machines and BB of ZFC

The question asks whether, given a universal machine `M_U` with `N` states, ZFC cannot compute `BB(N)`. The Lean statement (PR #183705) is

  `∀ n, ¬ ComputablePred (fun c : Nat.Partrec.Code => (c.eval n).Dom)`,

which is the undecidability of the halting problem. It is proved in one line by Mathlib's `ComputablePred.halting_problem`.

- **Fidelity: vacuous.** The statement says nothing about Turing machines with a given number of states, nor about Busy Beaver.
- **The answer.** Busy Beaver counts runs *from the blank tape*. A universal machine on the blank tape performs one fixed computation, not the simulation of `M_ZFC`. So `N_U` states give no independence. What one needs is a machine that, from the blank tape, halts iff ZFC is inconsistent. The size of such a machine is the independence threshold. The best published threshold we know for ZF and ZFC is 159 working states: the ZF159 construction among E. Glazer's archived busy-beaver constructions (December 2026). It is computer-checked and paper-audited, but not certified in a proof assistant. Since `Con(ZF) ↔ Con(ZFC)` is provable in PA, the same machine works for ZFC.

## 4. Short verdicts on the remaining items

- **MathOverflow 257015** (decidable open problems; `mo-257015.lean`, @IvanWest33). The statement certifies that an exhaustive search over `3250×3250` adjacency tables decides the existence of a strongly regular graph `srg(3250, 57, 0, 1)`, the missing Moore graph.
  - Fidelity: faithful as an example.
  - Novelty: trivial (any finite existence question is decidable) and already known (Elkies' example on MathOverflow). The open problem itself is untouched.
- **MathOverflow 325219** (succinct circuits; `mo-325219.lean`, @AndrewG179). The statement is a lemma about repeated squaring in the free monogenic semigroup: a table of `2^k` precomputed powers versus `2^k − 1` multiplications.
  - Fidelity: weakened to a toy instance of the trade-off asked about in the question's second part. It says nothing about succinct circuits or NEXPTIME-completeness. Those are classical: Galperin–Wigderson; Papadimitriou–Yannakakis.
  - Novelty: trivial.
- **MathOverflow 57828** (`P = NP ⇒ EXP ⊄ SIZE(o(2^n/n))`; PR #249875, @vadimloginov). The statement formalizes three ingredients: Shannon's counting bound, two binary searches, and their combination for an abstract complexity measure.
  - Fidelity: weakened. There is no complexity class, no `P = NP` hypothesis and no uniformity, so the implication itself is not stated. The question's title also misstates the exercise: the intended conclusion is that EXP contains functions *requiring* circuits of size `Ω(2^n/n)`.
  - Novelty: already known (Kannan; Miltersen–Vinodchandran–Watanabe).
- **MathOverflow 225204** (PR #232733). Faithful. Sharpened in the package HilbertSystemDecidabilityIsSigma3Complete: the meta-problem is Σ⁰₃-complete.
- **MathOverflow 452326** (`mo-452326.lean`). Faithful. It answers Question 1 negatively. We give a short written proof, and an obstruction for Question 2, in the package DecidablePlusExpansionNotFinitelyAxiomatizableOverInduction.
