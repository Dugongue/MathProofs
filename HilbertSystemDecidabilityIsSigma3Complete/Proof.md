# Decidability of finite Hilbert systems is Σ⁰₃-complete

## 1. Setting

We use the setting of the Lean statement accepted on Left to Solve for MathOverflow 225204 (lefttosolve2/open-math-agents PR #232733).

- **Formulas.** Fix a finite signature with four constants `z, s, l, r` and three binary connectives `pair, comp, prec`, together with a unary *variable former* `v(·)`. In the Lean statement these are the constructors of `Nat.Partrec.Code`, used purely as syntax: `zero, succ, left, right, pair, comp, prec`, and `rfind'` as the variable former, so `v(t)` is the variable named by the formula `t`. Write `F` for the set of formulas. It carries a computable bijection with ℕ.
- **Rules and systems.** A rule is a pair `(P, c)` where `P` is a finite list of formulas (the premises) and `c` is a formula (the conclusion). A rule with no premises is an axiom schema. A *system* `h` is a finite list of rules.
- **Substitution.** For `σ : F → F`, `inst σ` replaces every variable `v(t)` by `σ(t)` and leaves the other constructors unchanged.
- **Derivability.** `Proves h` is the least set of formulas closed under the following condition: if `(P, c) ∈ h`, `σ : F → F`, and `inst σ p ∈ Proves h` for every `p ∈ P`, then `inst σ c ∈ Proves h`.
- **The meta-problem.** `Dec = { h : Proves h is a computable subset of F }`.

The Lean statement asserts that `Dec` is computable. The accepted Lean proof refutes this. We determine the exact arithmetical complexity of `Dec`.

## 2. Main theorem

**Theorem 1.** `Dec` is Σ⁰₃-complete under computable many-one reductions. Its complement, the set of systems whose derivability problem is undecidable, is Π⁰₃-complete.

**Corollary 2.** `Dec` is not computable from `0''`. Neither `Dec` nor its complement is c.e. relative to `0'`. In particular, no algorithm with an oracle for the halting problem, or even for the halting problem relativised to the halting problem, decides which finite Hilbert systems are decidable.

*Proof of the corollary.* A Σ⁰₃-complete set is not Π⁰₃ (by the arithmetical hierarchy theorem), and a set computable from `0''` is Δ⁰₃. Neither `Dec` nor its complement is Σ⁰₂ = Σ¹(0'), since a Σ⁰₂ set reduces only Σ⁰₂ sets. ∎

## 3. Upper bound

**Lemma 3 (uniform enumerability).** There is a computable function `g` with `W_{g(h)} = Proves h` for every system `h` (identifying `F` with ℕ).

*Proof.* A derivation is a finite tree. Each node is labelled by a rule `(P, c) ∈ h` and by a finite substitution, meaning values of `σ` on the finitely many variable names that occur in `P` and `c`. The node's children derive the instantiated premises, and the node itself derives the instantiated conclusion. Values of `σ` on names that do not occur in the rule do not affect `inst σ` on that rule, so finite substitutions suffice. Whether a finite labelled tree is a correct derivation is decidable, uniformly in `h`. Enumerating all finite trees enumerates `Proves h`. ∎

**Lemma 4.** `Dec ∈ Σ⁰₃`.

*Proof.* A c.e. set `W` is computable iff its complement is c.e. So

  `h ∈ Dec  ⇔  ∃ j ∀ x [ (x ∈ W_{g(h)} ∨ x ∈ W_j) ∧ ¬(x ∈ W_{g(h)} ∧ x ∈ W_j) ]`.

The bracket is the conjunction of a Σ⁰₁ and a Π⁰₁ condition, hence Δ⁰₂. Then `∀x` gives Π⁰₂, and `∃j` gives Σ⁰₃. ∎

## 4. Lower bound

We use the classical theorem that `REC = { e : W_e is computable }` is Σ⁰₃-complete (Rogers; see Soare, *Recursively Enumerable Sets and Degrees*, Ch. IV). It is convenient to index c.e. sets by single-tape Turing machines `M_e` with tape alphabet `{0, 1, b}` (b is the blank), state set `{0, …, k_e}` with start state `0` and one halting state `k_e`. Inputs are binary words. Let `H_e = { w ∈ {0,1}* : M_e halts on w }`. The family `(H_e)` is an acceptable enumeration of the c.e. subsets of `{0,1}* ≅ ℕ`, so `{ e : H_e computable }` is Σ⁰₃-complete.

### 4.1 Encoding a finite first-order signature

Write numerals `n̄` by `0̄ = z` and `(n+1)‾ = comp(s, n̄)`. For an `m`-ary symbol with tag `k`, set

  `f_k(X₁, …, X_m) = pair(k̄, pair(X₁, pair(X₂, … pair(X_m, z) …)))`.

This encoding is injective, and decoding is computable. We use the following tagged symbols:

- `nil` (0-ary), `cons(a, L)`, `In(X)`, `C(X, N, L, Q, R)`, `Hlt(X)`;
- the tape letters `0, 1, b`, as the numerals `0̄, 1̄, 2̄`;
- states, as numerals.

A binary word `w = a₁…a_m` is encoded as `⌜w⌝ = cons(a₁, cons(a₂, … cons(a_m, nil)))`. A tape half is encoded as a list of letters in the same way. The left half is stored nearest-cell-first. The variable former `v(·)` is used only for the pattern variables `X, N, L, R` and so on. No rule below contains the variable former anywhere else.

### 4.2 The system h_e

For the transition function `δ_e` of `M_e`, the system `h_e` consists of the following rules. Read `A₁, …, A_p ⊢ B` as the rule `([A₁, …, A_p], B)`. All capital letters are variables.

1. `⊢ In(nil)`.
2. `In(X) ⊢ In(cons(0, X))` and `In(X) ⊢ In(cons(1, X))`.
3. `In(X) ⊢ C(X, 0̄, nil, 0̄, X)`.
4. For each state `q ≠ k_e` and letter `a` with `δ_e(q, a) = (q', a', →)`:
   - `C(X, N, L, q̄, cons(a, R)) ⊢ C(X, comp(s, N), cons(a', L), q̄', R)`;
   - if `a = b`, also `C(X, N, L, q̄, nil) ⊢ C(X, comp(s, N), cons(a', L), q̄', nil)`, which reads an empty right half as a blank.
5. For each `q ≠ k_e` and `a` with `δ_e(q, a) = (q', a', ←)`:
   - for each letter `c`: `C(X, N, cons(c, L), q̄, cons(a, R)) ⊢ C(X, comp(s, N), L, q̄', cons(c, cons(a', R)))`;
   - at the left end: `C(X, N, nil, q̄, cons(a, R)) ⊢ C(X, comp(s, N), nil, q̄', cons(a', R))`;
   - if `a = b`, the same rules with `nil` in place of `cons(a, R)` on the left of `⊢` and with `R := nil` on the right.
6. `C(X, N, L, k̄_e, R) ⊢ Hlt(X)`.

The map `e ↦ h_e` is computable.

### 4.3 What h_e derives

For a word `w`, let `cfg_n(w) = (L_n, q_n, R_n)` be the configuration of `M_e` on input `w` after `n` steps, in the tape encoding above. Let `t_e(w) ∈ ℕ ∪ {∞}` be the halting time. Writing `R_n` with an empty right half is the canonical form, because the blank rules treat `nil` as `b`, and a written blank is kept as a letter `b` in the list.

**Lemma 5.** `Proves h_e` equals the union of three sets:

- `{ In(⌜w⌝) : w ∈ {0,1}* }`;
- `{ C(⌜w⌝, n̄, cfg_n(w)) : w ∈ {0,1}*, n ≤ t_e(w) }`;
- `{ Hlt(⌜w⌝) : w ∈ H_e }`.

*Proof.* (⊇) Induction on `|w|` for `In`, then on `n` for `C`, then rule 6.

(⊆) Induction on derivations. Each rule's conclusion has head `In`, `C` or `Hlt`, and each premise has head `In` or `C`. So, by the induction hypothesis, every premise instance is in the displayed union. Take the cases in turn.

- Rule 2 or 3 applied to `In(⌜w⌝)` gives `In(⌜0w⌝)`, `In(⌜1w⌝)` or `C(⌜w⌝, 0̄, cfg_0(w))`. Here the variable `X` must be instantiated by `⌜w⌝`, since instantiation is syntactic and the encoding is injective.
- In rules 4–5, the premise `C(⌜w⌝, n̄, cfg_n(w))` with `n ≤ t_e(w)` matches the pattern of a rule for state `q` only when `q_n = q ≠ k_e`, so `n < t_e(w)`. The patterns for distinct `(q, a)`, and for `cons` versus `nil` and the left-end cases, are pairwise non-unifiable with a ground configuration. So exactly one rule matches, with a unique instantiation, and its conclusion is `C(⌜w⌝, (n+1)‾, cfg_{n+1}(w))`.
- Rule 6 applies only when `q_n = k_e`, that is `n = t_e(w) < ∞`, and gives `Hlt(⌜w⌝)` with `w ∈ H_e`.

∎

**Lemma 6.** `Proves h_e` is computable iff `H_e` is computable.

*Proof.* (⇐) Given a formula `φ`, decode it. Accept `In(t)` iff `t = ⌜w⌝` for a binary word. Accept `C(t, ν, L, Q, R)` iff `t = ⌜w⌝`, `ν = n̄`, `M_e` on `w` runs at least `n` steps (simulate at most `n` steps), and `(L, Q, R) = cfg_n(w)`. Accept `Hlt(t)` iff `t = ⌜w⌝` and `w ∈ H_e`. Reject everything else. By Lemma 5 this decides `Proves h_e`.

(⇒) `w ∈ H_e ⇔ Hlt(⌜w⌝) ∈ Proves h_e`. ∎

*Proof of Theorem 1.* By Lemma 6, `e ∈ {e : H_e computable} ⇔ h_e ∈ Dec`, a computable many-one reduction from a Σ⁰₃-complete set. Lemma 4 gives membership. The complement statement follows. ∎

## 5. Remarks

1. **Fixed signature.** The theorem holds for the fixed signature of the Lean statement. Any finite signature with at least one binary connective and one constant suffices for §4.1.
2. **Deterministic systems.** The reduction uses only rules whose premises and conclusions are built from pattern variables and fixed ground subterms. The systems `h_e` are deterministic, so every derivable formula has a unique derivation. Hence the same reduction shows that `{ h : Proves h is computable }` remains Σ⁰₃-complete for the subclass of *deterministic* Hilbert systems.
3. **Relation to the Lean proof.** The Lean proof in PR #232733 compiles `Turing.ToPartrec` programs into rule families and derives a contradiction with the undecidability of halting. That establishes that `Dec` is not computable. Theorem 1 places `Dec` exactly at Σ⁰₃, whereas the Lean result shows only that `Dec` is not Δ⁰₁.
