# Below the concurrence wall: a census of mechanisms that do NOT create undecidability

**Status: written synthesis proof, not independently audited.** Honest negative/structural
companion to the Realisability Recognition Dichotomy and the Concurrence-Degree Master
Theorem. Recombination of three 2026-12-07 crossover packages.

The dichotomy (companion `RealisabilityRecognitionDichotomy`) locates all undecidability of
the Manin-type realisability/solvability predicate at **concurrence degree 3** (the first
concurrence / von Staudt threshold). This note is the negative half: it collects three
mechanisms that *might* be expected to manufacture undecidability or hidden collapse and
shows each is strictly **below the wall** — either a finite/linear-invariant genericity
fact (concurrence degree `≤ 1`), or living on a logically orthogonal axis (counting, not
solvability). Nothing on offer reaches degree 3 except degree 3 itself.

## Inputs combined

| id | package | mechanism tested |
|---|---|---|
| `e132ca3` | K3MonodromyGenericityCertificate | large (`S_N`) geometric monodromy |
| `7b509dc` | ProductAutomorphismRigidityEncodings | high product multiplicity |
| `a3b5d42` | TwoManinsScopeSeparation | counting-side Manin counterexamples |

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Monodromy is below the wall.** Full `S_N` geometric monodromy (`N = 176256, 1073720`) ⇒ arithmetic monodromy `= S_N` over a number-field model ⇒ Hilbert-irreducible `S_N`-specialisations + primitivity (no definable block system). This is a *finite Galois* genericity certificate: no unbounded recursion parameter, so NOT a `Σ¹₁` reduction. Concurrence degree `≤ 1`. | proved; monodromy input `e132ca3` cited |
| 2 | **Product multiplicity is below the wall.** Krull–Schmidt + `Aut(∏ X_i^{m_i}) = ∏_i(Aut(X_i) ≀ S_{m_i})` ⇒ the factor multiset is a permutation invariant; "collapse" is a decidable class-equality check answering *no*. Concurrence degree `≤ 1`; growing `n` or `m_i` never crosses the wall. | proved (algebraic `K_0(Var)`/Manin-box scope) |
| 3 | **Counting pathology is on an orthogonal axis.** The three Manin counterexamples (Batyrev–Tschinkel leading constant; thin-set/almost-Fano; geometric exceptional set) modify only the height-*counting* asymptotic, which sits *above* the coarsening `N→∞ ⟹ X(k)≠∅`. They are logically independent of the solvability master theorem; the counting axis is not a realisability predicate and carries no concurrence degree, so no counting counterexample can migrate hardness onto the solvability side. | proved; inputs `a3b5d42` |
| 4 | **Census.** The undecidability of the master-theorem solvability predicate is created by concurrence degree `≥ 3` and by nothing else among (1)–(3). The two geometric near-misses are `d ≤ 1` genericity facts; the counting near-miss is orthogonal. | proved (assembly) |

**Upshot.** Combined with the companion packages, this closes the picture: *the only road to
undecidability is the concurrence/von Staudt road.* Large monodromy gives irreducibility,
not recursion; high product multiplicity gives rigidity, not collapse; counting
counterexamples give wrong constants, not undecidable existence. Each is explained by the
same invariant that governs the positive dichotomy.

## Open questions

1. Is there *any* finite-Galois construction (arbitrarily large `N`) that encodes an
   unbounded recursion parameter, or is the `Σ¹₁` barrier for monodromy families absolute?
2. Does product rigidity survive into the *topological* (aspherical) product targets, or is
   the `d ≤ 1` certificate genuinely algebraic-only (the honest scope flag of `7b509dc`)?
3. Is there a precise "orthogonality theorem" making the counting axis and the
   concurrence-degree filtration independent coordinates of a single two-axis map of
   Manin-type problems?

See `Proof.md` for the three below-wall proofs and the census assembly.

## Credits

Combines: K3MonodromyGenericityCertificate `e132ca3`; ProductAutomorphismRigidityEncodings
`7b509dc`; TwoManinsScopeSeparation `a3b5d42`. Cited: the K3 monodromy computation
(arXiv:2612.00698, via `e132ca3`); Hilbert irreducibility; Krull–Schmidt; the Manin
counterexamples (arXiv:2611.31562, 2611.08890, 2610.23024, via `a3b5d42`); the master
theorem (arXiv:2612.00484) and Manin 7.2 (`ManinKP.Manin72Unconditional`). Depends on the
companion `RealisabilityRecognitionDichotomy` for the location of the wall.

Co-Authored-By: Claude Opus 4.8 &lt;noreply@anthropic.com&gt;
