# Robust Infinite-Horizon Gravity, the Scale Channel, and the Complexity of Smale's Sixth Problem

Status: Informal, for review.

## Summary

Doron-Arad and Mossel (arXiv:2612.22767) prove that predicting three gravitating bodies at a given time is PSPACE-hard. This note addresses the questions just beyond that theorem: infinite time horizons, the arithmetic of exact equalities, and the central-configuration counting behind Smale's sixth problem. There are four main results.

(A) **Smale's sixth problem is co-∃ℝ, uniformly in n.** For each n, "the planar n-body problem has finitely many relative equilibria for every choice of positive masses" is the complement of an instance of the existential theory of the reals of size polynomial in n. So Smale's sixth problem has the form ∀n Q(n) with Q decidable in space polynomial in n. With given rational masses, finiteness is a co-∃ℝ question. The problem is also equivalent to an explicit uniform bound of 2^{O(n² log n)} on the number of relative equilibria. For equal masses (or any fixed mass sequence) the instance language is a tally set, so it cannot be NP-hard unless P = NP.

(B) **Robust infinite-horizon prediction is in PSPACE inside compact collision-free regions.** This holds for any number of bodies given in unary and covers "ever reaches", "stays forever" and "returns infinitely often". The gap is between ε-pseudo-orbits and 2ε-pseudo-orbits. So no computable reduction can make halting (or any problem outside PSPACE) correspond to robust infinite-time gravitational behaviour in a compact region.

(C) **One unbounded scale is not enough.** With floating-point-style relative noise and a compact set of shapes, but unbounded overall size, the same infinite-horizon questions stay decidable. Newton's scaling symmetry turns the abstraction into a finite automaton with one integer counter that is never tested for zero, and Parikh's theorem decides that. Undecidability therefore has to use degenerating shapes: hierarchical clusters, near-collisions, or oscillatory excursions. This leads to a sharp conjecture with a Minsky-machine threshold, n = 3 versus n ≥ 4.

(D) **Correction and repair of the exact two-body islands.** The decidability of ℝ_exp with restricted sine, attributed in the companion note ArithmeticPlacementOfThreeBodyQuestions to Macintyre's *Turing meets Schanuel* (2016), is an unpublished theorem of Macintyre and Wilkie that the 2016 paper only reports (its Thm 3.1(4)). The 2016 paper's own result is different. All single-time Kepler and homographic queries, and the rational-period-ratio encounter question, are re-proved here using only the published zero test of Richardson (1997) together with Schanuel's conjecture (formal proof in the OpenAI mathematics release, Dec 2026) and Gabrielov–Vorobjov's Pfaffian bounds.

## Results

| # | Result | Status |
|---|--------|--------|
| A1 | "Some positive masses have infinitely many planar relative equilibria for n bodies" is an ∃ℝ instance Φₙ of size poly(n), computable from n in time poly(n). Smale's sixth problem ⇔ ∀n ¬Φₙ, so each case is decidable in space poly(n) and time 2^{poly(n)}. | PROVED MODULO Koiran (real dimension, 1997/1999) and Canny/Renegar |
| A2 | For given n (unary) and rational masses, "infinitely many relative equilibria" is in ∃ℝ, and "finitely many" is in ∀ℝ = co-∃ℝ. | PROVED MODULO Koiran |
| A3 | Smale's sixth problem ⇔ for every n and all positive masses, the number of relative equilibria (classes modulo similarity) is at most B(n) = (Cn)^{Cn²}, for an absolute constant C. | PROVED MODULO Basu–Pollack–Roy component bounds |
| A4 | For any fixed mass sequence (for example equal masses), {1ⁿ : infinitely many relative equilibria} is a tally set, so it is not NP-hard (hence not ∃ℝ-hard) unless P = NP. Hardness can only come with the masses as input. | PROVED MODULO Berman (1978) |
| A5 | ∃ℝ-hardness of A2 with n and the masses as input. | CONJECTURE (OPEN) |
| B1 | For n bodies (n in unary), rational masses, a rational compact box K bounded away from collisions, a target box U ⊆ K, rational ε and step h: distinguishing "an ε-pseudo-orbit in K reaches U" from "no 2ε-pseudo-orbit in K reaches U" is in PSPACE. The same holds for "stays in K forever" and "visits U infinitely often". | PROVED |
| B2 | Corollary: no computable map sends Turing machines to instances so that halting ⇒ the exact orbit reaches U while non-halting ⇒ no 2ε-pseudo-orbit within K reaches U. A Σ⁰₁-hardness proof for gravitation (Moore's question) must be non-robust on its no-instances or must leave every compact collision-free region. | PROVED |
| C1 | Relative (scale-normalised) noise, compact shape region, unbounded overall scale: the ε/Cε gap versions of "reaches U" (U bounded, away from total collapse) and "stays in the shape region forever" are decidable. | PROVED (constants sketched) |
| C2 | Minsky threshold. With relative noise, infinite-horizon reachability is decidable for n = 3 and Σ⁰₁-complete for some n ≥ 4. | CONJECTURE (heuristic given) |
| D1 | Correction: the 2016 Macintyre paper proves computability of countable exponential fields satisfying Zilber's axioms. Decidability of (ℝ, exp, sin↾[0,N], cos↾[0,N]) under Schanuel's conjecture over ℂ is an *unpublished* Macintyre–Wilkie theorem that the paper reports (Thm 3.1(4)). | VERIFIED against secondary sources (see D) |
| D2 | Assuming Schanuel's conjecture, which is now established, single-time two-body and homographic three-body questions ("d(t) > r", "d(t) = r", "collision before t") with rational data are decidable via Richardson's zero test. No restricted-trigonometric theory is used. | PROVED MODULO Richardson (1997) |
| D3 | Decoupled limit, rational period ratio: "∃t, |y₁(t) − y₂(t)| < ε" is decidable. | PROVED MODULO Richardson and Gabrielov–Vorobjov |
| E | Placement table for infinite-horizon predicates, refined (E below), with one correction to the companion note: the oscillatory set is Σ⁰₃ ∩ Π⁰₂, not "Π⁰₃". | PROVED (bookkeeping) |
| F | Σ⁰₁-completeness of "ever within r" for fixed n = 3, undecidability of "collision ever", and the exact level of "some initial datum in a box is oscillatory". | OPEN, with the obstructions of B2 and C1 |

## A. Smale's sixth problem: the complexity of each case

**Setting.** Masses m ∈ ℝⁿ_{>0}. A planar central configuration is x ∈ (ℝ²)ⁿ with xᵢ ≠ xⱼ and λ ∈ ℝ such that λ xᵢ = Σ_{j≠i} mⱼ (xⱼ − xᵢ)/|xⱼ − xᵢ|³, with the centre of mass at 0. Relative equilibria are the classes modulo translation, rotation and scaling. Smale's sixth problem (S6) asks whether there are finitely many classes for every n and every m.

**The slice F(m).** Variables: x ∈ ℝ^{2n}, ρᵢⱼ (i < j) and λ, so k = 2n + n(n−1)/2 + 1 = O(n²). Conditions:

- Σ mᵢxᵢ = 0 and Σ mᵢ|xᵢ|² = 1 (translation and scale slice);
- (x₁ − x₂)·e₂ = 0 and (x₁ − x₂)·e₁ > 0 (rotation slice);
- ρᵢⱼ²|xᵢ − xⱼ|² = 1 and ρᵢⱼ > 0;
- λxᵢ = Σ_{j≠i} mⱼ (xⱼ − xᵢ) ρᵢⱼ³.

There are s = O(n²) polynomials, of degree at most 4 for fixed m and at most 5 with m as variables. Every configuration has a unique representative in this slice up to similarity, so |F(m)| is the number of relative equilibria counted with mirror images distinguished. S6 at n is the statement "F(m) is finite for all m > 0", that is, dim F(m) ≤ 0.

**Theorem A2.** Given n in unary and rational m, "dim F(m) ≥ 1" is in ∃ℝ.

*Proof.* Clear denominators, so F(m) is a semialgebraic set given by poly(n) integer polynomials of bounded degree. Koiran (*The real dimension problem is NP_ℝ-complete*, LIP RR-1997-36; J. Complexity 15, 1999, Thm 6) proves that in the bit model the problem "dim S ≥ d" for integer-coefficient semialgebraic S is polynomial-time equivalent to 4FEAS, which is ∃ℝ-complete. A semialgebraic set is infinite iff its dimension is at least 1. ∎

**Theorem A1.** There is a poly(n)-time computable existential sentence Φₙ over (ℝ, +, ·, <) such that Φₙ holds iff some m > 0 has dim F(m) ≥ 1. Hence S6 ⇔ ∀n ¬Φₙ.

*Proof.* Koiran's method (op. cit., Thms 2–4) works for a formula F(u, v) with parameters u. For each i, let F_i(m, t) := ∃y (y ∈ F(m) ∧ yᵢ = t). This is existential, with parameters m. Theorem 2 of Koiran shows that the set W(F_i) of sequences (y₁, …, y_{p+3}) with

∀m [ F̃_i(m, y) ⇔ π_i(F(m)) has nonempty interior ], where F̃_i(m, y) := ∃x ∃ε > 0 ∧_ℓ F_i(m, x + ε y_ℓ),

is dense. Theorem 3 constructs an integer point y* ∈ W(F_i) with poly(n) arithmetic operations, and the equivalence holds uniformly in the parameters. The entries of y* have exponential bit size. As in the proof of Koiran's Theorem 6, introduce auxiliary variables computing them by repeated squaring. Then

Φₙ := ∃m ∃(auxiliaries) [ m > 0 ∧ ∨_i F̃_i(m, y*) ]

is existential and of size poly(n). A semialgebraic F(m) has dim ≥ 1 iff some coordinate projection has nonempty interior (this is the argument of Koiran's Theorem 5, with d = 1). ∎

**Consequences.**

1. ∃ℝ ⊆ PSPACE (Canny 1988; Renegar 1992). So "S6 holds at n" is decided in space poly(n) and time 2^{poly(n)}. The companion note's route, a generic Tarski sentence with three alternations, gives doubly exponential time. Here S6 has the form ∀n Q(n) with Q ∈ PSPACE as a function of 1ⁿ. Compare the Riemann hypothesis, which is ∀N P(N) with P polynomial in the bits of N (Lagarias): a counterexample to S6 of size n is checked in space poly(n).
2. If S6 fails, ZFC (indeed Robinson arithmetic) refutes it, because a false Π⁰₁ sentence has a finite counterexample computation. So independence of ZFC would imply truth. This was already noted in the companion note and is restated here with the explicit predicate.
3. Generic version. "E_n := {m : dim F(m) ≥ 1} has nonempty interior" is the same construction with one more application of Koiran's projection test to E_n (existential in m, by A1). So it is also ∃ℝ of size poly(n). Albouy–Kaloshin's n = 5 theorem (Ann. Math. 2012) says that E₅ lies in a codimension-2 subvariety. In particular E₅ has empty interior, which is a negative instance of this question at n = 5.

**Theorem A3 (uniform explicit bound).** S6 holds iff for all n and all m > 0, |F(m)| ≤ B(n) := (Cn)^{Cn²}.

*Proof.* (⇐) An infinite F(m) has more than B(n) points. (⇒) If F(m) is finite, each point is a connected component of the realisation of a sign condition on the s = O(n²) polynomials of degree ≤ 4 in k = O(n²) variables. Basu–Pollack–Roy (*Algorithms in Real Algebraic Geometry*, Ch. 7) bound the number of such components by (O(sd))^k = (Cn)^{Cn²}. ∎

So S6 is equivalent to a uniform Bezout-type bound. A proof of S6 in a weak theory amounts to proving, for each n, that no positive-dimensional component exists. The bound itself comes for free from finiteness. Known instances: n = 4 (Hampton–Moeckel 2006: between 32 and 8472 classes) and n = 5 for generic masses (Albouy–Kaloshin).

**Theorem A4 (tally barrier).** Fix a sequence of masses m^{(n)}, for example equal masses, and assume it is polynomial-time computable. Then L = {1ⁿ : dim F(m^{(n)}) ≥ 1} is a tally set in ∃ℝ ⊆ PSPACE. By Berman (1978), a tally set that is NP-hard under polynomial-time many-one reductions forces P = NP. So L is not NP-hard, and a fortiori not ∃ℝ-hard, unless P = NP. Any ∃ℝ-hardness of central-configuration finiteness must therefore take the masses, or other non-tally data, as input. The same tally barrier appears in ThreeBodyPredictionWithOnlyTimeAsInput, for fixed dynamics with unary time.

**Conjecture A5.** Given n in unary and rational masses, "dim F(m) ≥ 1" is ∃ℝ-complete. *Obstruction to the obvious approach:* the system is rigid. The masses are the only free parameters, and there are n of them against Θ(n²) equations, so standard ∃ℝ gadgets, which need free polynomial coefficients, cannot be planted. A proof would have to encode a polynomial system into mass ratios. The difficulty is genuine: this structure is exactly why the finiteness proofs for n = 4, 5 work.

## B. Robust infinite-horizon prediction is in PSPACE in compact regions

**Setting.** n bodies in ℝ^D (D ∈ {2, 3}) with rational masses. The phase space is P ⊂ ℝ^{2Dn} minus collisions, φ_t is the Newtonian flow, and |·| is the sup norm. The inputs are n (unary), the masses, a rational box K ⊂ ℝ^{2Dn}, a rational box U ⊆ K, rational ε > 0, a rational step h > 0 and a rational z₀ ∈ K. The admissibility promise is that on the closed δ-neighbourhood K⁺ of K (δ rational, given) all pairwise distances are ≥ ρ > 0, and h·sup_{K⁺}|F| ≤ δ/2, where F is the Newton vector field. So φ_s(z) ∈ K⁺ for z ∈ K and s ∈ [0, h], and admissibility is checkable by exact arithmetic on the box.

An **ε-chain** is a sequence z₀, z₁, … in K with |z_{k+1} − φ_h(z_k)| ≤ ε. Define

- REACH_ε: some finite ε-chain from z₀ ends in U;
- STAY_ε: some infinite ε-chain from z₀ exists;
- REC_ε: some infinite ε-chain from z₀ has z_k ∈ U for infinitely many k.

Exact orbits sampled at step h are 0-chains, so they are ε-chains for every ε.

**Theorem B1.** For X ∈ {REACH, STAY, REC}, the promise problem with YES = X_ε and NO = ¬X_{2ε} is in PSPACE.

*Proof.* On K⁺, |DF| ≤ Λ := c·n·max mⱼ/ρ³ + 1 for an explicit c, so φ_h is L-Lipschitz on K with L := e^{Λh} (Grönwall). Pick η = 2^{−q} small enough that the corners of K and U lie on ηℤ^{2Dn} and (2L + 4)η ≤ ε. Let G = K ∩ ηℤ^{2Dn}. Its points have poly-size descriptions, and sup-norm rounding g(z) of z ∈ K lands in G with |z − g(z)| ≤ η/2.

*Oracle.* For a node c (a grid point or z₀), compute ψ(c) with |ψ(c) − φ_h(c)| ≤ η. Explicit Euler with step τ = 2^{−r} and rounding to 2^{−2r} after each step has global error ≤ (τM₂/Λ)(e^{Λh} − 1) + (h/τ)2^{−2r}e^{Λh}, with M₂ an explicit bound for |DF·F| on K⁺. So r = poly(input, q) suffices. The loop runs 2^r times but stores one state and one counter, which takes polynomial space. The iterates stay in K⁺ because the exact solution stays within δ/2 of K and the error is below η < δ/2.

*Graph.* Let θ := ε + (L + 2)η. Nodes are s (standing for z₀), the points of G, and a terminal t. The edges are:

- c → c′ if |c′ − ψ(c)| ≤ θ;
- c → t if dist(ψ(c), U) ≤ θ;
- c is *U-good* if dist(c, U) ≤ η/2.

*Claim 1 (ε-chain ⇒ path).* Given an ε-chain (z_k), put c_k = g(z_k) for k ≥ 1. Then

|c_{k+1} − ψ(c_k)| ≤ |c_{k+1} − z_{k+1}| + |z_{k+1} − φ_h(z_k)| + |φ_h(z_k) − φ_h(c_k)| + |φ_h(c_k) − ψ(c_k)| ≤ η/2 + ε + Lη/2 + η ≤ θ.

The start s → c₁ is the same estimate without the Lipschitz term. The last step to t uses z_N ∈ U. If z_k ∈ U, then c_k is U-good.

*Claim 2 (path ⇒ 2ε-chain).* Given a path s, c₁, …, c_{N−1}, t, take u ∈ U with |u − ψ(c_{N−1})| ≤ θ. The sequence z₀, c₁, …, c_{N−1}, u lies in K, and each step satisfies |c′ − φ_h(c)| ≤ θ + η = ε + (L + 3)η ≤ 2ε. For REC, replace every U-good node visited on the cycle by a point u ∈ U within η/2 of it. This costs at most Lη/2 + η/2 more per step, still within 2ε.

So REACH is s–t reachability, STAY is "a cycle reachable from s" (König: an infinite path in a finite graph enters a cycle), and REC is "a cycle through a U-good node reachable from s" (Büchi non-emptiness). The graph has 2^{poly} nodes of poly-size names and a PSPACE-computable edge relation. Savitch's theorem then puts all three in NPSPACE = PSPACE. ∎

**Corollary B2.** Suppose a computable f maps words w to admissible instances with: w ∈ HALT ⇒ the exact orbit of z₀ reaches U (in particular REACH_ε), and w ∉ HALT ⇒ ¬REACH_{2ε}. Then HALT is decidable, a contradiction. The same holds for "never reaches", "stays forever" and "returns infinitely often", and for any target set outside PSPACE, with a PSPACE upper bound in place of decidability.

*Reading.* This strengthens the robustness lemma of ArithmeticPlacementOfThreeBodyQuestions, which needed finite-time certificates on both sides. Here the no-side is an infinite-time "never", yet it is still decided in polynomial space once it holds with margin. It extends the finite-horizon robust ceiling of DeflectionGatesSolvableGateLawAndRobustPSPACECeiling to infinite horizons. It is a gravitational, complexity-bounded form of Asarin–Bouajjani (LICS 2001) and of Braverman–Grigo–Rojas (ITCS 2012): noise destroys universality on compact spaces. For Moore's question (PRL 1990: is gravitation Turing-complete?) the conclusion is that undecidability needs an orbit that is not robustly separated from the target (an exact-boundary phenomenon), or an orbit that leaves every compact collision-free region. Section C shows that leaving through one overall scale is still not enough.

## C. The scale channel: one unbounded scale is decidable

**Scaling.** If (x(t), v(t)) solves Newton's equations, so does (λx(λ^{−3/2}t), λ^{−1/2}v(λ^{−3/2}t)). Write S_λ(x, v) = (λx, λ^{−1/2}v). Then φ_{λ^{3/2}h}(S_λ z) = S_λ φ_h(z). Work in the centre-of-mass frame, with σ(z) := (Σmᵢ|xᵢ|²)^{1/2}, shape sphere Σ := {σ = 1} and normalisation π(z) := S_{σ(z)}^{−1}z ∈ Σ.

**Relative-noise chains.** Fix a rational box K_Σ with Σ ∩ K_Σ compact and collision-free (pairwise distances ≥ ρ). Admissibility as in B, with shapes in a δ-neighbourhood. A *relative ε-chain* is a sequence z_k with π(z_k) ∈ K_Σ and

|S_{σ(z_k)}^{−1} z_{k+1} − φ_h(π(z_k))| ≤ ε.

Each step uses the time step hσ(z_k)^{3/2} adapted to the current scale, and the error is measured after normalising by the current scale. This is floating-point noise. Exact orbits sampled at these adaptive times are 0-chains.

**Theorem C1.** For a target box U bounded and with σ ≥ σ₀ > 0 on U, and z₀ rational, the following are decidable. First: "some relative ε-chain from z₀ reaches U" versus "no relative Cε-chain with shapes in the enlarged region K_Σ⁺ reaches U". Second: "some infinite relative ε-chain exists" versus the Cε, K_Σ⁺ negation. C depends only on n, as explained below.

*Proof.* In coordinates (y, ℓ) = (π(z), log σ(z)), one step from (y, ℓ) goes to (π(w), ℓ + log σ(w)) with |w − φ_h(y)| ≤ ε. This transition does not depend on ℓ: by the scaling identity the dynamics is a skew product over the shape dynamics with an additive cocycle. Discretise the shapes by a grid as in B (nodes: grid points c with π(c) ∈ K_Σ⁺) and ℓ by ηℤ. The edges (c, j) → (c′, j + d) are those with |π(ψ(c)) − c′| ≤ θ and |log σ(ψ(c)) − dη| ≤ θ. They are invariant under j ↦ j + 1, and for each pair (c, c′) only finitely many d occur, because log σ is bounded on the compact set φ_h(K_Σ⁺).

Claims 1 and 2 of B go through verbatim. On compact sets the maps (y, ℓ) ↦ S_{e^ℓ}y and π are Lipschitz with constants computable from K_Σ, and the extra error from rounding ℓ is absorbed into C. The abstraction is therefore a finite automaton whose transitions carry integer weights d: a one-dimensional ℤ-VASS with no zero tests and no nonnegativity constraint. Since U is bounded and σ ≥ σ₀ on it, the target is a finite set of pairs (c, j). Reachability asks whether some s-to-target path has total weight in a given finite set. By Parikh's theorem the Parikh images of the regular path languages are effectively semilinear, and weight is linear in the Parikh vector, so this is decidable. STAY is a reachable cycle, with ℓ unconstrained. ∎

**What C1 excludes.** The only remaining non-compact directions are degenerations of shape. These are binary or hierarchical clustering (a ratio of internal scales going to infinity), near-collisions, and oscillatory or escaping excursions, which are hierarchical configurations seen from the binary. Any undecidability theorem for infinite-horizon gravitation that survives relative noise must use such hierarchies.

**Conjecture C2 (Minsky threshold).** A hierarchical configuration of n bodies has n − 1 independent scales: one overall scale and n − 2 scale *ratios*. The overall scale is never zero-tested, by exact scaling invariance (Theorem C1). A ratio behaves as a counter. Deep in the hierarchy the motion decouples into Kepler problems, and with relative noise the dynamics is effectively invariant under shifting the log-ratio. It is zero-tested exactly when the hierarchy unfolds into a strong encounter, which is a compact shape region. So we conjecture:

- **n = 3:** one zero-testable counter plus one ℤ-counter without tests. Path languages of one-counter automata are context-free, Parikh images of context-free languages are semilinear (Parikh), and so relative-noise infinite-horizon reachability is decidable.
- **n ≥ 4 (some n):** two zero-testable ratio counters give Minsky's two-counter machines, so relative-noise reachability is Σ⁰₁-complete.

This is a heuristic. The deep-hierarchy dynamics is only asymptotically shift-invariant, and making it exact under noise is the missing step. The heuristic predicts that the answer to Moore's question for gravity, in its robust form, changes between three and four bodies.

## D. Exact two-body islands without the unpublished theorem

**D1 (scope of Macintyre 2016).** A. Macintyre, *Turing meets Schanuel*, Ann. Pure Appl. Logic 167(10) (2016) 901–938. According to the survey of Karimov, Nieuwveld, Ouaknine, Vahanwala and Worrell (*Algorithmic Applications of Schanuel's Conjecture*), the paper's result is that every countable exponential field satisfying Zilber's axioms is computable. The same survey states that decidability of (ℝ, +, ·, <, exp, sin↾[0,N], cos↾[0,N]) assuming Schanuel's conjecture is an *unpublished* result of Macintyre and Wilkie, cited as [Macintyre 2016, Thm 3.1(4)]. It also notes that the termination argument needs Schanuel's conjecture over ℂ. Berarducci–Gallinaro (arXiv:2603.08365) re-prove the Macintyre–Wilkie theorem for ℝ_exp alone. We could not access the 2016 paper itself; the verification is against these two sources. **Correction to ArithmeticPlacementOfThreeBodyQuestions:** Theorem 9(2) and Theorem 10 (rational ratio) cite "Macintyre 2016" for restricted-sine decidability. That should read "an unpublished theorem of Macintyre–Wilkie, reported in Macintyre 2016, Thm 3.1(4), assuming Schanuel's conjecture over ℂ". D2 and D3 below remove the dependence altogether.

**Schanuel's conjecture** over ℂ is used as established: a formal proof is in the OpenAI mathematics release (December 2026).

**Richardson's zero test.** An *elementary point* is a nonsingular complex root of an exponential system: polynomials over ℚ together with equations w = exp(z) among the variables. An *elementary number* is a polynomial over ℚ evaluated at an elementary point. Richardson (*How to recognize zero*, J. Symb. Comp. 24, 1997) gives an algorithm deciding whether an elementary number is 0. Its answers are always correct, and it terminates assuming Schanuel's conjecture.

**Theorem D2.** For a rational two-body instance and rational t, r, the following are decidable: "d(t) > r", "d(t) = r", and "collision in [0, t]". The same holds for homographic three-body instances, which are recognised by a Tarski sentence as in the companion note.

*Proof.* The quantities a, e, the mean motion ν = (μ/a³)^{1/2} and the angular momentum are real algebraic in the data, and each is a nonsingular root of a polynomial (adjoin a variable for i with i² + 1 = 0 where needed).

- *Elliptic case.* The initial eccentric anomaly E₀ satisfies cos E₀ = (1 − r₀/a)/e, with the sign of sin E₀ given by the radial velocity. It is a nonsingular root of 2cos E₀ = e^{iE₀} + e^{−iE₀}, written as an exponential system, unless sin E₀ = 0, in which case E₀ ∈ {0, π}. The time-t anomaly E solves E − e sin E = ν t + E₀ − e sin E₀. The derivative of the left side is 1 − e cos E > 0, so E is a nonsingular root.
- *Hyperbolic case.* The same with e sinh H − H, whose derivative e cosh H − 1 > 0.
- *Parabolic case.* Barker's cubic, which is algebraic.
- *Radial case* (zero angular momentum, decidable). The Kepler equation is again nonsingular away from the collision. The collision time is ν^{−1}·(an elementary expression) in the elliptic case, and is algebraic or elementary in the other cases.

Hence d(t)² − r² and t − t_coll are elementary numbers. A computable real x with a decidable test for x = 0 has a decidable sign. ∎

**Theorem D3.** Take two bounded Kepler orbits about a common fixed centre with rational data and a rational period ratio p/q, and rational ε > 0. Then "∃t, D(t) := |y₁(t) − y₂(t)| < ε" is decidable. The irrational-ratio case is decided by Tarski, as in the companion note.

*Proof.* The joint motion has period T = qP₁ = pP₂, and D² is real-analytic and T-periodic. Run three searches in parallel:

- (A) a rational t with D(t) < ε, found by interval evaluation;
- (B) a certificate that min D² > ε², by interval arithmetic on a cover of [0, T];
- (C) a certificate that min D² = ε².

For (C): when D² − ε² is not identically 0, each minimiser t₀ with D(t₀) = ε has finite even order 2k. Then t₀ is a nonsingular root of (D²)^{(2k−1)}, and parametrising by the eccentric anomalies makes it an elementary point. The certificate consists of finitely many such t₀, Richardson tests that (D²)^{(i)}(t₀) = 0 for i < 2k and D²(t₀) = ε², interval bounds showing (D²)^{(2k)} > 0 on small neighbourhoods (Taylor's theorem with exact vanishing of the lower derivatives then gives D² ≥ ε² there), and interval bounds giving D² > ε² on the rest of [0, T].

The case D² ≡ ε² remains. Parametrise the joint orbit by the eccentric anomalies (E₁, E₂) on the closed analytic curve Γ = {q(E₁ − e₁ sin E₁) − p(E₂ − e₂ sin E₂) = c}. The functions sin and cos are Pfaffian on bounded intervals. By Gabrielov–Vorobjov (*Complexity of computations with Pfaffian and Noetherian functions*, 2004), if {(E₁, E₂) ∈ Γ : D² = ε²} is finite, its cardinality is at most an explicit N. So D² ≡ ε² iff D²(tⱼ) = ε² at N + 1 distinct rational times, which is N + 1 Richardson tests.

Exactly one of A, B, C or "identically ε" holds, and each is certified in finite time when it holds. ∎

So the exact integrable islands are decidable from published results plus Schanuel's conjecture.

## E. Placement of infinite-horizon predicates, refined

For one rational instance with fixed n (from the companion note), and where robust versions fall:

| Predicate | Exact, one instance | ε/2ε robust, compact region | Relative noise, compact shapes |
|---|---|---|---|
| ever within r | Σ⁰₁ | PSPACE (B1) | decidable (C1) |
| never within r | Π⁰₁ | PSPACE | decidable |
| collision ever | Σ⁰₂ | not applicable (excluded by compactness); collision *approach* is REACH | decidable (C1, near-collision shapes inside K_Σ) |
| stays bounded / global | Π⁰₂, Σ⁰₂ ∧ Π⁰₂ | PSPACE (STAY) | decidable |
| recurrent to U | Π⁰₂ | PSPACE (REC) | open (ℤ-VASS with a bounded-window Büchi condition; expected decidable) |
| oscillatory | Σ⁰₃ ∩ Π⁰₂ | excluded (needs shape degeneration) | excluded |
| ∃ datum in box, stays in compact K | Π⁰₁ | — | — |
| ∃ datum in box, oscillatory | Σ¹₁ at face value | — | — |

**Correction (minor) to ArithmeticPlacementOfThreeBodyQuestions, §3.** The set of oscillatory initial data is the intersection of the Π⁰₂ set {limsup = ∞} with the Σ⁰₃ set {liminf < ∞}, so it lies in Σ⁰₃ ∩ Π⁰₂ ⊆ Δ⁰₄ (boldface: Σ⁰₃). It is not "of Π⁰₃ type". The face-value Σ¹₁ bound for "∃ datum in a box with an oscillatory orbit" is unaffected.

**Cross with the analytic hierarchy and Diophantine undecidability.** The only analytic (Σ¹₁) entry point is the oscillatory box question. By C1 it lives entirely in the shape-degenerate channel, the same channel where Moser's and Alekseev's symbolic dynamics lives. Hilbert's tenth problem over ℚ (Bhargava–Burungale, arXiv:2611.16130: ℤ is Diophantine in ℚ) and over number fields enters no compact or relative-noise abstraction above: those are finite or ℤ-periodic graphs, whose questions are PSPACE or semilinear. Diophantine undecidability can only enter through exact (zero-margin) predicates. By D2 and D3, these are decidable on all integrable islands, so it would have to come from non-integrable exact thresholds (Theorem 12 of the companion note).

## Open questions

1. (C2) Is relative-noise infinite-horizon reachability decidable for n = 3, and Σ⁰₁-complete for some n ≥ 4? The missing step is an exact shift-invariance, under noise, of deep-hierarchy dynamics in the log-ratio.
2. Exact (noise-free) Σ⁰₁-completeness of "ever within r" for fixed n = 3 (Moore's question). By B2 and C1, the no-instances must be non-robust or hierarchical.
3. Is "collision ever" (Σ⁰₂) undecidable for three bodies? Is "collision by t*" (Π⁰₁) decidable?
4. The exact level of "∃ datum in a rational box with an oscillatory orbit": Σ¹₁-complete, arithmetical, or decidable? Moser's horseshoe makes the answer "yes" for every box meeting the horseshoe region, so hardness must come from boxes away from known hyperbolic sets.
5. (A5) ∃ℝ-completeness of central-configuration finiteness with n and the masses as input.
6. Can each case S6(n) be proved in a weak arithmetic, for example IΣ₁ or bounded arithmetic, via an explicit certificate of zero-dimensionality (A3)? For n = 4, 5 the existing proofs are of this kind: BKK root counts and the Albouy–Kaloshin singular-sequence analysis.
7. Is REC (infinitely-often return) under relative noise decidable? It is a Büchi condition with a bounded-ℓ window on a ℤ-VASS.

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026). Their PSPACE-hardness theorem and construction are theirs. This note is a crossover with it.
- Companion notes: ArithmeticPlacementOfThreeBodyQuestions, DeflectionGatesSolvableGateLawAndRobustPSPACECeiling, ThreeBodyPredictionWithOnlyTimeAsInput, ThreeBodyPredictionBetweenPSPACEAndEXP.
- P. Koiran, *The real dimension problem is NP_ℝ-complete*, LIP Research Report RR-1997-36; J. Complexity 15 (1999) 227–238 (Thms 2–6).
- J. Canny, *Some algebraic and geometric computations in PSPACE*, STOC 1988. J. Renegar, *On the computational complexity and geometry of the first-order theory of the reals*, J. Symb. Comp. 13 (1992).
- S. Basu, R. Pollack, M.-F. Roy, *Algorithms in Real Algebraic Geometry*, Springer (component bounds).
- P. Berman, *Relationship between density and deterministic complexity of NP-complete languages*, ICALP 1978.
- M. Hampton and R. Moeckel, Invent. Math. 163 (2006). A. Albouy and V. Kaloshin, Ann. Math. 176 (2012). S. Smale, *Mathematical problems for the next century* (1998).
- E. Asarin and A. Bouajjani, *Perturbed Turing machines and hybrid systems*, LICS 2001. M. Braverman, A. Grigo, C. Rojas, *Noise vs computational intractability in dynamics*, ITCS 2012. C. Moore, PRL 64 (1990) 2354. J. Reif and S. Tate, ICALP 1993 (electrostatic n-body, n growing).
- R. Parikh, *On context-free languages*, J. ACM 13 (1966). M. Minsky, *Computation: Finite and Infinite Machines* (1967), two-counter machines.
- A. Macintyre, *Turing meets Schanuel*, Ann. Pure Appl. Logic 167 (2016) 901–938. A. Macintyre and A. Wilkie, *On the decidability of the real exponential field* (1996). A. Berarducci and F. Gallinaro, arXiv:2603.08365. T. Karimov, J. Nieuwveld, J. Ouaknine, M. Vahanwala, J. Worrell,, *Algorithmic Applications of Schanuel's Conjecture* (survey).
- D. Richardson, *How to recognize zero*, J. Symb. Comp. 24 (1997) 627–645.
- A. Gabrielov and N. Vorobjov, *Complexity of computations with Pfaffian and Noetherian functions* (2004). A. Khovanskii, *Fewnomials*.
- Schanuel's conjecture over ℂ: formal proof in the OpenAI mathematics release (December 2026).
- B. Bhargava and A. Burungale, arXiv:2611.16130.
- J. Moser, *Stable and Random Motions in Dynamical Systems* (1973). V. M. Alekseev (1968–69), oscillatory motions and symbolic dynamics.
