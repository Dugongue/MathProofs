# Noise closure and the precision ladder: where undecidability survives noise

Status: Informal, for review.

## Summary

A common claim is that "infinite precision is required for undecidability": add a little noise and undecidable dynamics becomes decidable. This note turns the claim into theorems and marks exactly where it is false. The mechanism is one elementary principle (Lemma 0): **an ε-noisy problem with an open acceptance condition is the exact problem over the closure of the witness set in the noise topology.** Noise rescues decidability exactly when that closure is effectively compact (dynamics on a compact phase space) or carries a decidable theory (completions of number fields, real tensors). It cannot rescue anything when the witness set is already closed and discrete in the noise metric (integers, rings of integers, counters under absolute noise, spatially extended lattices under per-site noise). The results: (1) a compact gap theorem in cost-function form, with the covering number at the noise scale as the exact resource; (2) a three-rung **precision ladder** realised by one fixed continuous system: fixed noise gives linear time, vanishing noise is Π⁰₁-complete, exact prediction is Σ⁰₁-complete, and the noise scale at which answers stabilise has no computable lower bound; (3) noise-stable c.e. problems are decidable, so every Σ⁰₁-hardness theorem for compact flows (generalized shifts, potential wells, Euler flows, billiards) must live on noise-unstable instances; (4) **failures**: a fixed continuous piecewise-affine map of ℝ³ whose reachability is Σ⁰₁-complete at fixed absolute noise 1/5, and coupled map lattices whose robust nilpotency is Σ⁰₁-complete at per-site noise 1/5; (5) a **floating-point rescue**: finitely-piecewise-affine maps under relative noise are decidable via a one-counter abstraction; (6) a **place-noise law** for Hilbert's tenth problem: over a ring of S-integers, noise at a set of places S′ leaves the problem undecidable iff the ring is discrete in the product of the completions at S′, and otherwise makes it decidable; over number fields every noisy version and the vanishing-noise limit are decidable; (7) tensors: rational rank is undecidable but every noisy version is decidable, and {T : real border rank ≤ r < rational rank} is Π⁰₁-complete; (8) for smooth rational curves on hypersurfaces, any undecidability that separates smooth from singular rational curves is invisible to every positive noise level.

## Results

"Compact system" means a computably compact metric space with a computable cost (Section 1). Every complexity hypothesis that is open (P vs PSPACE, P vs NP) is left open.

| # | Statement | Status |
|---|-----------|--------|
| 0 | Closure principle: for open acceptance conditions, ε-robust solvability over W equals exact solvability over the closure W̄ in the noise metric | PROVED |
| 1 | Compact gap theorem: for reach, stay and Büchi recurrence, ε-chains vs no 2ε-chains is decidable in space O(log² N(δ)) for the δ-covering number N(δ), δ computable from ε and the cost modulus | PROVED |
| 1.2 | Tightness: robust prediction of continuous-state cellular automata on n cells (n unary) is PSPACE-complete | PROVED |
| 2 | Vanishing-noise (chain) reach, stay and recurrence are Π⁰₁ uniformly over compact systems | PROVED |
| 3 | One fixed continuous system on a compact ultrametric space: exact reachability Σ⁰₁-complete, vanishing-noise reachability Π⁰₁-complete, fixed-noise reachability linear time | PROVED (the Π⁰₁ rung is in substance Asarin–Bouajjani 2001) |
| 3.1 | The stabilisation scale ε*(w) of that system admits no computable positive lower bound | PROVED |
| 4 | On any family of instances where exact reach of an open target equals chain-reach of its closure, reachability is decidable; hence every Σ⁰₁-hard reduction for compact flows produces noise-unstable instances | PROVED |
| 5 | A fixed continuous piecewise-affine map F: ℝ³ → ℝ³ (countably many pieces, Lipschitz) with Σ⁰₁-complete reachability at fixed absolute noise 1/10 vs 1/5; every pseudo-orbit shadows the exact orbit | PROVED |
| 5′ | Same for time-one maps of polynomial ODEs on ℝ^d | PROVED MODULO Graça–Campagnolo–Buescu (robust TM simulation) |
| 6 | Finitely-piecewise-affine continuous maps with rational data under floating-point noise ε·max(1,‖x‖): reach/stay/recurrence gap problems are decidable (in EXPTIME) | PROVED (constants sketched); PSPACE MODULO the polynomial counter bound for one-counter reachability |
| 7 | Coupled map lattices on [0,m]^ℤ with a rational PL local rule and sup-norm noise 1/5: robust nilpotency is Σ⁰₁-complete; robust tiling with continuous tiles is Π⁰₁-complete | PROVED MODULO Kari (1992), Berger (1966) |
| 8 | Place-noise law: for S-integers O_{K,T}, robust H10 with noise at places S′ is Σ⁰₁-complete if S′ ⊇ arch ∪ T, and decidable otherwise. Over K itself every robust version and the vanishing-noise limit (everywhere local solvability at S′) is decidable | PROVED MODULO strong approximation for 𝔾_a, Tarski, Ax–Kochen–Ershov, Ax, and the cited undecidability of H10 over subrings of number fields |
| 9 | Tensors over a number field K: rank Σ⁰₁-complete, every archimedean-noisy rank decidable (∃ℝ), vanishing-noise limit = real border rank (decidable); G = {(T,r) : brk_ℝ T ≤ r < rk_ℚ T} is Π⁰₁-complete | PROVED MODULO the cited Σ⁰₁-completeness of rational tensor rank (and Shitov for general K) |
| 10 | If a smooth hypersurface H ⊂ P^N (N ≥ 3) contains any rational curve, then for every ε > 0 its ε-neighbourhood contains a smooth embedded rational curve. Any reduction whose hard instances all contain a fixed singular rational curve is constantly YES at every noise level | PROVED |
| 11 | Corrections to the source framing: "noisy n-body collapses to PSPACE at infinite horizon" holds only in compact collision-free regions; "infinite-horizon chaos is tameable in any noisy universe" is false (Theorems 5, 7); the n = 4 gravity cliff is a conjecture | OBSTRUCTION / correction |

## 0. The closure principle

**Lemma 0.** Let W be a set of witnesses inside a topological space Y (the noise topology), and let A ⊆ Y be open. Then W ∩ A ≠ ∅ iff W̄ ∩ A ≠ ∅.

*Proof.* If y ∈ W̄ ∩ A, the open neighbourhood A of y meets W. ∎

Every robust problem below has an open acceptance condition ("some witness satisfies the constraints with error < ε"), so it is the exact problem over W̄. The three behaviours in this note correspond to three kinds of closure:

- W̄ is compact and computably coverable (orbit segments in a compact phase space): decidable, with complexity measured by covering numbers (Sections 1–2).
- W̄ is a completion with a decidable theory (ℚ^n ⊂ ℝ^n or ℚ_p^n; rational decompositions inside real ones): decidable for model-theoretic reasons (Sections 6–7).
- W̄ = W because W is discrete in the noise metric (ℤ^n, O_K^n under all archimedean places, integer counters under absolute noise, configurations of a lattice under sup-norm per-site noise): noise changes nothing (Sections 3, 5, 6).

## 1. The compact gap theorem

**Setting.** A *compact noisy system* consists of: a compact metric space (K, d) with uniformly computable finite 2^{-k}-nets N_k (points with names of length log|N_k| and computable mutual distances); a cost c: K × K → [0, ∞), computable on net points to any precision, with a computable modulus ω, meaning |c(x,y) − c(x′,y′)| ≤ ω(max(d(x,x′), d(y,y′))); an initial point z₀ ∈ K (computable) with z₀ adjoined to every net; and a closed target U ⊆ K with computable distance function. Dynamics is the case c(x,y) = d(y, F(x)) for continuous computable F; then ω comes from the modulus of F.

An *ε-chain* is a sequence z₀, z₁, … with c(z_k, z_{k+1}) ≤ ε. Write U^τ = {dist(·,U) ≤ τ}. Define REACH_{ε,τ} (a finite ε-chain ends in U^τ), STAY_ε (an infinite ε-chain exists) and REC_{ε,τ} (an infinite ε-chain visits U^τ infinitely often).

**Theorem 1.** For X ∈ {REACH, STAY, REC}, the promise problem YES = X_{ε,0}, NO = ¬X_{2ε,ε} is decidable, uniformly in the system and ε, in space O(log² N(δ)) and time poly(N(δ)), where N(δ) = |N_k| for the least k with 2^{-k} ≤ δ, and δ is computable with ω(δ) ≤ ε/4, δ ≤ ε/2.

*Proof.* Let N = N_k ∪ {z₀}. Compute c̃(n,n′) within ε/8 and put an edge n → n′ iff c̃(n,n′) ≤ 11ε/8. Mark n *good* iff the computed dist(n,U), within ε/8, is ≤ 5ε/8.

*YES ⇒ accepting path.* Given an ε-chain (z_k), let n₀ = z₀ and let n_k be a net point with d(n_k, z_k) ≤ δ. Then c(n_k,n_{k+1}) ≤ ε + ω(δ) ≤ 5ε/4, so c̃ ≤ 11ε/8 and the edge exists. If z_k ∈ U, then dist(n_k,U) ≤ δ ≤ ε/2 and n_k is good.

*Accepting path ⇒ not NO.* An edge gives c(n,n′) ≤ 11ε/8 + ε/8 ≤ 2ε, and a good node has dist(n,U) ≤ 3ε/4 ≤ ε. So the path itself is a 2ε-chain from z₀ that ends in, or visits infinitely often, U^ε.

REACH is s–t reachability, STAY is reachability of a cycle (König's lemma), and REC is reachability of a cycle through a good node (Büchi emptiness). Savitch's theorem gives space O(log² |N|). ∎

Theorem B1 of the companion package RobustInfiniteHorizonGravityAndSmaleSixthComplexity (n-body in a compact collision-free box) and Theorem A of DeflectionGatesSolvableGateLawAndRobustPSPACECeiling (time-dependent maps) are instances with explicit nets. The cost form also covers problems that are not dynamics: one-sided sequences over a compact alphabet with closed local constraints, and single-point approximate feasibility (chains of length one).

**Corollary 1.1 (fixed systems).** For one fixed compact system and a fixed ε, the gap problems are decidable in time O(|z₀|) for reach with binary time bound T, and in constant time after locating z₀ for the infinite-horizon predicates (the graph is a fixed finite automaton). This is Theorem A′ of the companion package in cost form.

**Corollary 1.2 (the covering number is the true resource).** Let a continuous-state cellular automaton on n cells (cyclic) have a fixed rational piecewise-affine local rule on [0,m]³ and sup-norm noise ε. Robust reachability, with n in unary, is PSPACE-complete.

*Proof.* Membership: N(δ) = (m/δ)^{O(n)}, so Theorem 1 gives polynomial space. Hardness: the snapping construction of Section 5 (local rule δ(σ(x_{i−1}),σ(x_i),σ(x_{i+1})) with σ snapping to the alphabet) makes every 1/5-pseudo-orbit shadow an exact run of a finite cellular automaton on n cells, and robust reachability becomes reachability for linear-space Turing machines, which is PSPACE-complete. ∎

## 2. The vanishing-noise limit and the three-rung ladder

**Definition.** The *chain* (vanishing-noise) versions are X^chain := ∀ε > 0 X_{ε,ε}. Because X_{ε,τ} is monotone in both arguments, this is the closed-target chain reachability, chain non-emptiness or chain recurrence of Conley theory.

**Theorem 2.** Uniformly over compact noisy systems, REACH^chain, STAY^chain and REC^chain are Π⁰₁.

*Proof.* We show the complements are Σ⁰₁. Claim: ¬X^chain holds iff the algorithm of Theorem 1 rejects at some rational level ε′.

(⇒) If ¬X_{ε,ε}, run the algorithm at ε′ = ε/2. Acceptance would give X_{2ε′,ε′} = X_{ε,ε/2}, hence X_{ε,ε}. So it rejects.

(⇐) Rejection at ε′ certifies ¬X_{ε′,0}. Pick ε″ ≤ ε′/2 with ω(ε″) ≤ ε′/2, which is computable. A chain witnessing X_{ε″,ε″} can have each U^{ε″}-visit replaced by a point of U within ε″. This changes the two adjacent costs by at most ω(ε″), giving an ε′-chain visiting U, which contradicts ¬X_{ε′,0}. So ¬X_{ε″,ε″} holds, hence ¬X^chain. ∎

So, on compact phase spaces, every exact infinite-horizon predicate, whatever its exact level (Σ⁰₁, Σ⁰₂, Π⁰₂, Σ⁰₃ ∩ Π⁰₂ for oscillation, Σ¹₁ for box questions, as tabulated in ArithmeticPlacementOfThreeBodyQuestions), collapses in the vanishing-noise limit to Π⁰₁, and at fixed noise to decidable. The polarity flips: a Σ⁰₁ reachability question becomes co-c.e. in the limit.

**Theorem 3 (one fixed system realises all three rungs).** There is a fixed compact noisy system G (2-Lipschitz map of a compact ultrametric space) and computable initial points z_w such that:
(a) exact reachability of a clopen target H from z_w is Σ⁰₁-complete;
(b) REACH^chain of a clopen target ⊤ from z_w is Π⁰₁-complete;
(c) for each fixed ε, the gap problems are decidable in linear time.

*Construction.* Let M be a universal Turing machine on a one-sided tape, modified (standard) so that before each simulated step it sweeps right to an end marker and moves the marker one cell further right. M halts on w iff the modified machine does. If it runs forever, its head visits every cell i ≥ 0. If it halts at time t₀, it never moves more than t₀ cells from the start. Let Γ be its tape alphabet, Σ = Γ ∪ {★}, and Q̂ = Q ∪ {⊥, ⊤}. The space is K = Σ^ℤ × Q̂ (head at cell 0, tape shifted), with d = 1 if the states differ and otherwise d = 2^{−m}, where m = min{|i| : x_i ≠ x′_i}. K is compact. Define G:

- if q ∈ Q is not halting and x₀ ∈ Γ, apply the transition (write, then shift so the head stays at 0);
- if q ∈ Q and x₀ = ★, go to (x, ⊤);
- if q is halting, go to (x, ⊥);
- ⊥ and ⊤ are absorbing.

G depends on q and x_{−1}, x₀, x₁ and shifts by at most 1, so agreement on |i| < m maps to agreement on |i| < m − 1: G is 2-Lipschitz. Put c(z,z′) = d(z′, G(z)), H = Σ^ℤ × {⊥}, target ⊤ = Σ^ℤ × {⊤}, and z_w = (w on the tape, blanks elsewhere, q₀).

*Proof.* (a) The exact orbit never reads ★, and it reaches H iff M halts on w.

(b) (Non-halting ⇒ chain-reach.) For ε = 2^{−D}, change cell D to ★ at the first step (cost 2^{−D}) and follow G exactly afterwards. The machine behaves exactly as on the clean tape until its sweep first reaches cell D, which happens because it runs forever. It then reads ★ and enters ⊤.
(Halting at t₀ ⇒ no chain-reach for ε < 2^{−(t₀+2)}.) Noise of size ≤ ε cannot change the state and changes only cells |i| ≥ D, where D ≥ t₀ + 2. By induction, after t steps any ε-chain agrees with the exact run on |i| < D − t + 1. G loses one cell of agreement per step and noise never reaches below D. So for t ≤ t₀ the head neighbourhood agrees, the chain follows the exact run to the halting state, enters ⊥ and stays there. ⊤ is never entered.
So REACH^chain(⊤) ⇔ M does not halt on w, which is Π⁰₁-complete. With Theorem 2 this is completeness.

(c) Corollary 1.1. ∎

*Remark.* By Moore's Cantor-set embedding of generalized shifts, the same system can be realised as a piecewise-affine map of the square. Filling the gaps between the affine pieces continuously realises ★ as "a gap digit reaches the head". We do not write this out. The Π⁰₁ rung is the metric-space form of Asarin–Bouajjani (*Perturbed Turing machines and hybrid systems*, LICS 2001), who proved that perturbed Turing machines and piecewise-affine systems recognise exactly the co-r.e. sets in the small-perturbation limit. What we add is the single fixed system carrying all three rungs, the uniform Π⁰₁ ceiling for arbitrary compact cost systems, and the following corollary.

**Corollary 3.1 (noncomputable stabilisation scale).** For the system of Theorem 3, let ε*(w) = sup{ε : the ε-robust answer equals the chain answer}. No computable g has 0 < g(w) ≤ ε*(w) for all w.

*Proof.* Run the gap algorithm at g(w)/2. If the chain answer is YES, X_{g/2,0} holds and it accepts. If it is NO, then ¬X_{g,g/2} holds since g ≤ ε*, and it rejects. This would decide a Π⁰₁-complete set. ∎

In physical terms, how fine an instrument must be before it shows the asymptotic answer is not computable from the instance. This is the quantitative form of the instrument-resolution reading in ArithmeticPlacementOfThreeBodyQuestions (Lemma 7).

**Theorem 4 (noise-stable c.e. problems are decidable).** Let (I) be a uniformly computable family of compact systems with open targets U_I whose closures have computable distance functions. Let E be the set of instances with Reach_I(U_I) ⇔ REACH^chain_I(Ū_I). Then Reach restricted to E is decidable (as a promise problem), and no many-one reduction from the halting problem lands inside E.

*Proof.* Exact reachability of an open set is Σ⁰₁ (simulate until the orbit is certified inside U). On E it coincides with a Π⁰₁ predicate (Theorem 2). Run both semi-decision procedures. ∎

*Consequence.* The Σ⁰₁-hardness theorems for fixed or compact systems — Moore's generalized shifts, Tao's universal potential wells (arXiv:1707.02389), the Turing-complete Euler flows of Cardona–Miranda–Peralta-Salas–Presas on compact manifolds (PNAS 2021), and the Turing-complete billiards of Miranda–Ramos (PNAS 2026) — necessarily map almost all their instances to noise-unstable ones. Their undecidability is a statement about measure-zero boundaries in the space of instances, not about robust behaviour. This sharpens the robustness lemma (Lemma 7) of ArithmeticPlacementOfThreeBodyQuestions. That lemma needs certificates on both sides; here the no-side may be an infinite-time "never".

## 3. Failure I: absolute noise on a non-compact space

**Theorem 5.** There is a fixed continuous piecewise-affine map F: ℝ³ → ℝ³ (countably many pieces, globally Lipschitz) such that, for initial points in ℤ³ and the target H = {|x − h| ≤ 1/4} × ℝ², the gap problem "some 1/10-pseudo-orbit reaches H" vs "no 1/5-pseudo-orbit reaches H^{+1/10}" is Σ⁰₁-complete. Moreover every pseudo-orbit with noise ≤ 1/4 stays within 1/4 of the exact orbit.

*Proof.* Take a universal two-counter Minsky machine with states 1, …, s (halting state h), and instructions INC(r, j) or DEC(r, j, k) ("if counter r is 0 go to k, else decrement it and go to j"). Let σ: ℝ → ℝ be the continuous piecewise-affine snap with σ(t) = n on [n − 1/4, n + 1/4] and slope 2 in between, which is 2-Lipschitz. Put e_p(t) = max(0, 1 − |σ(t) − p|) and ζ(t) = max(0, 1 − |σ(t)|). On snap windows these take values in {0,1}: e_p(x) = [σ(x) = p] and ζ(y) = [σ(y) = 0]. With min as AND, set

x′ = Σ_p ( a_p · min(e_p(x), ζ(y_{r_p})) + b_p · min(e_p(x), 1 − ζ(y_{r_p})) ),
y′_r = σ(y_r) + Σ_p ( α_{p,r} · min(e_p(x), ζ(y_{r_p})) + β_{p,r} · min(e_p(x), 1 − ζ(y_{r_p})) ),

with the constants a, b, α, β ∈ ℤ read off the instruction at p, and the halting state fixed (a_h = b_h = h, α = β = 0). F is a finite sum of minima of continuous Lipschitz piecewise-affine functions, so it is continuous, Lipschitz and piecewise affine with countably many pieces. If z is within 1/4 (sup norm) of an integer configuration c, every σ, e_p and ζ evaluates as on c, so F(z) = F(c) is exactly the next configuration. By induction, a pseudo-orbit with noise ≤ 1/4 from c₀ ∈ ℤ³ satisfies z_t ∈ c_t + [−1/4, 1/4]³, where c_t is the exact run. H^{+1/10} is entered iff some c_t has state h, since other states are at distance ≥ 3/4 − 1/4 from h. Both sides of the gap are therefore equivalent to halting. ∎

*Reading.* Integrality is an error-correcting code. The capacity of ℝ³ at absolute noise 1/5 is infinite (it contains ℤ³ with separation > noise), and snapping keeps the information from diffusing. The assertion "in any realistic noisy universe, infinite-horizon chaos is algorithmically tameable" is therefore false without a compactness hypothesis.

**Theorem 5′ (polynomial ODEs).** There is a polynomial vector field on ℝ^d whose time-one map has the property of Theorem 5 for some fixed noise level. *Status:* PROVED MODULO Graça, Campagnolo and Buescu (*Computability with polynomial differential equations*, Adv. Appl. Math. 40, 2008), who construct polynomial ODEs that simulate Turing machines robustly under perturbations of bounded size. Their error correction uses analytic contractions toward the integers, such as t − sin(2πt)/(2π), which flows of polynomial ODEs can realise. The flows are not semialgebraic.

*What separates Theorem 5 from the decidable cases.* σ has infinitely many pieces: the map is periodic, not tame, at infinity. A semialgebraic or o-minimal map cannot snap at infinitely many integers. This is the content of the next theorem in the relative-noise case, and Open question 2 in the absolute-noise case.

## 4. The floating-point rescue

**Theorem 6.** Let F: ℝ^d → ℝ^d be continuous and piecewise affine with finitely many pieces and rational data. Under floating-point noise (‖z_{k+1} − F(z_k)‖ ≤ ε · max(1, ‖z_k‖)), the gap problems for reach of a bounded target box, stay, and recurrence to a bounded box, with gap ε vs Cε for an absolute constant C, are decidable in EXPTIME.

*Proof (constants sketched).* (i) *Recession map.* By Ovchinnikov's max–min representation (*Max–min representation of piecewise linear functions*, Beiträge Algebra Geom. 43, 2002), each coordinate of F is max_j min_{i∈S_j}(a_i·x + b_i). Let F_∞ be the same expression without the b_i. It is continuous and positively homogeneous, and ‖F(x) − F_∞(x)‖ ≤ B := max_i |b_i|, because max and min are 1-Lipschitz in the sup norm. So for ‖x‖ ≥ R₁ := B/ε, ε-relative chains of F are 2ε-relative chains of F_∞ and conversely, a sandwich with constant 3.

(ii) *Outer region: shape × scale.* For F_∞, write x = e^ℓ u with u on the unit sphere S (sup norm, compact). One relative-noise step is (u, ℓ) ↦ (π(F_∞(u) + e), ℓ + log‖F_∞(u) + e‖) with ‖e‖ ≤ ε. This transition does not depend on ℓ. Discretising S as in Theorem 1 and ℓ in steps η gives a finite automaton with an integer counter k = ⌊(ℓ − log R₁)/η⌋. Increments are bounded by log(Λ + 1)/η. Decrements are bounded, except when ‖F_∞(u)‖ < 2ε. Then the next point may be arbitrarily small, and we route through a pump state that decrements by 1 repeatedly with any shape allowed; the gap slack absorbs the boundary cases.

(iii) *Inner region.* On ‖x‖ ≤ R₂ (a fixed multiple of R₁) the noise is at least absolute ε, and a grid of mesh ε/(Λ + 1) gives finitely many nodes, as in Theorem 1.

(iv) *Glueing.* Entering the inner region is exactly a test for counter 0 (counter values below 0 are represented in the inner grid). The abstraction is a one-counter automaton with zero tests and 2^{poly} control states. Claims 1 and 2 of Theorem 1 go through, with the shape and scale rounding absorbed into C. Reachability, infinite runs and Büchi acceptance for one-counter automata (pushdown systems with a one-letter stack) are decidable in time polynomial in the automaton, which here is exponential. ∎

With the polynomial counter bound for one-counter reachability (a reachable configuration is reachable without the counter exceeding a polynomial in the number of control states), Savitch's theorem gives PSPACE. We record this as conditional on locating that lemma in the form needed.

*Reading.* Relative noise erases all information in coordinates that are small compared with ‖x‖. So one global scale survives, which is one counter, and one counter is not enough for universality. This is the piecewise-affine counterpart of Theorem C1 of RobustInfiniteHorizonGravityAndSmaleSixthComplexity. There, Newtonian scaling also leaves one counter for the overall scale, and the conjectured n ≥ 4 undecidability (Conjecture C2 there, a heuristic, **not proved**) would need two independent scale ratios acting as zero-testable counters. The capacity law suggested by Theorems 5, 6 and C1/C2: under relative noise, universality needs at least two independently zero-testable scales.

## 5. Failure II: spatial extent

**Theorem 7.** (a) There is no algorithm that, given a rational piecewise-affine local rule f: [0,m]³ → [0,m] with finitely many pieces, decides whether the coupled map lattice x_i ↦ f(x_{i−1}, x_i, x_{i+1}) on [0,m]^ℤ is *robustly nilpotent*: there exist T and a sup-norm noise of 1/5 such that every 1/5-pseudo-orbit of length T from every configuration is within 1/4 of 0^ℤ. The set of robustly nilpotent rules is Σ⁰₁-complete.
(b) Robust tiling: given finitely many continuous tile types with interval-valued edge colours, deciding whether a tiling of ℤ² with all edge mismatches ≤ ε exists, under the promise that otherwise none with mismatches ≤ 2ε exists, is Π⁰₁-complete.

*Proof.* (a) For a finite cellular automaton with alphabet {0, …, m−1} and local rule δ, let f(x,y,z) = Σ_{a,b,c} δ(a,b,c) · min(e_a(x), e_b(y), e_c(z)), with e_a as in Theorem 5 but on the bounded domain, so with finitely many pieces. On sup-norm 1/4-neighbourhoods of letter configurations, f computes δ exactly. So 1/5-pseudo-orbits are exact cellular automaton orbits plus per-cell noise, and robust nilpotency is equivalent to nilpotency. Nilpotency of one-dimensional cellular automata is undecidable and Σ⁰₁-complete (J. Kari, *The nilpotency problem of one-dimensional cellular automata*, SIAM J. Comput. 21, 1992). Membership: robust nilpotency is "∃T: no 1/5-pseudo-orbit of length T leaves the neighbourhood", and by snapping this is the c.e. nilpotency condition.
(b) Make colours exact points at mutual distance 1, so ε < 1/3 mismatches are exact matches. This is Wang tiling (Berger, 1966), whose non-emptiness is Π⁰₁-complete. ∎

*Reading.* [0,m]^ℤ is compact in the product topology, and f is continuous there, so Theorem 1 with the product metric would make product-metric noise decidable. Physical per-site noise is sup-norm noise, and in the sup metric the covering number is infinite. The noise metric, not the phase space, decides. One unbounded time direction plus a compact state gives decidability (Theorem 1). A second unbounded direction (space) restores Berger/Kari undecidability at fixed noise. Corollary 1.2 is the finite-n shadow: n cells give exactly PSPACE.

## 6. Arithmetic: the place-noise law

Let K be a number field, T a finite set of finite places, R = O_{K,T} the T-integers (R = O_K if T = ∅; R = K corresponds to "T = all finite places"), and P = (P_1, …, P_s) a system over R in n unknowns. For a finite set S′ of places and rational ε > 0, define

ROB_{S′,ε}(P; R): ∃x ∈ R^n with |P_j(x)|_v < ε for all j and all v ∈ S′,

and the vanishing-noise limit ROB_{S′,0⁺} := ∀ε ROB_{S′,ε}.

**Theorem 8.** (a) *Discrete case.* If S′ ⊇ arch ∪ T, then for every ε > 0, ROB_{S′,ε}(·; R) is Σ⁰₁-complete.
(b) *Dense case.* If S′ omits at least one place of arch ∪ T, then ROB_{S′,ε}(·; R) is decidable, uniformly in ε, and so is ROB_{S′,0⁺}.
(c) *Fields.* For R = K and every finite S′, ROB_{S′,ε} and ROB_{S′,0⁺} are decidable. ROB_{S′,0⁺} is solvability in Π_{v∈S′} K_v. The limit over all finite S′ is everywhere local solvability, which is decidable. Exact solvability over K is Σ⁰₁-complete.

*Proof.* Undecidability inputs (cited): ℤ is Diophantine in every number field (Alpöge et al., announced December 2026, together with Bhargava–Burungale, arXiv:2611.16130 for ℚ). Hence H10 is undecidable, and in fact Σ⁰₁-complete, over every subring of K (repository package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField), in particular over R and K.

(a) With normalised absolute values, a nonzero a ∈ R has Π_{v∈arch∪T} |a|_v ≥ 1 by the product formula, since |a|_v ≤ 1 at every other place. Choose m ∈ ℤ_{>0} coprime to the primes under T with m^{[K:ℚ]} ≥ max(1, ε)^{|arch∪T|}, and map P to mP. An exact solution of P is a robust solution of mP. Conversely, suppose x is a robust solution of mP and P_j(x) ≠ 0. Then a = mP_j(x) satisfies Π_{v∈arch∪T}|a|_v = m^{[K:ℚ]} Π_{v∈arch∪T}|P_j(x)|_v ≥ m^{[K:ℚ]}, while the robust condition gives Π_{v∈arch∪T}|a|_v < ε^{|arch∪T|}. This is a contradiction, so P(x) = 0. Hence exact H10(R) ≤_m ROB_{S′,ε}, which is Σ⁰₁-hard. ROB is Σ⁰₁ by search over x.

(b) Let v₀ ∈ (arch ∪ T) \ S′. Strong approximation for the additive group: K is dense in the adeles with v₀ omitted. Hence R = K ∩ Π_{v∉arch∪T} O_v is dense in Π_{v∈S′} R_v, with R_v = O_v for finite v ∉ T and R_v = K_v otherwise. The robust condition is open, so by Lemma 0 ROB_{S′,ε}(P; R) ⇔ ∃y ∈ Π_{v∈S′} R_v^n with |P_j(y)|_v < ε. This is a sentence in the finite product of real closed fields, ℂ ≅ ℝ², and finite extensions of ℚ_p (with valuation rings definable). Each is decidable: Tarski for ℝ, and Ax–Kochen and Ershov for finite extensions of ℚ_p. A sentence about a finite product decomposes into finitely many sentences about the factors (Feferman–Vaught, or directly, since the constraints are coordinatewise). ROB_{S′,0⁺} is the same with "∀ε" prefixed, a single sentence of the same theories.

(c) Weak approximation: K is dense in Π_{v∈S′} K_v for every finite S′, and the same argument applies. The limit over all finite S′: ROB_{S′,0⁺} says that X = {P = 0} has a point in Π_{v∈S′} K_v, that is, a K_v-point for each v ∈ S′. Requiring this for every finite S′ is X(K_v) ≠ ∅ for every place v. By restriction of scalars, X(K ⊗ ℚ_p) = (Res_{K/ℚ}X)(ℚ_p). So this is "Res X has a ℚ_p-point for every p, and a real point", which is decidable by Ax's theorem (the theory of the class of all p-adic fields is decidable; *The elementary theory of finite fields*, Ann. Math. 1968, and its p-adic companion) together with Tarski. Exact solvability: the cited result above. ∎

*Reading.* For ℤ and O_K, noise must be applied at every archimedean place before integrality stops acting as error correction. For example ℤ[√2] with noise only at one real place is dense, so that robust problem is decidable. Over fields, noise of any kind, at any finite set of places and in the vanishing limit, is decidable. All the undecidability of H10(K) lives in the gap between everywhere local solvability and global solvability, which is the Hasse/Brauer–Manin gap. That this gap is undecidable is already in the repository (HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField: the Hasse principle is Σ⁰₁-complete over every K). Theorem 8(c) explains why: it is the only place the undecidability can go. Compare AdelicCompactnessLawForBoundedEquations (bounded equations over subrings of ℚ are decidable exactly when the box bounds every place). That law is the compactness half of the same picture, and Theorem 8 is the discreteness half.

## 7. Tensors

Write rk_F for tensor rank over F, and brk_ℝ for real border rank (Euclidean closure).

**Theorem 9.** Fix a format n₁ × n₂ × n₃ (as part of the input or fixed, as in the cited result).
(a) {(T,r) : rk_ℚ T ≤ r} is Σ⁰₁-complete. This is the repository package FixedFormatRationalTensorRankIsUndecidable (via Bhargava–Burungale, with the structural idea from Shitov). The same holds over ℤ and every O_K. Over a number field K it follows from Shitov's equivalence of tensor rank over a field F with polynomial-system solvability over F (*How hard is the tensor rank?*, arXiv:1611.01559) together with the cited undecidability of H10(K).
(b) For every ε > 0, "∃T′ with rk_ℚ T′ ≤ r and ‖T − T′‖_∞ < ε" is decidable, and lies in ∃ℝ.
(c) The vanishing-noise limit of (b) is brk_ℝ T ≤ r, which is decidable.
(d) Over ℤ (or O_K, with all archimedean places), robust rank at noise ε ≤ 1 equals exact rank, so it is Σ⁰₁-complete.
(e) G = {(T,r) : brk_ℝ T ≤ r < rk_ℚ T} is Π⁰₁-complete. So is {(T,r) : rk_ℝ T ≤ r < rk_ℚ T}.

*Proof.* (b) Rank-≤r tensors over ℚ are dense in those over ℝ: approximate the real factor vectors by rational ones and use continuity of (a,b,c) ↦ Σ a_i ⊗ b_i ⊗ c_i. By Lemma 0 the robust question is "∃ real factors with ‖T − Σ a_i⊗b_i⊗c_i‖ < ε", an existential sentence over ℝ with strict inequalities.
(c) ∀ε of (b) is membership in the Euclidean closure of the real rank-≤r set, a Tarski sentence.
(d) For integer T and an integer decomposition, the difference is an integer tensor, so ‖·‖ < 1 forces equality.
(e) G is the intersection of a decidable set (c) with the complement of a Σ⁰₁ set, so G ∈ Π⁰₁. For hardness, let T₀ be the multiplication tensor of ℚ(√2) over ℚ in a basis. Then rk_ℚ T₀ = 3 (multiplication in a degree-2 field extension has rank 2·2 − 1 = 3 over the base) and rk_ℝ T₀ = brk_ℝ T₀ = 2, because ℚ(√2) ⊗ ℝ ≅ ℝ × ℝ. So (T₀, 2) ∈ G. Map (T, r) to itself if brk_ℝ T ≤ r, and to (T₀, 2) otherwise. In the first case, membership in G is equivalent to rk_ℚ T > r. In the second, rk_ℚ T ≥ brk_ℝ T > r automatically. So the complement of the Σ⁰₁-complete set in (a) reduces to G. The same argument works with rk_ℝ, which is decidable by Tarski. ∎

*Reading.* Rational rank above real border rank is the tensor analogue of a Hasse failure: locally (at ∞) the tensor has a decomposition, globally (over ℚ) it does not. The set of such failures is exactly Π⁰₁-complete. Archimedean noise sees nothing beyond the real picture. Integer rank, like integer H10, is immune to noise. Border rank over ℂ is already a closure, so for complex border rank (whose NP-hardness is due to D. Ganz, Hexagon 2612.02001, with a constant-factor version in Hexagon 2612.02657) noise changes nothing at all: the exact problem is its own vanishing-noise limit.

## 8. Rational curves: smoothness is a precision phenomenon

Let H ⊂ P^N_ℂ be a hypersurface with N ≥ 3. Measure noise by the Fubini–Study distance: a curve is within ε of H if it lies in the ε-neighbourhood H^ε.

**Theorem 10.** If H contains a rational curve Γ (possibly singular), then for every ε > 0 the neighbourhood H^ε contains a smooth embedded rational curve.

*Proof.* Let ν: P¹ → Γ be the normalisation, a morphism of some degree e ≥ 1 given by N + 1 binary forms of degree e. The morphisms P¹ → P^N of degree e form an irreducible quasi-projective variety Mor_e (an open subset of the projective space of (N+1)-tuples of degree-e forms). For N ≥ 3 the embeddings form a nonempty Zariski-open subset of it: a general rational normal curve of degree e in a P^e, projected generally to P^N when e > N, is smooth, since a general projection of a smooth curve to P^N with N ≥ 3 is an embedding. A nonempty Zariski-open subset of an irreducible variety is dense in the Euclidean topology. So there are embeddings ν_k → ν uniformly on P¹, and ν_k(P¹) ⊂ H^ε for k large. ∎

**Corollary 10.1.** Let a reduction map instances to hypersurfaces H_n that all contain a fixed singular rational curve, and ask whether H_n contains a smooth embedded rational curve. Then at every noise level ε > 0 the robust version of the question has the constant answer YES on the image. Any undecidability carried by such a reduction is entirely a zero-noise phenomenon: it sits on the boundary between smooth and singular rational curves, which no instrument of positive resolution can see. The vanishing-noise version of "smooth rational curve exists" is implied by "some rational curve exists". Conversely, by Brody reparametrisation, if every H^{1/k} contains rational curves of bounded degree, then Gromov compactness gives a rational curve on H; with unbounded degree, Brody's lemma gives a nonconstant entire curve in H. So on Brody-hyperbolic H the robust answer is NO for small ε.

(Undecidability of smooth rational curve existence is not cited here as a published result. Corollary 10.1 is stated conditionally on the shape of any such reduction.)

## 9. Assessment of the "noise as a complexity filter" claim

- **True, in this form:** on a compact phase space with a computable modulus, every fixed-noise infinite-horizon question is decidable, with covering-number complexity (Theorem 1). For polynomially described compact regions this is PSPACE: the n-body case is Theorem B1 of the companion package, and the time-t three-body case is RobustThreeBodyPredictionIsPSPACEComplete. In the vanishing-noise limit only Π⁰₁ survives (Theorem 2), and Π⁰₁ really does survive (Theorem 3).
- **False as a universal law:** absolute noise on unbounded phase spaces (Theorem 5, and polynomial ODEs by Theorem 5′), and per-site noise on spatially extended systems (Theorem 7), leave undecidability intact at fixed noise. Arithmetic over ℤ and O_K is noise-immune (Theorem 8a).
- **Overstated:** "bounded n-body with slight noise collapses into PSPACE even over infinite time" is proved only in compact collision-free regions (absolute noise) and for one unbounded scale (relative noise). The "exact number of bodies, n = 4, where decidability breaks" is Conjecture C2 of RobustInfiniteHorizonGravityAndSmaleSixthComplexity, a heuristic and not a theorem. Its predicted mechanism, two zero-testable scale counters, matches the one-counter boundary of Theorem 6.
- **Attribution:** complex border-rank NP-hardness is D. Ganz, Hexagon 2612.02001 (constant factor: 2612.02657). Hexagon 2612.03193 is the methods monograph *Changing the Domain of a Mathematical Problem*.

## Open questions

1. Is vanishing-noise chain reachability Π⁰₁-complete for a *rational* polynomial (or semialgebraic) map of a compact box, or is it decidable there? Theorem 3 uses a symbolic space; the piecewise-affine square version needs discontinuity-free gap filling.
2. Absolute noise and tame maps: is fixed-noise robust reachability decidable for finitely-piecewise-affine maps, or for polynomial maps, on ℝ^d? Theorem 5 needs infinitely many pieces, and Theorem 5′ needs non-semialgebraic flows.
3. Componentwise floating-point noise (each coordinate has its own exponent): do piecewise-affine maps become universal? In log-coordinates this is absolute noise on a tropical piecewise-affine map.
4. (Conjecture C2 of the companion package) Relative-noise n-body: decidable for n = 3, and Σ⁰₁-complete for some n ≥ 4?
5. Dissipative PDE: for 2D Navier–Stokes on the torus, does parabolic smoothing (a compact absorbing set) make robust long-time prediction decidable under full L² noise? Theorem 1 applies to noise in finitely many modes. For conservative PDE (Euler) on compact domains we expect robust undecidability to be possible, through infinite-dimensional capacity.
6. Is the Brauer–Manin set X(𝔸_K)^{Br} ≠ ∅ decidable for systems? If so, the undecidability of H10(K) lives entirely beyond Brauer–Manin, and Theorem 8(c) refines to a four-rung ladder.
7. Rational curves: describe the vanishing-noise limit of "H contains a smooth rational curve" exactly (Section 8 gives the bracket "some rational curve" ⊆ limit ⊆ "not Brody hyperbolic, or a rational curve").

## Credits

- E. Asarin and A. Bouajjani, *Perturbed Turing machines and hybrid systems*, LICS 2001 (co-r.e. limit of perturbed systems; the Π⁰₁ rung of Theorem 3 is theirs in substance). M. Braverman, A. Grigo, C. Rojas, *Noise vs computational intractability in dynamics*, ITCS 2012. C. Conley, *Isolated invariant sets and the Morse index* (1978), chain recurrence.
- C. Moore, PRL 64 (1990), generalized shifts. T. Tao, arXiv:1707.02389. R. Cardona, E. Miranda, D. Peralta-Salas, F. Presas, PNAS 2021. E. Miranda and I. Ramos, PNAS 2026. M. Minsky, *Computation: Finite and Infinite Machines* (1967).
- D. Graça, M. Campagnolo, J. Buescu, *Computability with polynomial differential equations*, Adv. Appl. Math. 40 (2008).
- S. Ovchinnikov, *Max–min representation of piecewise linear functions*, Beiträge Algebra Geom. 43 (2002). One-counter and pushdown reachability: standard (e.g. Lafourcade–Lugiez–Treinen 2004).
- J. Kari, SIAM J. Comput. 21 (1992). R. Berger, Mem. AMS 66 (1966).
- B. Bhargava and A. Burungale, arXiv:2611.16130. ℤ Diophantine in every number field: Alpöge et al. (announced December 2026). A. Tarski; J. Ax and S. Kochen; Yu. Ershov; J. Ax, *The elementary theory of finite fields*, Ann. Math. 88 (1968). Strong and weak approximation: standard (Cassels–Fröhlich).
- Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559. D. Ganz, Hexagon 2612.02001 and 2612.02657 (border rank NP-hardness); Hexagon 2612.03193 (methods monograph).
- R. Brody, *Compact manifolds and hyperbolicity*, Trans. AMS 235 (1978). M. Gromov, pseudo-holomorphic curves (1985).
- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767, the source of the companion packages.
- Repository packages used or extended: RobustInfiniteHorizonGravityAndSmaleSixthComplexity, DeflectionGatesSolvableGateLawAndRobustPSPACECeiling, RobustThreeBodyPredictionIsPSPACEComplete, ArithmeticPlacementOfThreeBodyQuestions, FixedFormatRationalTensorRankIsUndecidable, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, AdelicCompactnessLawForBoundedEquations.
