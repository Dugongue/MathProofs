# Realization rank of polynomial frames

Status: informal, not independently audited.

The ghost hierarchy ranks problems by *ghosts*: unital functionals on a filtered space of observables that are non-negative on a sound cone. For existence problems it proposes a **realization rank** r: the least level at which every ghost, restricted to a base space of observables, is a limit of mixtures of true witnesses. It claims r is the half of the theory without a proof-complexity counterpart. This package computes r in the polynomial (Lasserre) frames and tests both claims.

## Conventions fixed here

- Levels are finite-dimensional; the base B may sit inside a level (needed for convex-hull problems).
- Two hulls: r^conv (ghost shadows are finite mixtures of witnesses) and r^cl (they lie in the closed convex hull). **Lemma 1** (Richter–Tchakaloff): realization by probability measures equals realization by finite mixtures whenever the base observables are integrable, so the measure-theoretic definition is r^conv; the only genuine choice is conv vs closed conv. Every result below says which hull it uses; on compact witness sets they coincide.

## Theorems

**Lemma 2 (duality).** r^cl ≤ α iff every base observable that is non-negative on the witnesses lies in the closure of the level-α cone. So r^cl is the derivational-completeness rank of the dual calculus on the base, and r^cl = ρ when there are no witnesses. (General form: the companion foundational package; cutting-plane form: Chvátal–Cook–Hartmann.)

**Theorem A (global frame, R^n, base = degree ≤ 2d, cone = SOS of degree 2(d+α)).** r^cl ∈ {0, ∞}. r^cl = ∞ for n = 2, 2d ≥ 6 and for n ≥ 3, 2d ≥ 4; r^cl = 0 for n = 1 or 2d = 2, and for (n,2d) = (2,4) modulo Hilbert's 1888 theorem on ternary quartics.

**Theorem B (measure hull in the global frame).** For n = 1, d ≥ 2: r^conv = 1 but r^cl = 0. For 2d = 2: r^conv = 0. For all n and d ≥ 2: r^conv ≥ 1. In general r^conv(base 2d) ≤ 1 + r^cl(base 2d+2) (tightness lifting, Lemma 8).

**Theorem C (compact sets with interior).** If S = {g_j ≥ 0} ⊂ R^n is compact with non-empty interior and n ≥ 3, 2d ≥ 6 (or n ≥ 4, 2d ≥ 4), then r = ∞ in the Putinar and in the Schmüdgen frame, **for every choice of generators g**. (Local obstruction: an interior zero whose lowest form is the Motzkin or Choi–Lam form.)

**Theorem D (linear base = convex hull).** For the unit ball, r = 0. For a finite set V, r ≤ max over facets of (number of values of the facet functional on V) − 1 ≤ |V| − 1; r is minimal for 2-level polytopes (e.g. the cube).

**Theorem E (presentation dependence).** S = [−1,1], base degree 2: r = 0 with the generator 1 − x², r = 1 with the generators 1 + x, 1 − x.

## Results table

| Statement | Status |
|---|---|
| Lemma 1, measures = finite mixtures | proved (classical, Richter–Tchakaloff; self-contained proof) |
| Lemma 2, duality r^cl = derivation rank | proved |
| Lemma 3, closedness of SOS / truncated modules with interior | proved |
| Lemmas 4–8 (no top cancellation, Newton polytope, four non-SOS polynomials, interior lowest form, tightness lifting) | proved |
| Theorem A, 0/∞ dichotomy; ∞ cells; n = 1 and 2d = 2 cells | proved |
| Theorem A, (n,2d) = (2,4) cell | modulo Hilbert 1888 (classical, not opened) |
| Theorem B (i), (ii), (iii) lower bound, (iv) | proved |
| Theorem B, r^conv for (2,4) | open |
| Theorem C | proved |
| Theorem C, cells n = 2 and (3,4) | open (∞ expected from non-stability) |
| Theorem D | proved |
| Theorem E | proved |

## Relation to the ghost hierarchy

- **Repairs D4.** Fix the base explicitly; allow it inside a level; state the hull. With Radon measures (an outside suggestion) the rank is r^conv by Lemma 1; with weak-* closure it is r^cl; Theorem B shows they differ by one level already for univariate polynomials.
- **Refutes the "new half" claim.** By Lemma 2, r is a proof-complexity quantity: the least level at which the calculus derives every valid base inequality. In polynomial frames r^cl is the uniform-degree-bound (stability) question of real algebraic geometry; on a linear base it is the theta-body / Lasserre exactness rank of the convex hull; in cutting-plane frames it is the Chvátal rank; in 0/1 frames the Sherali–Adams / Lovász–Schrijver / Lasserre integer-hull rank. Within each frame r **is** an existing rank: renaming.
- **What computing it shows.** r is very coarse in natural frames: it takes only the values 0 and ∞ globally (A), is ∞ for every presentation of every full-dimensional compact set once the base has degree ≥ 6 (C), while being 0 on a linear base for the same sets (D). It is an invariant of the presented calculus, not of the problem (E). Per-objective exactness levels (Nie-type finite convergence) carry strictly more information than r.
- **Choquet comparison.** For a compact witness set and the full cone of functions non-negative on it, ghosts are probability measures (Riesz) and r = 0 trivially; Choquet theory then asks which boundary measures represent a state. r asks a different question — at which truncation the relaxed state space collapses onto the witness hull — and in polynomial frames that question has the 0/∞ answers above.

## Prior art and credits

Richter (1957), Tchakaloff (1957): finite-atomic representation. Hilbert (1888): P = Σ cases. Motzkin (1967), Choi–Lam (1977): explicit non-SOS forms. Reznick: Newton polytope lemma. Curto–Fialkow: truncated moment problems and flat extensions (Theorem B (i) is the realization form of their one-step extension principle). Lasserre, Parrilo: SOS / moment hierarchies. Putinar, Schmüdgen: Positivstellensätze. Powers–Scheiderer, Scheiderer: stability and non-existence of degree bounds (Theorem C is an elementary instance). Nie: finite convergence of Lasserre's hierarchy for single objectives. Gouveia–Parrilo–Thomas: theta bodies and k-level criteria (Theorem D (ii) is the sufficiency half). Chvátal, Cook–Hartmann: rank identities for cutting planes. Sherali–Adams, Lovász–Schrijver: lift-and-project ranks. None of these papers was opened in this run except where stated; all proofs here are self-contained apart from the (2,4) cell.

## Open questions

1. r^conv for (n,2d) = (2,4) in the global frame: is it 1?
2. Theorem C for n = 2 and for (n,2d) = (3,4): prove r = ∞ (non-stability).
3. Is there any natural polynomial frame on a full-dimensional set with a base of degree ≥ 4 and finite r ≥ 2?
