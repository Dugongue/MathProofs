# Formal framework and universal laws of complexity phase diagrams (2026-12-03)

Status tags: PROVED (proof here, informal), KNOWN (cite), PLAUSIBLE, KILLED, OPEN.
Citation note: arXiv API returned HTTP 429 (rate limit) during writing, so citations are from memory and marked [mem] where details (year/venue/exact statement) were not re-checked. Nothing below depends on an unverified citation for its proof; citations are credit/prior art.

---

## 0. Prior art on "phase transitions and complexity" (credit, do not rediscover)

- Typical-case / random-instance transitions: Cheeseman–Kanefsky–Taylor 1991 ("Where the really hard problems are"); Mitchell–Selman–Levesque 1992; Kirkpatrick–Selman 1994 (finite-size scaling of random k-SAT); Monasson–Zecchina–Kirkpatrick–Selman–Troyansky, Nature 1999: (2+p)-SAT, a genuine 2-parameter diagram (α, p) with a **tricritical point** near p ≈ 0.4 where the SAT/UNSAT transition changes from continuous to discontinuous. Achlioptas–Kirousis–Kranakis–Krizanc 2001 (rigorous for p ≤ 2/5). Achlioptas–Coja-Oghlan 2008 (shattering / algorithmic barrier). [mem]
- Worst-case approximate counting = statistical physics transitions: Weitz 2006 (FPTAS for hard-core below tree uniqueness λ_c(Δ)); Sly 2010, Sly–Sun 2012/2014, Galanis–Štefankovič–Vigoda (NP-hard above uniqueness). Here the complexity boundary **is** a physical phase boundary (Bethe lattice uniqueness). Goldberg–Jerrum: approximate Tutte polynomial plane (regions: FPRAS / #BIS-equivalent / #P-hard). [mem]
- Exact counting on algebraic dials: Jaeger–Vertigan–Welsh 1990, Tutte plane: #P-hard everywhere except the hyperbola (x−1)(y−1)=1 and eight special points. Cai et al. Holant / #CSP dichotomies over complex signatures. [KNOWN]
- Order-theoretic organisation of CSP complexity: Barto–Opršal–Pinsker 2018 (pp-constructibility / minion homomorphisms, "wonderland"); Bulatov 2017, Zhuk 2017/2020 (finite-template CSP dichotomy); Hell–Nešetřil 1990; Schaefer 1978; Feder–Vardi 1998; Bodirsky–Grohe 2008 (infinite-template CSPs realise every degree, so no dichotomy). [KNOWN]
- Structure of degrees: Ladner 1975 (density, NPI, splitting); Landweber–Lipton–Robertson 1981 and Ambos-Spies 1980s (embeddings of countable posets / distributive lattices into polynomial-time m-degrees of recursive sets). Landweber–Robertson 1972 (index sets of complexity classes; Σ⁰₃-completeness). Fellows–Langston 1988 (non-constructive decidability via WQO/Robertson–Seymour). Gaifman–Mairson–Sagiv–Vardi 1987/93 (Datalog boundedness undecidable). [mem for exact statements]

The framework below is not claimed new as mathematics (it is elementary order theory + standard degree theory); the contribution is the organisation into laws and the physics dictionary.

---

## 1. Definitions

**D1 (family).** A *complexity phase diagram* is a triple (Θ, Π, κ):
- Θ a set of parameter values with a partial order ≤ (θ ≤ θ' read "θ is a restriction of θ'"), possibly with a topology (when Θ ⊆ ℝⁿ, ℂⁿ) and a decomposition Θ = Θ_mono × Θ_dial into restriction coordinates and problem dials;
- Π: θ ↦ Π_θ, a decision (or counting/promise) problem;
- κ: Deg → Λ a *coarsening* of a degree structure Deg (poly-time m-degrees, Turing degrees, …) onto a set Λ of phase labels, such that each fibre κ⁻¹(λ) is order-convex in Deg (e.g. Λ = {P, NPI, NPC, above-NP}; or {decidable, intermediate c.e., c.e.-complete}).
The *phase map* is φ = κ ∘ deg ∘ Π : Θ → Λ. Λ inherits a partial order (λ ≤ λ' iff some/every degree of λ is below some degree of λ'; well-defined when the fibres are intervals — assume this).

**D2 (honest restriction).** θ ≤ θ' is *honest* if Π_θ is Π_θ' restricted to an instance class R_θ that is decidable within the bottom phase (e.g. R_θ ∈ P). Then Π_θ ≤ Π_θ' (map x∈R to x, x∉R to a fixed no-instance), so **φ is order-preserving on honest coordinates**.

**Warning W (monotonicity failure).** If R_θ is not efficiently recognisable, restriction can raise the language complexity: "accept all" restricted to an undecidable R is undecidable. It stays monotone only in promise semantics. *Our immersion example:* the coordinate "π₁ trivial" (or any π₁ condition) for m ≥ 4 is not recognisable (Markov/Adian–Rabin), so that axis is a **promise axis**; b₁ is honest (computable from a triangulation in poly time). Codimension parity is a **dial**, not a restriction: no monotonicity, and the diagram should be drawn as two sheets.

**D3 (phase, boundary).** Phase region Θ_λ = φ⁻¹(λ). For a cut, i.e. a down-set C ⊂ Λ, the *cut region* E_C = φ⁻¹(C) and its *cut boundary* ∂E_C (topological, when Θ ⊆ ℝⁿ; staircase of minimal/maximal elements when Θ discrete).

**D4 (flow).** A *phase-preserving flow* is F: Θ → Θ with Π_{F(θ)} ≡ Π_θ (poly-time equivalent). Examples: padding; graph ↦ core (Hell–Nešetřil); template ↦ idempotent reduct / adding constants (Bulatov–Jeavons–Krokhin); pp-construction equivalence; M ↦ M × S^k when it preserves the problem's degree (the brief's stabilisation). Write ~ for the equivalence relation generated by flows; the *reduced diagram* lives on Θ/~.

---

## 2. Laws true of every monotone diagram

**L1 Convexity (no islands along chains). PROVED.** If θ₁ ≤ θ₂ ≤ θ₃ (honest) and φ(θ₁), φ(θ₃) lie in an order-convex set S ⊆ Λ, then φ(θ₂) ∈ S. Proof: monotonicity + convexity. Corollaries: the bottom phase (P, "decidable") is a down-set; the top phase (NPC, c.e.-complete) is an up-set; there is no hard island inside an easy region along the restriction order.

**L2 Lipschitz-graph boundary theorem. PROVED.** Let Θ = ℝⁿ with coordinatewise order (after re-orienting each honest coordinate so that "up = less restricted"), and D ⊂ ℝⁿ any down-set (e.g. E_C for a cut C). Let **1** = (1,…,1) and H = **1**^⊥. For y ∈ H define s(y) = sup{t : y + t**1** ∈ D} ∈ [−∞, +∞]. Then either D ∈ {∅-up-to-boundary, ℝⁿ-up-to-boundary}, or s is finite everywhere and 1-Lipschitz in the sup norm, and ∂D = graph(s).
Proof: for v = y' − y ∈ H, y' + t**1** ≤ y + (t + ‖v‖∞)**1**, so t + ‖v‖∞ < s(y) ⇒ y' + t**1** ∈ D; hence s(y') ≥ s(y) − ‖v‖∞, and symmetrically. If s(y) = +∞ at one y then everywhere, likewise −∞. Each diagonal line meets D in a down-ray, so ∂D ∩ line = {y + s(y)**1**}. ∎
Consequences (all PROVED):
- (a) Every cut boundary is a topological hyperplane (homeomorphic to ℝⁿ⁻¹), closed, with empty interior, separating ℝⁿ into exactly two connected open regions int D and int(ℝⁿ∖D) (open down-sets are connected: any two points lie above their coordinatewise min minus ε**1**, joined by monotone segments).
- (b) **No critical points:** a cut boundary cannot end in the interior of Θ; you cannot walk from the easy side to the hard side of a cut without crossing it.
- (c) With a chain of labels λ₁ < … < λ_k, the cut boundaries are nested Lipschitz graphs s₁ ≤ s₂ ≤ … ≤ s_{k−1} ("staircase sandwich"). The bottom and top phases are connected; intermediate phases are the lenses between consecutive graphs and **may be disconnected** (pinched where s_i = s_{i+1}).
- (d) Discrete analogue (Θ = ℤⁿ or ℕⁿ): boundary = staircase of minimal elements of the up-set; the down-set and up-set are each lattice-path connected (via meets/joins).

**L3 Dickson / WQO finiteness and decidability. PROVED (elementary; credit Dickson, Higman, Robertson–Seymour, Fellows–Langston).**
(i) If (Θ, ≤) is a well-quasi-order, every up-set (hence every hard phase, every complement of a cut) is generated by finitely many minimal elements. So every monotone phase map with finitely many labels is determined by finitely many "corner" points, and **φ is decidable as a function of θ whenever ≤ is decidable** — but non-uniformly/non-constructively (Fellows–Langston phenomenon: the corners may be unknown).
(ii) Converse-type: if Θ contains a computable infinite antichain {a_i} (with ≤ decidable), then for any set K ⊆ ℕ the family Π_θ = SAT if θ ∈ ↑{a_i : i∈K}, Π_θ = ∅ otherwise, is monotone and a_j is hard iff j ∈ K. Choosing K non-computable (or Σ⁰ₙ-complete) gives monotone diagrams whose phase is undecidable (of any arithmetic complexity). Assumes P ≠ NP only to make the phases distinct.
Hence: **"every monotone diagram over Θ is decidable" ⟺ Θ is WQO** (for computably presented Θ; the ⇐ is non-uniform).
Examples: ℕⁿ (Dickson) — e.g. Hilbert's 10th problem by (number of variables ν, degree δ) is monotone in both; its decidable/undecidable boundary is a staircase with finitely many corners. Known data [mem]: decidable for δ ≤ 2 (Siegel 1972) and ν = 1; undecidable for δ = 4 (enough ν) and ν = 11 over ℤ (Sun 2021) / 9 over ℕ (Matiyasevich), degree 3 and ν = 2 open. Dickson says the open territory is **finitely many corner questions**. Minor-ordered graph parameters (Robertson–Seymour) also WQO. Finite structures under homomorphism order are **not** WQO (infinite antichains of high-girth high-chromatic graphs), so template-indexed families can a priori have undecidable diagrams; the CSP dichotomy is decidable for a different reason (L5).

**L4 Realisability (the order laws are complete). PROVED under P ≠ NP, using KNOWN embedding theorems.**
(i) Any monotone map ψ: Θ → {P < NPI-chain < NPC} with order-convex fibres is the phase map of some family: put Π_θ = a fixed representative of the label's degree (P-set, a Ladner set, SAT); monotone since representatives are chosen along a chain of reductions.
(ii) For countable Θ, there is a family with φ an order-embedding (every point its own phase): every countable poset embeds into a countable distributive lattice, which embeds into the polynomial-time m-degrees strictly between P and NPC (Ladner density + Ambos-Spies / Landweber–Lipton–Robertson [mem]).
Consequence: **the only laws valid for all monotone diagrams are the order-theoretic ones (L1–L3).** No law forces finitely many phases, regular boundaries beyond Lipschitz, a Gibbs rule, or decidability. Any further law must come from a restriction on the *kind* of family (algebraic, local, finite-template, …).

**L5 Join law (easy phase is an ideal, hard phase is a non-prime filter). PROVED / KNOWN.**
Take Θ = lattice of P-recognisable instance classes of one problem, ordered by inclusion. Then Π_{R∪R'} ≡ Π_R ⊕ Π_{R'} (degree join), since membership in R is decidable. So φ is a join-homomorphism; the easy phase is a **lattice ideal** (union of two easy restrictions is easy). The hard phase is a filter but **not prime**: by Ladner's splitting theorem [KNOWN, Ladner 1975 / Ambos-Spies; mem], SAT splits into two P-separable pieces of strictly lower degree, so two non-hard restrictions can union to an NP-complete problem. Physics reading: hardness is not local / not additive; it can emerge at the join.
Dichotomy theorems typically say the ideal is **finitely generated** (Schaefer: six maximal tractable classes; in the Barto–Opršal–Pinsker pp-constructibility poset the hard phase is the **principal** up-set ↑K₃). Principal hard phase + decidable "θ ≥ K₃?" (existence of a Siggers/cyclic polymorphism, decidable for finite templates) is exactly why the finite-CSP diagram is decidable even though the template order is not WQO.

**L6 Cone propagation (slices determine cones, nothing more). PROVED.** If slice S has known phases, they force φ on ↓E_S (easy points propagate down) and ↑H_S (hard propagates up), plus flow orbits of both. The *undetermined region* is exactly Θ ∖ (↓E_S ∪ ↑H_S ∪ their ~-saturations); by L4 nothing else is forced. A slice determines the whole diagram iff every point is comparable-in-the-right-direction to a slice point, after quotienting by flows (e.g. a slice meeting every ~-class). (Overlap with W4.)

---

## 3. Physics dictionary: analogies and disanalogies

**3.1 Gibbs phase rule — KILLED in general.** In a monotone diagram over ℝⁿ with three chained phases, triple coexistence = {s₁ = s₂} (points where the middle phase pinches out). Take s₁ = 0, s₂(y) = dist_∞(y, F): any closed F ⊆ H is the triple set. By L4 this is realisable. So the triple locus can be a point, a full (n−1)-dimensional boundary piece, a Cantor set, or empty: no codimension rule. Natural extreme: finite-template CSP (Bulatov–Zhuk) has s₁ ≡ s₂ everywhere — the intermediate phase is absent and every boundary point is "triple" in the degenerate sense. Restricted setting where a codimension law holds: **algebraic dials** (PLAUSIBLE, see [ProblemsAsDials.md](ProblemsAsDials.md)): if tractability is "θ lies in the image of finitely many algebraic families" (holographic-transformation criteria, JVW), the easy phase is constructible (Chevalley), hence either Zariski-dense-open or nowhere dense; generically the easy phase has positive codimension and phases meet in algebraic strata, so dimension counts are meaningful there — but the rule is "easy has codim ≥ 1", not P−1.

**3.2 Critical points — disanalogy PROVED for cuts.** By L2(b), a boundary between a down-closed set of labels and its complement never ends. More generally, with *any* finite label set and regions that are finite unions of nice cells in ℝ², the interface between two labels meets a small circle around a putative endpoint an even number of times, so an interface can terminate only where a third label is present (a triple point) or where one label is a lower-dimensional sheet. Physics escapes this because liquid and gas are *the same* phase (no symmetry distinguishes them); the line is a line of jumps of a continuous quantity. **Landau dictionary:** a complexity degree behaves like a *symmetry-breaking* order parameter (it is literally a symmetry in CSP: presence of a polymorphism), and Landau's argument says symmetry-distinguished phases cannot be joined around a critical point. So the right place to look for critical points is a **continuous** quantity inside one phase, e.g. the fine-grained exponent c(θ) (best running time n^{c} or 2^{cn}): a curve where c jumps that ends where the jump vanishes would be a genuine liquid–gas analogue. Order theory does **not** forbid it (PROVED): f(x,y) = y + max(0,x)·1[y>0] is coordinatewise monotone, jumps by x across y=0 for x>0, and the jump line ends at the origin, so monotone real-valued order parameters admit critical endpoints while monotone discrete labels do not. Whether a natural family realises one: OPEN; best candidate families: exponents of CSP/#CSP algorithms in weighted parameters, matrix-multiplication-type exponents along a dial. Typical-case analogue already exists: Monasson et al. tricritical point in (2+p)-SAT (credit).

**3.3 Islands and thin phases — disanalogy.** On problem dials (non-monotone), easy phases can be lower-dimensional and isolated: Tutte plane has an easy *curve* plus eight easy *points* inside the #P-hard region (JVW). Physical phases are open; complexity phases on algebraic dials are typically closed and thin. Lower-dimensional phases can also end (a segment of easiness ending inside hardness), which is a boundary ending without being a critical point.

**3.4 What does carry over.** Phase regions are order-convex (≈ thermodynamic convexity), boundaries are hypersurfaces (in monotone coordinates), extreme phases connected, cone propagation ≈ "Le Chatelier": moving toward more restriction never raises the phase.

---

## 4. Ladner vs clean families (Q2)

- Ladner does **not** imply natural diagrams have intermediate phases (L4: both clean and maximally rich layouts are realisable). KNOWN clean (two-phase) families: Schaefer, Hell–Nešetřil, Bulatov–Zhuk (finite templates), #CSP (Bulatov; Dyer–Richerby; Cai–Chen), MMSNP (Bodirsky–Madelaine–Mottet 2018) [mem]. KNOWN non-clean: infinite-template CSP (Bodirsky–Grohe: every problem is equivalent to some CSP(Γ)), Feder–Vardi's extensions of MMSNP with inequality/negation (as hard as all of NP up to equivalence), left-hand-side-restricted CSP/homomorphism (Grohe 2007: clean only in the parameterised sense, P vs W[1]-hard; classically there are NPI members, e.g. clique-of-size-log). So **cleanliness depends on the coarsening κ**, not only on the family.
- PLAUSIBLE criterion ("Ladner needs length-dependence"): Ladner's construction makes the problem switch behaviour with input length along a slowly growing computable function. A family is clean when each Π_θ is determined by a **finite local object** acting uniformly on all input sizes (finite template, finite signature) and the hardness criterion is a principal up-set in a reduction order whose bottom collapses to P. Families that can encode a length-dependent switch (infinite templates, left-side classes, non-uniform promise axes) are rich. Not a theorem; it explains all known cases.

## 5. Computability of the diagram (Q3)

- KNOWN: index set {e : L(M_e) ∈ P} is Σ⁰₃-complete (Landweber–Robertson 1972 [mem]) — the "universal" diagram Θ = programs has a Σ⁰₃-complete boundary.
- KNOWN natural undecidable boundary: Datalog boundedness (bounded ⟺ FO-definable, i.e. AC⁰ phase) is undecidable (Gaifman–Mairson–Sagiv–Vardi) [mem].
- KNOWN decidable: finite-template CSP tractability (decide existence of a Siggers/cyclic polymorphism; complexity of this meta-problem studied by Chen–Larose [mem]).
- PROVED (L3): over WQO parameter spaces every monotone diagram is decidable non-uniformly; over any space with a computable infinite antichain, undecidable monotone diagrams exist (and are realisable).

## 6. Flows (Q6)

D4 + L6. Additional PROVED remark: if F is a flow that is also monotone and *inflationary* (θ ≤ F(θ)), then phase regions are F-invariant and every orbit stays in one cut region; the reduced diagram on Θ/~ inherits all of L1–L5. Dimension-raising stabilisations (M ↦ M × S^k) are flows from one slice into a higher-dimensional slice; a one-dimensional dichotomy on a slice S then holds on the whole saturation S^~. That is the formal sense in which "slices propagate".

---

## Verdicts
- Monotone phase map under honest restriction: PROVED (D2); fails for non-recognisable restrictions (W: π₁ axis is a promise axis) and for dials: PROVED/KNOWN.
- L1 convexity / no islands along restriction chains: PROVED.
- L2 Lipschitz-graph boundaries, two components, no endpoints: PROVED (elementary; folklore order theory).
- L2(c) intermediate phases may be disconnected, extreme phases connected: PROVED.
- L3 WQO ⟺ all monotone diagrams decidable (non-uniform): PROVED (credit Dickson, Fellows–Langston).
- L4 realisability / completeness of order laws: PROVED given P≠NP and KNOWN embedding theorems.
- L5 easy = ideal, hard = non-prime filter: PROVED from KNOWN Ladner splitting.
- L6 cone propagation: PROVED.
- Gibbs phase rule: KILLED in general; codim-≥1 easy phase on algebraic dials PLAUSIBLE.
- Critical points on cut boundaries: KILLED (impossible); on fine-grained exponents: OPEN.
- "Ladner forces infinitely many phases": KILLED. Clean-family criterion: PLAUSIBLE.
- Hilbert-10 (ν,δ) staircase has finitely many open corners: PROVED (Dickson), data [mem].

## Three greater truths
1. **Degree is a Landau order parameter.** Complexity boundaries in restriction coordinates are Lipschitz hypersurfaces that never end; critical points exist only for continuous quantities (fine-grained exponents) or on non-monotone dials. In CSP the order parameter is literally a symmetry (a polymorphism), and the hard phase is the principal cone ↑K₃.
2. **Order theory is the complete law-set.** Every monotone layout is realisable (Ladner/Ambos-Spies), so universal laws are exactly convexity, nested Lipschitz cuts, the join law and WQO-finiteness. Any further structure (dichotomy, finiteness, a Gibbs-like rule) is a property of the family's *locality*, not of complexity.
3. **WQO decides decidability.** A monotone diagram over a WQO parameter space has finitely many corners and is decidable (non-constructively); open problems in such a family are finitely many corner questions (e.g. Hilbert 10 in (ν,δ)). Over spaces with infinite antichains the boundary can have any arithmetic complexity.

## Best next thread
Fine-grained exponent diagrams: find a natural two-dial family where the optimal exponent c(θ) jumps along a curve that ends (a true liquid–gas critical point in worst-case complexity), or prove an exponent-level Landau theorem ruling this out for restriction coordinates (an analogue of L2 for the real-valued monotone function c).
