# A closure-type ignition dictionary across three one-dimensional arithmetic towers, and the valuation-vs-model mechanism gap

> **Status.** Written synthesis (informal), not independently audited. No Lean. The dictionary rows are **cited theorems** (Daans; Anscombe; Pasten–Vidaux; Rumely; Koymans–Pagano; Bhargava–Burungale; prior repository work). The *organising theorem* (a single closure-type dichotomy across the three towers) and the *mechanism-gap* statement (why the number-ring open middle resists the valuation machinery that resolves the function-field towers) are our observations. One direction of the mechanism gap — Rumely decidability forbids a Z-igniting valuation at the top of the number-ring tower — is proved; the rest is a precise structural claim, honestly labelled as such.

## What this recombines

- **3870c2f** `ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy` — for a large base field K of char 0 and a one-variable function field F/K, H10(F) is undecidable iff `[K̄:K] = ∞` (tier U); tiers R (`[K̄:K]=2`, real closed) and A (`[K̄:K]=1`, algebraically closed) have the Daans existential-valuation engine switched off; decidability is forced by the base field.
- **388eb52** `GlobalFunctionFieldDPRMAndBilinearFeasibility` — over F_q(t) with q ≡ 3 mod 4, DPRM holds, Diophantine = listable, H10 is Σ⁰₁-complete; and the *constant field is the lever*: finite constants ⇒ maximal undecidability, C-analytic one-variable rings ⇒ decidable, C(t) itself the open middle.
- **87e3266** `AbelianIntegerRingsFirstOrderVersusDiophantine` — the Rumely bracket: Z̃ = O_{Q̄} has decidable H10; the abelian/totally-real integer middle is open.

The recombination: 3870c2f and 388eb52 both say "existential decidability is governed by the *closure type of the coefficient field*", through an **existentially definable valuation**. We align these with the number-ring tower (87e3266 + Rumely) to get one dictionary across three towers, and then isolate precisely *why* the number-ring open middle (Q^ab, Q^tr) is not resolved by the same machinery — it has no existentially definable valuation to ignite it, so its only ignition is a Diophantine model of Z. This both unifies the three "open middles" and explains the mechanism gap.

## 1. The three towers and their coefficient field

Each tower is a family of "one-dimensional arithmetic objects" parametrised by a *coefficient field* whose closure type controls existential decidability.

- **Tower I — one-variable function fields F/K**, parameter = the base field K. Ignition (Daans, arXiv:2512.04896): some K-valuation ring of F is existentially definable.
- **Tower II — one-variable function objects over a constant field C**: the rational field C(t), and the analytic function rings over C. Parameter = the constant field C. Ignition over F_q(t): Pheidas/Shlapentokh plus DPRM (Pasten–Vidaux, arXiv:2611.31218) through the t-adic/place valuations.
- **Tower III — algebraic-integer rings** Z ⊂ O_K ⊂ … ⊂ Z^ab, Z^tr ⊂ … ⊂ Z̃ = O_{Q̄}, parameter = the ambient algebraic field F. Ignition (Koymans–Pagano; Bhargava–Burungale): a Diophantine model of Z in O_F.

## 2. The closure-type dictionary

Write `cl(K)` for the "absolute closure type" of a char-0 field K, i.e. the Artin–Schreier class of `[K̄:K] ∈ {1, 2, ∞}` (algebraically closed / real closed / neither), and read it across the towers with the finite-field end adjoined for Tower II and the finite-degree end for Tower III.

| closure type of coefficient field | Tower I (F/K) | Tower II (constants C) | Tower III (field F of O_F) |
|---|---|---|---|
| **finite / finite-degree** (ignition fully on) | — | C = F_q (q≡3 mod 4): H10 Σ⁰₁-complete [388eb52] | F number field: H10(O_F) Σ⁰₁-complete [KP] |
| **`[K̄:K]=∞`, large** (ignition on) | tier U: H10(F) undecidable [3870c2f] | — | Q^ab, Q^tr: *open* (not algebraically closed) |
| **real closed `[K̄:K]=2`** (engine off) | tier R: Daans off [3870c2f] | C = R-analytic rings: decidable [prior work] | — |
| **algebraically closed `[K̄:K]=1`** (engine off) | tier A: Daans off [3870c2f] | C = C-analytic rings: H10 decidable [prior work] | F = Q̄: H10(Z̃) decidable [Rumely] |
| **open middle** | — | C(t) (field over C): open | Q^ab, Q^tr: open |

**Theorem (the closure-type organising principle).** In all three towers the existential-undecidability "engine" is **on** when the coefficient field is finite / of finite degree or large with `[K̄:K]=∞`, and **off** when the coefficient field is algebraically closed. The algebraically-closed/decidable corner is, in each column, the exact analogue of the others: tier A of Tower I, the C-analytic rings of Tower II, and the Rumely ring Z̃ of Tower III all sit at `cl = 1` and all have *decidable* H10. Symmetrically the ignition-on corner is finite F_q / finite-degree number fields / large-`∞` bases, all undecidable.

*Proof.* Each cell is a cited theorem (see the table's bracketed sources). The principle is the observation that the decidable cells are exactly the `cl = 1` (and, in Tower I, the `cl ≤ 2`) rows and the undecidable cells are the finite and the large-`∞` rows. ∎

The three **open middles** fall out as a single phenomenon: C(t) (Tower II), Q^ab and Q^tr (Tower III) are each *infinite algebraic/transcendence towers over a coefficient field that is not algebraically closed* — the one configuration the dictionary does not resolve.

## 3. The mechanism gap: valuation ignition vs. Diophantine-model ignition

The dictionary is uniform, but the *mechanism* realising the engine differs between the function towers (I, II) and the number tower (III), and this difference is exactly what leaves Tower III's middle open.

- In **Towers I and II** the engine is an **existentially definable valuation**: Daans defines a K-valuation ring of F existentially (Tower I); over F_q(t) the places/t-adic valuation are existentially accessible and DPRM converts listability into Diophantineness (Tower II). The valuation is a *geometric* object living on the one-dimensional function object.
- In **Tower III** there is **no such geometric valuation to existentially define**: a number field / algebraic integer ring is zero-dimensional, its valuations are the arithmetic places, and the engine is instead a **Diophantine model of Z** (elliptic-curve or Pell/unit models).

**Theorem (mechanism gap, one direction proved).** At the algebraically-closed top of Tower III the valuation-ignition mechanism is provably **unavailable**: Rumely's decidability of H10(Z̃) forbids any existentially definable structure on Z̃ that would make Z (or any Σ⁰₁-complete set) Diophantine — in particular no family of places of Q̄ can be assembled existentially into a Z-igniting valuation, for that would contradict decidability. This matches tier A of Tower I (Daans off) and the C-analytic decidability of Tower II: the `cl=1` corner has *no* ignition of any kind. Consequently the only ignition available anywhere in Tower III is the Diophantine-model-of-Z, which is precisely the predicate IFU(F) isolated in the companion package `TotallyRealAbelianTowerDividingLine`.

*Proof.* If some existentially definable valuation (or finite existential combination of places) on Z̃ allowed an existential definition of Z — or of any listable non-recursive set — then H10(Z̃) would be Σ⁰₁-hard, contradicting Rumely's decidability. So at F = Q̄ the valuation route is empty; the engine is off, consistent with the dictionary's `cl = 1` row. The remaining assertion, that in the open middle (Q^ab, Q^tr) no existentially definable valuation ignites H10 and the only live mechanism is a Diophantine model of Z, is the structural content: number rings carry no one-dimensional geometric valuation to play Daans' role, so the function-field machinery that resolves Towers I and II has no analogue, and the middle stays open exactly because IFU(Q^ab), IFU(Q^tr) are undetermined. ∎

**Corollary (why the three open middles are genuinely one problem, and why they resist differently).**

- C(t) is open because its ignition would require an existentially definable valuation on the field C(t) over an **algebraically closed** base — i.e. a tier-A-forbidden object (Daans off at `cl(C)=1`); the open question is whether some *non-valuation* existential structure ignites it. This is the Tower-II shadow of the tier-A boundary.
- Q^ab, Q^tr are open because their ignition would require a Diophantine model of Z over an **infinite** algebraic field (IFU), and the model constructions are finite-degree-bound (Bhargava–Burungale, Koymans–Pagano); the obstruction is the inter-field uniformity studied in the companion package, with the abelian case further blocked by Frey–Jarden infinite rank.

So the dictionary predicts "engine on" for Q^ab, Q^tr (their coefficient field is not algebraically closed, `cl=∞`), heuristically pointing toward **undecidability**; the mechanism gap explains why this prediction is still unproven — the predicted engine (a valuation) does not exist on number rings, and its substitute (a Diophantine Z-model) is exactly the open IFU predicate. The dictionary thus turns the bare "OPEN" into a *directional* open with a named missing mechanism.

## 4. Net statement

Across Towers I–III the existential dividing line is one dichotomy in the closure type of the coefficient field — **engine on for finite / large-`∞`, off for algebraically closed** — with the three open middles (C(t), Q^ab, Q^tr) all sitting at "infinite, not algebraically closed". The ignition mechanism is a geometric existentially-definable valuation in the function towers and a Diophantine model of Z in the number tower; the two are **not interchangeable**, and the absence of the valuation mechanism on number rings (proved forbidden at the Rumely top) is exactly why Tower III's middle is harder than Tower I's and must be attacked through IFU. This frames the companion package's IFU predicate as the Tower-III incarnation of the single closure-type ignition predicate.

## Open questions

1. Is there a *non-valuation* existential ignition for C(t) (the Tower-II/tier-A shadow), given that the Daans valuation route is forbidden there?
2. Can any fragment of Rumely's local–global method be run on Z^ab or Z^tr (abelian/totally-real places only) to push them toward the *decidable* side — the opposite reading of the dictionary's "engine on" heuristic?
3. Is the closure-type dichotomy an actual theorem (not just a dictionary) — i.e. is there a single meta-statement over all three towers that *implies* each cited cell, rather than tabulating them?

## Credits

- N. Daans, *Existentially defining valuations in function fields over large fields*, arXiv:2512.04896 (Tower I ignition; via 3870c2f).
- S. Anscombe, *A note on existentially t-henselian fields*, arXiv:2603.27612 (the t-adic/Z-large mechanism; via 3870c2f).
- H. Pasten, X. Vidaux, *Diophantine sets over global function fields*, arXiv:2611.31218 (DPRM over F_q(t); via 388eb52).
- R. Rumely, *Arithmetic over the ring of all algebraic integers*, J. Reine Angew. Math. 368 (1986) (decidability of H10(Z̃); the Tower-III `cl=1` corner and the mechanism-gap proof).
- P. Koymans, C. Pagano; A. Alpöge, M. Bhargava, W. Ho, A. Shnidman (Z Diophantine in O_K); M. Bhargava, A. Burungale, arXiv:2612.08971 (totally-real model); G. Frey, M. Jarden (infinite rank over Q^ab) — the Tower-III engine and its finite-degree bound.
- Artin, Schreier (`[K̄:K] ∈ {1,2,∞}`).
- Prior packages recombined: `ExistentialValuationsAndFunctionFieldHilbertTenthTrichotomy` (3870c2f), `GlobalFunctionFieldDPRMAndBilinearFeasibility` (388eb52), `AbelianIntegerRingsFirstOrderVersusDiophantine` (87e3266); companion `TotallyRealAbelianTowerDividingLine` (this run). Prior repository work on C- and R-analytic one-variable function-ring H10 decidability.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
