# Gödelian configurations at concurrence three — proofs

Informal mathematics, self-checked once, not independently audited. Notation and the transfer
theorem are from InfiniteConcurrenceAnalyticalHierarchy (`fd386c0`, below "the transfer
package"): incidence systems `S = (P, L, I, N)` with required incidences and separations, weak
realisation, point-degree `Δ`, periodic chains `G^ℕ` of a finite gadget, and the reductions
`Φ : difference systems → gadgets`, `Ψ : gadgets → difference systems` with
`D solvable in k^ℕ ⟺ Φ(D)^ℕ realisable over k`.

Throughout, `T` is a consistent computably axiomatised theory extending ZFC. "`T` decides `X`"
means `T ⊢ X` or `T ⊢ ¬X`. For a finite system `S` and a field `k`, `Real_k(S)` is the sentence
"`S` is realisable over `k`"; for a gadget `G`, `Real_k(G^ℕ)` likewise.

## 1. No independence where the theory of the field is decidable

**Theorem 1.1.** Let `k` be one of `ℝ`, `ℂ`, `ℚ_p`, `F_q`, or any field whose complete theory
has a computable axiomatisation that ZFC proves `k` satisfies. Then for every finite system `S`
(any `Δ`), ZFC decides `Real_k(S)`.

*Proof.* `Real_k(S)` is equivalent (provably in ZFC, by writing out coordinates; separations
via `∃` inverses) to `k ⊨ φ_S` for an existential ring sentence `φ_S`. The theories RCF, ACF_0,
`Th(ℚ_p)` (Ax–Kochen, Ershov) and `Th(F_q)` are complete with computable axiomatisations, and
ZFC proves that `ℝ, ℂ, ℚ_p, F_q` are models. Completeness gives `Ax ⊢ φ_S` or `Ax ⊢ ¬φ_S`, and
ZFC proves `k ⊨ Ax`. ∎

**Theorem 1.2 (periodic chains below the wall and over ℂ, F_q).** ZFC decides
`Real_k(G^ℕ)` for every gadget `G` when (a) `Δ(G) ≤ 2` and `k` is any infinite field with ZFC
proving it infinite, or (b) `k` is algebraically closed or finite (any `Δ`).

*Proof.* (a) The criterion of the transfer package (Theorem 3.2) shows, in ZFC, that
realisability over infinite fields is field-independent, so `Real_k(G^ℕ) ⟺ Real_ℂ(G^ℕ)`; reduce
to (b). (b) By `Ψ`, `Real_k(G^ℕ) ⟺ Ψ(G)` solvable in `k^ℕ`. For algebraically closed `k`, the
Ovchinnikov–Pogudin–Scanlon theorem (arXiv:1712.01412, Thms 3.1, 7.1) reduces this, provably in
ZFC, to the consistency of an explicit finite polynomial system, which the Nullstellensatz
decides by linear algebra over the prime field; the outcome is a computation that ZFC carries
out. For finite `k`, solvability in `F_q^ℕ` is the existence of a cycle in an explicit finite
graph (sequence-ring package `94e617f`, finite coefficient rings), again a finite verified
computation. ∎

## 2. Gödel configurations over function fields and over ℚ (finite, unconditional)

**Theorem 2.1.** Let `k = ℚ(t)` or `k = ℚ`; both cases are unconditional, the case `k = ℚ`
using the theorem of Bhargava–Burungale that `ℤ` is Diophantine in `ℚ` (arXiv:2611.16130,
"BB" below). There is a finite incidence system `C_T`, computable
from an index of `T`, with `Δ(C_T) ≥ 3`, such that, provably in ZFC,

```
C_T is not realisable over k  ⟺  Con(T).
```

Consequently `C_T` is not realisable over `k`, and `T ⊬ ¬Real_k(C_T)`. On the other side,
every realisable finite system is `T`-provably realisable.

*Proof.* By the DPRM theorem there is `P_T ∈ ℤ[x_1, …, x_r]` with `P_T = 0` solvable in `ℕ` iff
`¬Con(T)` (provably in ZFC). Denef (Trans. AMS 1978) gives a uniform Diophantine model of
`(ℤ, +, ·)` in `K(t)` for formally real `K`, hence a computable `P ↦ P^♯` with
`P solvable in ℤ ⟺ P^♯ solvable in ℚ(t)`; by BB the same holds for `ℚ` with the Diophantine
definition of `ℤ`. Compile `P_T^♯` (with `ℕ` via four squares) by the von Staudt gadgets of the
transfer package (Lemmas 1.1–1.2, total over every field) into a finite system `C_T`;
realisations of `C_T` over `k` correspond to solutions. `Δ(C_T) ≥ 3`: the auxiliary point `P`
of each gadget lies on three required lines (`n1, n3, n4` in the addition gadget, `n1, n2, n4`
in the multiplication gadget); and necessarily so, since ZFC decides every finite `Δ ≤ 2`
system (Theorem 1.2(a) argument, finite case). If
`T ⊢ ¬Real_k(C_T)`, then `T ⊢ Con(T)`, contradicting Gödel's second theorem. If `S` is
realisable over `ℚ(t)` or `ℚ`, a realisation is a finite object and `T` verifies it. ∎

**Remark 2.2.** Over `F_p(t)` the same conclusion holds non-explicitly: `H10(F_p(t))` is
undecidable (Pheidas, `p` odd; Videla, `p = 2`), so the `Π⁰₁` set of non-realisable finite
systems is not c.e.; the `T`-provably non-realisable ones form a c.e. subset (contained in it,
because a realisable system is `T`-provably realisable and `T` is consistent), hence a proper
one. Explicit `Con(T)`-instances need a many-one reduction from `H10(ℤ)` to `H10(F_p(t))`, which
we do not re-derive here.

**Remark 2.3 (what BB gives).** For finite configurations over `ℚ` the existence of
`T`-independent non-realisable instances for every `T` is equivalent to the undecidability of
`H10(ℚ)` relative to provable correctness: if `H10(ℚ)` were decided by an algorithm, then
`ZFC + "the algorithm is correct"` would decide every instance (if it is consistent). Since
`H10(ℚ)` is undecidable (`Σ⁰₁`-complete) by BB, the Gödel phenomenon for finite configurations
over `ℚ` holds unconditionally, as stated in Theorem 2.1.

## 3. Gödel configurations over ℝ: periodic, unconditional, both polarities

**Theorem 3.1.** There are gadgets `G_T^+` and `G_T^-`, computable from an index of `T`, with
`Δ ≥ 3`, such that, provably in ZFC,

```
G_T^+  realisable over ℝ  ⟺  Con(T),          G_T^-  realisable over ℝ  ⟺  ¬Con(T).
```

Hence `G_T^+` is realisable but `T ⊬ Real_ℝ(G_T^+)`, and `G_T^-` is not realisable but
`T ⊬ ¬Real_ℝ(G_T^-)`. The same holds over `ℚ` and `ℝ_alg` with the same gadgets.

*Proof.* Let `τ^+` be the computable tree of finite sequences `0^n` such that no number `< n`
codes a `T`-proof of `⊥`; it has an infinite path iff `Con(T)`. Let `τ^-` be the computable
tree of sequences `(c, c, …, c)` with `c` a code of a `T`-proof of `⊥`; it has an infinite path
iff `¬Con(T)`. Let `e^±` be indices. The countdown lemma of the sequence-ring package `94e617f`
gives difference systems `S_e` with `S_e` solvable in `A^ℕ` iff `τ_e` has an infinite path, for
every subring `A ⊆ ℝ`. Put `G_T^± = Φ(S_{e^±})`. ZFC proves all these equivalences. If
`T ⊢ Real_ℝ(G_T^+)` then `T ⊢ Con(T)`; if `T ⊢ ¬Real_ℝ(G_T^-)` then `T ⊢ Con(T)`; both contradict
Gödel's second theorem. `Δ ≥ 3` because by Theorem 1.2(a) ZFC decides every periodic chain
with `Δ ≤ 2`. ∎

**Corollary 3.2 (the concurrence wall is a provability wall over ℝ).** Over `ℝ`, ZFC decides
the realisability of every finite configuration (Theorem 1.1) and of every periodic chain with
`Δ ≤ 2` (Theorem 1.2); for periodic chains with `Δ ≥ 3` and every consistent computable
`T ⊇ ZFC` there are instances of both polarities that `T` does not decide. The same dividing
line over `ℂ` and `F_q` does not exist: ZFC decides all periodic chains there (Theorem 1.2(b)).

**Theorem 3.3 (no independence by forcing).** For every computable system and every gadget,
`Real_ℝ`, `Real_ℚ` and realisability over any computable field are `Σ¹₁` sentences. By
Mostowski absoluteness they have the same truth value in `V`, in `L` and in every
forcing extension; in particular a configuration realisable over `ℝ` is realisable over the
reals of `L`. Every instance of Theorem 3.1 is therefore independent for consistency-strength
reasons (Gödel), never for set-theoretic reasons such as those that make CH independent.

*Proof.* A realisation over `ℝ` is coded by a point of Baire space (Cauchy names of the
coordinates). Required incidences are closed conditions on reals and separations open ones,
so the set of codes of realisations is arithmetical (`Π⁰₂` in the code), and `Real_ℝ` is `∃`
of an arithmetical predicate. Mostowski: `Σ¹₁` sentences are absolute between transitive models
of ZF containing the same natural numbers. ∎

## 4. Witness complexity

**Theorem 4.1.** (a) There is a gadget `G` with `Δ ≥ 3` that is realisable over `ℚ` (and over
`ℝ`) but has no hyperarithmetical realisation. (b) Every realisable periodic chain over `ℝ`
or `ℚ` has a realisation computable from Kleene's `O`, and one `x` with `ω₁^x = ω₁^CK`. (c) For
the gadgets `Φ(S_e)`, the Turing degrees of realisations over `ℚ` are exactly the degrees that
compute an infinite path of `τ_e`. (d) A periodic chain with `Δ ≤ 2` and no double pair has a
computable realisation over `ℚ`.

*Proof.* (c) Given a realisation over `ℚ` (or names of a realisation over `ℝ`), the coordinates
of the points `A_{a,n}` are computable from it (cross-ratios with the frame), giving a solution
of `S_e` in `ℚ^ℕ`. In the soundness half of the countdown lemma the phase values are `0` or `1`
and the values at boundary indices are non-negative integers; both are read off computably
(rounding a real known to be an integer is computable from a name), and they form a sequence
satisfying `Succ_{τ_e}` at consecutive boundaries, from which a path is computed (path lemma of
the paper draft, Lemma `l:path`). Conversely, from a path `π` the completeness half produces an
integer solution computably in `π` (DPRM witnesses found by search), and the layer-by-layer
construction of the transfer theorem chooses rational frames and auxiliary points computably;
any `x ≥_T π` can be coded into the free choice of the auxiliary points `P` (e.g. their
`x`-coordinates in `{0, 1} + 2n`), so every degree above a path degree is a realisation degree.
(a) Take a computable tree `τ` with infinite paths but no hyperarithmetical path (Kleene) and
`G = Φ(S_e)` for its index; by (c) a realisation computes a path, so no realisation is
hyperarithmetical. (b) The set of codes of realisations is a non-empty `Σ¹₁` set (§3); Kleene's
basis theorem and the Gandy basis theorem. (d) Greedy choice (transfer package, Theorem 3.2)
with rational coordinates; with no double pair the merge relation is trivial, and for a periodic
chain the lines of each point lie in a bounded window, so the greedy construction is
computable. ∎

**Corollary 4.2.** Below the wall realisable periodic chains (without double pairs) have
computable rational realisations; at the wall realisations may be forced to be
non-hyperarithmetical. The witness complexity jumps at `Δ = 3` from computable to beyond `HYP`.

## 5. Summary table (`T ⊇ ZFC` consistent, computably axiomatised)

| field | finite, `Δ ≤ 2` | finite, `Δ ≥ 3` | periodic, `Δ ≤ 2` | periodic, `Δ ≥ 3` |
|---|---|---|---|---|
| `ℝ`, `ℂ`, `ℚ_p`, `F_q` | ZFC decides | ZFC decides | ZFC decides | `ℂ`, `F_q`: ZFC decides; `ℝ`: independent instances of both polarities; `ℚ_p`: open |
| `ℚ(t)` | ZFC decides | independent non-realisable instances (`Con(T)`) | ZFC decides | independent, both polarities? (open; `Σ¹₁`-hardness over `ℚ(t)` not known) |
| `ℚ` | ZFC decides | independent non-realisable instances, unconditionally (BB) | ZFC decides | independent instances of both polarities, unconditionally |

("ZFC decides" for `Δ ≤ 2` over arbitrary infinite fields uses field independence.)

## 6. Open questions

- Is there a periodic real configuration whose realisability is independent of ZFC plus large
  cardinals of every consistent strength used in practice, in a natural (non-Gödel) form, e.g.
  from a natural well-ordering statement via the `Π¹₁` side?
- Ordinal analysis: assign to each non-realisable periodic chain over `ℝ` the rank of its
  associated well-founded tree; is the supremum of ranks provably non-realisable in `T` equal to
  the proof-theoretic ordinal of `T` (as for well-founded computable trees)?
- Explicit `Con(T)`-configurations over `F_p(t)`.

## 7. Inputs

InfiniteConcurrenceAnalyticalHierarchy `fd386c0` (transfer theorem, `Δ ≤ 2` criterion);
ShiftCoupledSequenceRingsExactLevels `94e617f` (countdown lemma); ConcurrenceDegreeMasterTheorem
`aa09927`; RealisabilityRecognitionDichotomy `f85aaa9`; InstanceProfilesOfUndecidableProblems
`c925d8f` and LogicalFormOfDecidabilityQuestions `22a2e12` (instance-level unprovability and
absoluteness for function-ring decidability, which this package specialises to configurations).
Classical: Gödel; DPRM; Denef (1978); Pheidas (1991), Videla (1994); Tarski; Ax–Kochen, Ershov;
Ovchinnikov–Pogudin–Scanlon (arXiv:1712.01412); Mostowski absoluteness; Kleene basis theorem;
Gandy basis theorem; Kleene's computable tree without hyperarithmetical paths;
Bhargava–Burungale, `ℤ` is Diophantine in `ℚ` (arXiv:2611.16130).
