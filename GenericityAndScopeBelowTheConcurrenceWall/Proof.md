# Below the concurrence wall — proofs

Informal synthesis, self-checked once, not independently audited. The K3 monodromy
computation (arXiv:2612.00698) and the Manin counterexamples (arXiv:2611.31562,
2611.08890, 2610.23024) are used as cited black boxes through their source packages
`e132ca3`, `a3b5d42`. "The wall" = concurrence degree 3, located in the companion package
`RealisabilityRecognitionDichotomy`.

## 0. Frame

The companion dichotomy shows: the Manin-type realisability/solvability predicate is
decidable at concurrence degree `≤ 2` and HTP-hard at degree 3, with the jump at the first
concurrence (von Staudt threshold). "Below the wall" means concurrence degree `≤ 2` (and in
all cases here, `≤ 1`): a predicate whose presentation never leaves the linear floor, hence
decidable, hence incapable of encoding HTP. We test the three strongest candidate
mechanisms for manufacturing hardness/collapse.

## 1. Monodromy (e132ca3) is a `d ≤ 1` genericity certificate

From `e132ca3`: the enumerative covers attached to the Heavy-Sack K3/Fermat families have
full geometric monodromy `S_N` (`N = 176256`, `1073720`). Over a number-field model, the
arithmetic monodromy therefore equals `S_N` (it contains the geometric one and is contained
in `S_N`). Hilbert irreducibility then yields a thin-complement set of specialisations with
Galois group `S_N`, and `S_N`-primitivity certifies no definable block system / proper
invariant of the cover (genericity, no cheap rational section).

**Why this is below the wall.** The certificate is a statement about a *single finite*
group `S_N`: `N` is a fixed integer (the degree of one enumerative problem), not a free
recursion parameter. A `Σ¹₁`/undecidability reduction requires an *unbounded* family with a
recursion variable the adversary controls; here there is none — each family yields one
maximal but finite Galois group. Concretely, the predicate "this specialisation has Galois
group `S_N`" is, after fixing the cover, a *finite* condition (checkable on a computable
thin complement), i.e. concurrence degree `≤ 1`: no concurrence, no von Staudt chain, no
embedded Diophantine system. So large monodromy produces **irreducibility/genericity, not
recursion** — the precise negative already flagged in `e132ca3`, here placed on the degree
filtration. ∎(1)

## 2. Product multiplicity (7b509dc) is a `d ≤ 1` rigidity fact

From `7b509dc` under its criterion (C): for `Y = ∏_i X_i^{m_i}` in algebraic `K_0(Var)` /
a Manin-box product, Krull–Schmidt gives a unique factor multiset and
`Aut(Y) = ∏_i(Aut(X_i) ≀ S_{m_i})`. The candidate hardness mechanism is "hidden
factor-mixing collapse" — an isomorphism identifying two of the `n` coordinate slots,
which would let `n` independent coordinates degenerate to fewer and perhaps hide an
encoding.

**Why this is below the wall.** A factor-mixing automorphism must either permute *distinct*
isomorphism classes (impossible: `Aut(Y)` only permutes *equal* classes, within each
`S_{m_i}`) or witness a genuine isomorphism `X_i ≅ X_j`, `i ≠ j` — a single decidable
class-equality check. So the collapse predicate is a permutation-matching condition on a
finite labelled multiset: concurrence degree `≤ 1`, decidable, and the answer is uniformly
**no collapse**. Increasing `n` (number of factors) or the multiplicities `m_i` only
enlarges a *finite combinatorial* object — it never introduces a forced cubic incidence, so
it never approaches degree 3. The `n` coordinates stay genuinely independent. (Honest
scope, inherited from `7b509dc`: algebraic products only; the topological aspherical
three-product targets are out of scope.) ∎(2)

## 3. Counting pathology (a3b5d42) is on an orthogonal axis

From `a3b5d42`: the three recent "Manin counterexamples" — Batyrev–Tschinkel leading
constant (transcendental Brauer), thin-set/almost-Fano failure, geometric exceptional set —
all modify objects on the *height-counting* side of Manin's circle of conjectures: the
leading constant `c` and the power of `log`, the thin set removed before counting, the
exceptional locus. These live *above* the coarsening

```
(asymptotic point count as N→∞)  ⟹  X(k) ≠ ∅     (mere existence/solvability).
```

The master theorem (arXiv:2612.00484) and the formalized Manin 7.2
(`ManinKP.Manin72Unconditional`) are statements about the **solvability/existence** side.

**Why this is orthogonal (not merely below) the wall.** A counting counterexample changes
the *value of an asymptotic*; it does not change *whether* `X(k) ≠ ∅`. The solvability
predicate forgets the constant, the `log`-power, the thin set and the exceptional locus —
it only asks existence. Hence the counting counterexamples are logically independent of the
master theorem (disjoint vocabularies, as proved in `a3b5d42`), and no counting pathology
can be converted into a solvability-side undecidability: there is no reduction from "wrong
leading constant" to "existence undecidable". The counting axis carries no concurrence
degree at all (it is not a realisability predicate), so it is not merely below the
degree-3 wall — it is on a different coordinate axis entirely. The one almost-Fano example
that *is* a variety is rationally connected, so its solvability is decidably *true*
(`a3b5d42` Thm 2): no encoding, confirming the orthogonality in the one case where the two
axes touch a common object. ∎(3)

## 4. Census

> **Theorem (Below-the-wall census).** Among the standard mechanisms for manufacturing
> hardness in Manin-type problems:
> (1) large (`S_N`) monodromy is a finite-Galois genericity certificate, concurrence
>     degree `≤ 1`;
> (2) high product multiplicity is a Krull–Schmidt rigidity fact, concurrence degree
>     `≤ 1`, always "no collapse";
> (3) counting-side counterexamples are logically orthogonal to the solvability predicate
>     and carry no concurrence degree.
> Consequently the undecidability of the master-theorem solvability predicate is produced
> by concurrence degree `≥ 3` and by none of (1)–(3). The only road to undecidability is
> the von Staudt / concurrence road.

Proof: assemble §§1–3. Each mechanism is shown to sit at concurrence degree `≤ 1` (§§1,2)
or off the filtration (§3); the companion `RealisabilityRecognitionDichotomy` shows degree
`≤ 2` is decidable; so none of (1)–(3) can reach the degree-3 undecidability, while degree
3 does. ∎

## Conditional-dependency map

- **Unconditional (given cited inputs):** §1 (the finite-Galois obstruction), §2
  (rigidity), §3 (orthogonality), §4 (assembly).
- **Cited black boxes:** K3 monodromy `= S_N` (arXiv:2612.00698 via `e132ca3`); the three
  Manin counterexamples (via `a3b5d42`); Hilbert irreducibility; Krull–Schmidt; the master
  theorem (2612.00484) / Manin 7.2 (`ManinKP.Manin72Unconditional`).
- **Dependency:** the *location* of the wall is imported from the companion package
  `RealisabilityRecognitionDichotomy`; this package supplies only the placement of the
  three mechanisms relative to it.
- No AI-produced hexagon result is relied on in this package.
