# Explicit Ceilings, a Linear-Size Continuous-to-Tensor Compiler, and the Decidability Phase Diagram

Status: Informal, for review.

## Summary

A circulated commentary claims that our three-body packages and D. Ganz's Hexagon results together turn open-ended existence questions into explicit, bounded searches, and that mathematics now has a "sharp phase diagram" locating the exact number of bodies, degree or dimension where decidability fails (it cites "n = 4 for unbounded gravity"). This note checks those claims and proves what can be proved. (1) **An explicit ceiling for Smale's sixth problem.** Using Milnor's bound instead of a component count of sign conditions, Smale's sixth problem is equivalent to the statement that every n-body mass vector has at most 4·7^{(n²+3n)/2} planar relative equilibria. The constant is explicit and the log n factor of the earlier bound (Cn)^{Cn²} disappears. Moulton's n!/2 collinear classes give the matching lower side, so the maximal count, if finite, has log₂ between n log₂ n − O(n) and 1.41 n² + O(n). (2) **A linear-size compiler.** Every existential sentence over the reals of length N compiles in polynomial time into a 0/1 tensor of format O(N) × O(N) × O(N) with O(N) nonzero entries. Its complex and real border ranks equal an integer r, and its real rank is r if the sentence is true and r + 1 otherwise. The tensor gadget is Ganz's "four entries per slice" theorem (Hexagon 2612.03193); we supply the front end from ordered existential sentences and the instantiations. Consequences: Smale's sixth problem is equivalent to "real rank exceeds border rank" for one explicit polynomial-time family of binary tensors; for every field K, binary-tensor rank over K is polynomial-time equivalent to Hilbert's tenth problem over K with integer coefficients, so "rank equals border rank" is Σ⁰₁-complete over ℚ and over every number field; and Smale's sixth problem is equivalent to a statement about the rational rank of *one* explicit binary tensor. (3) **A proved cliff in the number of bodies.** The Doron-Arad–Mossel prediction problem is in polynomial time for two bodies and PSPACE-hard for three. The cliff at n = 3 is strict if and only if P ≠ PSPACE. (4) **Symmetry channels.** For any system with a free, cocompact, discrete symmetry group Γ that commutes with the dynamics and preserves the noise metric, robust reachability reduces to rational subset membership in Γ. For Γ = ℤᵏ it is decidable (in NEXP for succinct instances), whatever k is, and "stay forever" is decidable for every Γ. So no number of *exact* scaling symmetries can produce undecidability under compatible noise; the conjectured four-body threshold has to come from approximate symmetries broken at close encounters. (5) **Verdicts on the commentary.** The "n = 4 for unbounded gravity" cliff is a conjecture (it reads "Σ⁰₁-complete for *some* n ≥ 4" and rests on a heuristic). The "explicit ceiling" does not turn Smale's sixth problem into a finite search. Hexagon 2612.03193 is not the border-rank hardness paper (that is Hexagon 2612.02001). Most cliffs in the diagram are intervals, not points.

## Results

| # | Result | Status |
|---|--------|--------|
| 1 | Smale's sixth problem ⇔ for all n ≥ 2 and all m ∈ ℝⁿ_{>0}, #RE(m) ≤ 4·7^{(n²+3n)/2}. For finite counts, log₂ max_m #RE(m) ∈ [log₂(n!/2), 1.41 n² + 4.22 n + 2]. | PROVED MODULO Milnor (1964), Moulton (1910) |
| 2 | Compiler: an ∃ℝ sentence of length N gives, in polynomial time, a binary tensor T of format O(N)³ with O(N) ones and an integer r, with real and complex border rank r, real rank r if the sentence is true and r + 1 otherwise. | PROVED MODULO Ganz, Hexagon 2612.03193, Thm "Four entries per slice" |
| 2a | There is a polynomial-time family of binary tensors Tₙ (border rank rₙ) with: Smale's sixth problem ⇔ rank_ℝ(Tₙ) = rₙ + 1 for every n. A rational mass vector version holds per instance. | PROVED MODULO 2 and Koiran (1999) |
| 2b | For every field K, RANK_K (binary T, integer r: is rank_K T ≤ r?) ≡ᵖₘ H10_ℤ(K) (integer-coefficient systems over K). Over ℚ and over every number field, "rank_K T = border rank of T" is Σ⁰₁-complete for binary tensors. Field axis table in §2. | PROVED MODULO Shitov (2016), Ganz 2612.03193, Bhargava–Burungale, Alpöge et al. |
| 2c | One explicit binary tensor T* and integer r* with: Smale's sixth problem ⇔ rank_ℚ(T*) = r* + 1 (border rank r*). The same holds for any Π⁰₁ sentence. | PROVED MODULO MRDP, Bhargava–Burungale 2611.16130, Ganz |
| 2d | Witness size: if the sentence is true, there is a length-r real decomposition of T with entries in a real algebraic field of degree 2^{O(N)}. | PROVED MODULO Basu–Pollack–Roy |
| 3 | Two-body Doron-Arad–Mossel prediction (2^{\|I\|^δ}-approximate distance at binary time) is in FP; three-body is PSPACE-hard (Doron-Arad–Mossel). Exact infinite-horizon "ever within r" is decidable for two bodies. | PROVED (two-body part); three-body part cited |
| 4 | Symmetry channel theorem: robust reachability ≤ rational subset membership in the symmetry lattice Γ; decidable for Γ virtually abelian, in NEXP for Γ = ℤᵏ (k arbitrary); "stay forever" decidable for every Γ. Recovers and extends the scale-channel theorem C1 of RobustInfiniteHorizonGravityAndSmaleSixthComplexity. | PROVED MODULO Haase–Halfon (2014), Grunschlag (1999) |
| 5 | "n = 4 for unbounded gravity": no such theorem exists. What exists is Conjecture C2 (relative noise: decidable for n = 3, Σ⁰₁-complete for *some* n ≥ 4), heuristic. By 4, a proof must use approximate, broken symmetries. | VERDICT: CONJECTURE, overstated in the commentary |
| 6 | Phase diagram: bodies, horizon, precision, degree, unknowns, point-degree, dimension, field, rank, symmetry. Every cell labelled PROVED, CITED or OPEN (§5). | Bookkeeping, sources per cell |

---

## 1. An explicit ceiling for Smale's sixth problem

**Setting** (as in RobustInfiniteHorizonGravityAndSmaleSixthComplexity, §A). Fix masses m ∈ ℝⁿ_{>0}. The slice F(m) ⊂ ℝᵏ has variables x ∈ ℝ^{2n}, ρᵢⱼ (i < j) and λ, so

k = 2n + n(n−1)/2 + 1 = (n+1)(n+2)/2.

Its defining conditions are:

- equations E: Σ mᵢxᵢ = 0; Σ mᵢ|xᵢ|² = 1; (x₁ − x₂)·e₂ = 0; ρᵢⱼ²|xᵢ − xⱼ|² = 1 for i < j; λxᵢ = Σ_{j≠i} mⱼ(xⱼ − xᵢ)ρᵢⱼ³ for each i;
- open conditions O: ρᵢⱼ > 0 and (x₁ − x₂)·e₁ > 0.

Every planar relative equilibrium (a central configuration modulo translation, rotation and scaling, reflections not identified) has exactly one representative in F(m) = Z(m) ∩ O, where Z(m) ⊂ ℝᵏ is the real algebraic set of E. Every polynomial in E has degree at most 4.

**Theorem 1.** For all n ≥ 2 and all m ∈ ℝⁿ_{>0}: if F(m) is finite then #RE(m) = |F(m)| ≤ 4·7^{k−1} = 4·7^{(n²+3n)/2}. Hence Smale's sixth problem holds if and only if #RE(m) ≤ 4·7^{(n²+3n)/2} for all n and all positive m.

*Proof.* Suppose F(m) is finite and p ∈ F(m). Since F(m) is finite there is an open ball B ∋ p with B ∩ F(m) = {p}. Shrink B so that B ⊆ O, which is possible because O is open. Then B ∩ Z(m) = B ∩ Z(m) ∩ O = {p}. So {p} is open and closed in Z(m), that is, a connected component of Z(m). Distinct points of F(m) are distinct components. Milnor (*On the Betti numbers of real varieties*, Proc. AMS 15, 1964, Thm 2) bounds the sum of the Betti numbers, and so the number b₀ of connected components, of a real algebraic set in ℝᵏ defined by polynomials of degree ≤ d by d(2d − 1)^{k−1}. With d = 4 this is 4·7^{k−1}, and k − 1 = (n² + 3n)/2. The equivalence follows: an infinite F(m) exceeds every finite bound. ∎

**Lower side.** For every m, Moulton (1910) gives exactly n!/2 collinear relative equilibria. So whenever all counts are finite, log₂ max_m #RE(m) ≥ log₂(n!/2) = n log₂ n − O(n), while Theorem 1 gives ≤ ((n² + 3n)/2)·log₂ 7 + 2 ≤ 1.41 n² + 4.22 n + 2.

**Comparison.** The earlier bound (Cn)^{Cn²} (from Basu–Pollack–Roy component counts of sign conditions, with an unspecified absolute C) becomes fully explicit and loses the log n in the exponent. The reason is that finiteness makes every point a component of the *algebraic* set, so inequalities never need to be counted. Complex Bézout cannot replace Milnor here: a real isolated point of Z(m) can lie on a positive-dimensional complex component (as 0 does on x² + y² = 0).

**What the ceiling does not do.** It does not turn Smale's sixth problem into a finite search. The problem stays ∀n Q(n), with each Q(n) a co-∃ℝ instance. The bound only changes the form of Q(n): "no mass vector has more than B(n) relative equilibria". The commentary's reading, that the bound turns a qualitative question into "a concrete, bounded search space", is wrong for the full problem. It is right only for a fixed n and a fixed rational mass vector, where counting was already decidable (ArithmeticPlacementOfThreeBodyQuestions, item 2).

## 2. A linear-size compiler from ∃ℝ to binary tensors

**Input language.** An ∃ℝ sentence is ∃x ∈ ℝᵖ φ(x), where φ is a Boolean combination of atoms P(x) ⋈ 0 with ⋈ ∈ {=, ≠, <, ≤, >, ≥}, and the P are integer polynomials written as division-free circuits with binary integer constants. N is the total length.

**Step 1 (to one equation, linear size).** Push negations to the atoms, flipping comparisons. Replace each atom by an equation with one fresh variable z:

P = 0 ↦ P = 0; P ≠ 0 ↦ Pz − 1 = 0; P > 0 ↦ Pz² − 1 = 0; P ≥ 0 ↦ P − z² = 0; P < 0 and P ≤ 0 symmetrically.

Each replacement is exact: the atom holds at x if and only if some z solves its equation. Give every subformula ψ a wire w_ψ: an atom's wire is its equation's left side, w_{ψ∨χ} = w_ψ·w_χ and w_{ψ∧χ} = w_ψ² + w_χ². By induction on ψ, ψ holds at x if and only if some assignment to the fresh variables below ψ gives w_ψ = 0. For ∨, the fresh variables of the false branch are free and do not matter, because w_ψ·w_χ = 0 as soon as one factor vanishes. Over ℝ, w_ψ² + w_χ² = 0 if and only if both vanish. The result is one equation w_root = 0, given by a division-free circuit with L = O(N) gates, where constants are built by doubling and binary exponents by squaring.

**Step 2 (the tensor gadget).** Ganz (Hexagon 2612.03193, Theorem "Four entries per slice") constructs from a division-free circuit of normalised size L, in polynomial time, a binary tensor T ∈ K^a ⊗ K^{b} ⊗ K^c and an integer r, with: every slice in the third direction has at most four ones; complex (geometric) border rank and real Euclidean border rank are r, with a degeneration of length r over the prime field; and *over every field K*, rank_K T = r if the system has a K-solution and r + 1 otherwise. In the construction each wire and each gate uses O(1) groups of O(1) basis vectors and O(1) pairs (gᵢ, hᵢ), so a, b, c and the number of ones are O(L).

**Theorem 2.** From an ∃ℝ sentence of length N one computes in polynomial time a binary tensor T of format O(N) × O(N) × O(N) with O(N) ones and an integer r such that the real and complex border ranks are r and rank_ℝ T = r if the sentence is true, r + 1 if false.

*Proof.* Step 1 then Step 2 with K = ℝ. ∎

The equivalence "tensor rank ↔ polynomial systems over K" is Shitov's (*How hard is the tensor rank?*, arXiv:1611.01559). ∃ℝ-completeness of real tensor rank is Schaefer–Štefankovič (*The complexity of tensor rank*, 2016). Theorem 2 adds the linear size from ordered sentences, the 0/1 entries, and the frozen border rank. The border rank never depends on the sentence, so the only bit of information the compiler moves is the gap between rank and border rank.

**Corollary 2a (Smale's sixth problem as a rank gap).** Let Φₙ be Koiran's poly(n)-size existential sentence (RobustInfiniteHorizonGravityAndSmaleSixthComplexity, A1) saying that some positive mass vector has infinitely many n-body relative equilibria. Apply Theorem 2 to get Tₙ, rₙ. Then Smale's sixth problem holds if and only if rank_ℝ(Tₙ) = rₙ + 1 = (border rank of Tₙ) + 1 for every n. A counterexample at n is exactly a length-rₙ real decomposition of Tₙ, and from it a solution of Φₙ is recovered by linear algebra (Ganz, op. cit., item 3). With rational masses as input (sentence A2), the same gives a tensor T_{n,m} for each instance. *Status:* PROVED MODULO Theorem 2 and Koiran (*The real dimension problem is NP_ℝ-complete*, J. Complexity 15, 1999). The size is poly(n); its exponent is that of Koiran's construction, which we have not made explicit.

**Corollary 2b (the field axis of tensor rank).** For a field K let H10_ℤ(K) be solvability over K of finite systems of polynomial equations with integer coefficients, and RANK_K the problem "given binary T and r, is rank_K T ≤ r?". Then RANK_K ≡ᵖₘ H10_ℤ(K).

*Proof.* (≤) rank_K T ≤ r says that ∃ uᵢ, vᵢ, wᵢ (i ≤ r) with Σ uᵢ ⊗ vᵢ ⊗ wᵢ = T: abc cubic equations with 0/1 constants. (≥) Step 2: a system S has a K-solution iff rank_K T_S ≤ r_S. ∎

Consequences, cell by cell:

| Field K | binary tensor rank over K | source of the H10 side |
|---|---|---|
| finite 𝔽_q | NP-complete | Håstad (1990), tensor rank over finite fields |
| ℝ | ∃ℝ-complete, in PSPACE | Schaefer–Štefankovič; Canny |
| ℂ (any algebraically closed field of characteristic 0) | ≡ Hilbert's Nullstellensatz problem: NP-hard, in PSPACE, in AM under GRH | Koiran (1996) |
| ℚ_p | decidable | Ax–Kochen, Ershov (existential theory of ℚ_p) |
| ℚ | Σ⁰₁-complete | Bhargava–Burungale (arXiv:2611.16130: ℤ is Diophantine in ℚ) |
| every number field K | Σ⁰₁-complete | Alpöge et al. (Dec 2026) with Bhargava–Burungale (2612.08971): ℤ is Diophantine in K; see the remark below |
| ℂ(t), ℚ^ab | OPEN (equivalent to the coefficient-free H10, open) | — |

*Remark (coefficients).* A Diophantine definition of ℤ in a number field K = ℚ(α) may use parameters from K. Write them as rational polynomials in α, clear denominators, and replace α by a new unknown α′ with f(α′) = 0 (f the minimal polynomial). Any root α′ ∈ K of f gives an embedding K → K, which is an automorphism because the degrees agree. It fixes ℤ, so the formula with α′ still defines ℤ. Hence H10_ℤ(K) is Σ⁰₁-complete, not just H10(K) with parameters.

So **"rank equals border rank" is Σ⁰₁-complete for binary tensors over ℚ and over every number field**, while over ℂ and ℝ it is decidable. In Ganz's family the border rank is known in advance, so the undecidability sits entirely in the rank–border-rank gap of one bit. The rational case for a one-parameter family in a fixed format is already in our stock (FixedFormatRationalTensorRankIsUndecidable). The binary, frozen-border-rank, every-number-field form is the addition here.

**Corollary 2c (one tensor).** Smale's sixth problem is Π⁰₁ (ArithmeticPlacementOfThreeBodyQuestions, item 1). By the MRDP theorem there is an explicit integer polynomial with no integer zero iff it holds. By Bhargava–Burungale, ℤ is Diophantine in ℚ, so there is an explicit system with no rational solution iff it holds. By Step 2 with K = ℚ there is one explicit binary tensor T* with border rank r* such that **Smale's sixth problem ⇔ rank_ℚ(T*) = r* + 1**. Nothing here is special to Smale's sixth problem: every Π⁰₁ sentence has such a tensor. Over ℝ no single tensor can do this (real rank is decidable), which is why Corollary 2a needs a family. The contrast measures exactly what the undecidability of H10(ℚ) adds.

**Corollary 2d (witness size).** If the sentence of Theorem 2 is true, the Step 1 system (O(N) variables, degree ≤ 2 after splitting into gates) has a real solution with coordinates in a real algebraic number field of degree 2^{O(N)} (Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, sample points of the realisation of a sign condition). Ganz's forward map turns a solution into a length-r decomposition with entries in the same field. So true instances have finite algebraic certificates of single-exponential degree. *Status:* PROVED MODULO BPR.

**Correction to the commentary.** Hexagon 2612.03193 is *Changing the Domain of a Mathematical Problem*, a methods monograph containing the gate theorem used above. "Complex tensor border rank is NP-hard" is Hexagon 2612.02001, with constant-factor hardness in Hexagon 2612.02657 (both cited in 2612.03193). Neither 2612.03193 nor the abstract of 2612.00860 contains the claimed undecidability of smooth embedded rational curves on complex hypersurfaces. We did not locate that statement and do not use it.

## 3. A proved cliff in the number of bodies

The Doron-Arad–Mossel problem (arXiv:2612.22767, Def. "body", Thm "main"): given rational masses, planar initial data and rational t*, all in binary, with the promise that there is no collision on [0, t*], output a 2^{|I|^δ}-approximation of the distance between bodies 1 and 2 at time t*. For three bodies it is PSPACE-hard.

**Theorem 3.** For two bodies the problem is in FP, even with additive error 2^{−poly(|I|)}. Exact infinite-horizon "∃t ≥ 0 with d(t) < r" is decidable for two bodies.

*Proof.* Put r = x₁ − x₂ and μ = m₁ + m₂. Then r̈ = −μ r/|r|³ and d(t) = |r(t)|. The energy E = |v|²/2 − μ/|r₀| and the angular momentum c = r₀ × v₀ are real algebraic numbers of polynomial height. So are the semi-major axis a, the eccentricity e and the mean motion ν = (μ/|a|³)^{1/2} (for E ≠ 0). Each can be approximated to q bits in time poly(|I|, q).

- *Elliptic, c ≠ 0.* d(t) = a(1 − e cos E(t)), where E − e sin E = M₀ + νt. Here t* < 2^{|I|}, so M = M₀ + νt* mod 2π to q bits needs ν and π to q + |I| bits, which is polynomial. E is the unique root of a strictly increasing function (derivative 1 − e cos E ≥ 1 − e > 0), so bisection gives q bits in O(q) steps, each evaluating sin to q bits. The perihelion a(1 − e) is a nonzero algebraic number of polynomial height, so it is ≥ 2^{−poly(|I|)} by Liouville-type bounds. Then q = poly(|I|) bits of E give d(t*) to relative accuracy 2^{−poly}, far inside the factor 2^{|I|^δ}.
- *Hyperbolic.* Use e sinh H − H = ν(t − t_p). The derivative e cosh H − 1 ≥ e − 1 > 0 and |H| ≤ O(|I|), so the same argument works.
- *Parabolic.* Barker's equation is a cubic in tan(f/2), solved by Cardano to any precision.
- *Radial, c = 0.* The motion is on a line. The collision-free promise on [0, t*] leaves either an outgoing or turning arc, given by the degenerate Kepler equation (e = 1) with the same monotonicity, or an outgoing parabolic or hyperbolic arc with explicit elementary formulas.

For the infinite-horizon claim: if r₀·v₀ < 0 and the orbit is not radial, then inf_{t≥0} d(t) is the pericentre distance a(1 − e) (or the parabolic q = c²/(2μ)); otherwise for open orbits it is d(0); for elliptic orbits it is a(1 − e) in all cases. The radial case is a direct case split. All of these are comparisons between real algebraic numbers, decidable by Tarski. ∎

**Corollary.** For finite-horizon prediction in the Doron-Arad–Mossel sense, the number of bodies has a cliff at n = 3: polynomial time at n = 2, PSPACE-hard at n = 3. The cliff is strict if and only if P ≠ PSPACE, which is open. For n ≥ 3 with the separation promise the problem is in EXP (ThreeBodyPredictionBetweenPSPACEAndEXP). Membership in PSPACE is open for the exact promise. The robust version is PSPACE-complete (RobustThreeBodyPredictionIsPSPACEComplete, modulo the paper's tracking lemmas).

This is the only body-number cliff for gravity that is currently a theorem. It sits at three, not four, and it concerns finite-time prediction, not undecidability.

## 4. Symmetry channels: exact symmetries never create undecidability

**Setting.** M is a locally compact metric space with metric d. A finitely generated discrete group Γ acts on M by isometries, freely, properly and cocompactly: there is a compact K with Γ·K = M. f : M → M is Γ-equivariant (f(γz) = γf(z)) and L-Lipschitz. *Effectivity:* K carries computable η-nets G_η; f is computable on net points to any precision; for net points g, g′ and a rational θ, the finite set {γ : d(γg′, f(g)) ≤ θ} (finite by properness) is computable as a list of words in Γ's generators. An ε-chain is z₀, z₁, … in M with d(z_{j+1}, f(z_j)) ≤ ε. The target U ⊂ M is compact and z₀ is a computable point.

**Theorem 4.**
(a) The promise problem "some ε-chain from z₀ reaches U" versus "no 2ε-chain from z₀ reaches U" many-one reduces to finitely many instances of rational subset membership in Γ: given a finite automaton with edges labelled by elements of Γ and a γ ∈ Γ, does some accepted path have product γ?
(b) "Some infinite ε-chain exists" versus "no infinite 2ε-chain exists" is decidable for every Γ.
(c) For Γ virtually abelian, (a) is decidable. For Γ = ℤᵏ with the automaton given succinctly (2^{poly} states, polynomial-space edge relation), (a) is in NEXP for every k, including k part of the input.

*Proof.* Pick η with (2L + 4)η ≤ ε and let G = G_η ⊂ K. Each z ∈ M is z = γk with k ∈ K; write ĝ(z) = (g, γ) with g the net point nearest to k, so d(z, γg) ≤ η/2 because Γ acts by isometries. Let ψ(g) be an η-approximation of f(g) and θ := ε + (L + 2)η. Build the automaton A with states G ∪ {s}. For states g, g′ ∈ G it has an edge g → g′ labelled γ″ whenever d(γ″g′, ψ(g)) ≤ θ. The start edges s → g labelled γ use z₀ in place of g. By equivariance and invariance of d, an edge (g, γ) → (g′, γγ″) of the infinite graph G × Γ exists iff g → g′ labelled γ″ is an edge of A. So the infinite graph is the "Cayley unfolding" of A.

The two claims from B1 of RobustInfiniteHorizonGravityAndSmaleSixthComplexity carry over word for word, because every estimate there is a sum of η-terms, ε and Lipschitz terms, and each is Γ-invariant. An ε-chain gives a path through ĝ(z_j), and the final point lies within η/2 of a state (g, γ) with γg ∈ U^{η}. Conversely, a path gives a 2ε-chain z₀, γ₁g₁, γ₂g₂, …, ending at a point of U after one last correction of size ≤ η. U is compact and the action is proper, so the set of pairs (g, γ) with d(γg, U) ≤ η is finite and computable. Reachability therefore asks whether, for one of finitely many (g_t, γ_t), the rational subset of Γ read by A from s to g_t contains γ_t. This is (a).

(b) An infinite path in G × Γ projects to an infinite path in the finite automaton A. Conversely, every infinite path in A lifts, because labels multiply freely and no constraint is placed on Γ. By König's lemma an infinite path exists iff A has a cycle reachable from s. That is a property of a finite graph, decidable, and in PSPACE when A is succinct.

(c) For f.g. abelian Γ, rational subsets are effectively semilinear (Eilenberg–Schützenberger) and membership is decidable. Grunschlag (PhD thesis, Berkeley 1999) shows that decidability of rational subset membership passes to finite-index overgroups, which gives virtually abelian Γ. For Γ = ℤᵏ, membership is reachability in a ℤ-VASS: integer counters with no zero tests and no nonnegativity constraint. Haase and Halfon (*Integer vector addition systems with states*, RP 2014) prove this NP-complete in the size of the automaton, with k part of the input. A succinct automaton has exponential size and a PSPACE edge relation, so a nondeterministic exponential-time machine guesses the certificate and checks edges in polynomial space. ∎

**Gravity.** The noncompact symmetries of the n-body problem in the centre-of-mass frame are the scalings S_λ(x, v) = (λx, λ^{−1/2}v), acting on the adaptive-time map z ↦ φ_{hσ(z)^{3/2}}(z). This map is equivariant because σ(S_λz) = λσ(z) and φ_{λ^{3/2}s}∘S_λ = S_λ∘φ_s. Relative noise is S_λ-invariant by construction. Restricted to the lattice {S_{e^{jη}} : j ∈ ℤ} ≅ ℤ acting on the region of shapes in K_Σ, Theorem 4 with Γ = ℤ is the scale-channel theorem C1, now with an explicit NEXP bound. Rotations are compact and translations and boosts are removed by the centre-of-mass frame, so the scalings are the *only* exact noncompact symmetries. Theorem 4(c) says more: if the deep-hierarchy regime had *exact* symmetries, say (ℝ_{>0})^{n−1} acting on n − 1 decoupled Kepler pairs at independent scales, the abstraction would be a ℤ^{n−1}-VASS and robust reachability would *still* be decidable, for every n.

**Consequence for the four-body conjecture.** Conjecture C2 needs Minsky counters, which are counters *with zero tests*. Theorem 4 shows that the counters supplied by exact symmetries never carry zero tests. So any proof of C2 must come from symmetries that are only approximate and that break at strong encounters. Those encounters are the zero tests. This is a necessary condition, proved; the conjecture itself stays open.

**Non-abelian Γ.** Theorem 4(a) applies to any symmetry lattice: Heisenberg-type lattices for systems with nilpotent symmetry, free groups for hyperbolic surface dynamics. Rational subset membership is decidable for free groups (Benois 1969) and undecidable for F₂ × F₂ (Mihailova). We do not know whether a robust system with symmetry lattice F₂ × F₂ attains this undecidability. Theorem 4 gives only the upper bound.

## 5. The phase diagram

Each row is one parameter. "Cliff" is the first value where the answer is known to change. Statuses: PROVED here, CITED (with source), OPEN.

**Gravity and dynamics**

| Parameter | Below the cliff | At/above the cliff | Gap | Status |
|---|---|---|---|---|
| bodies n, finite-time gap prediction | n = 2: FP (Thm 3) | n = 3: PSPACE-hard (Doron-Arad–Mossel) | none in n; strictness ⇔ P ≠ PSPACE | PROVED / CITED |
| bodies n, exact infinite horizon, one instance | n = 2: decidable (Thm 3) | n ≥ 3: placed at Σ⁰₁ … Σ⁰₃ ∩ Π⁰₂ (stock), no lower bound | Moore's question | OPEN for every n ≥ 3 |
| bodies n, robust (ε/2ε) infinite horizon, compact region | — | PSPACE for every n | no cliff | PROVED (stock B1) |
| bodies n, relative noise, compact shapes, unbounded scale | decidable for every n (Thm 4, Γ = ℤ) | — | no cliff | PROVED |
| bodies n, relative noise, degenerate shapes | conj. decidable at n = 3 | conj. Σ⁰₁-complete for *some* n ≥ 4 | entire question | OPEN (C2); Thm 4 gives a necessary condition |
| number k of exact abelian symmetries | decidable for every k | — | no cliff | PROVED (Thm 4) |
| linearised monodromy group | solvable: in CH | non-solvable: PSPACE-complete | strict iff CH ≠ PSPACE | CITED (LinearGroupGateDichotomyForThreeBodyDeflections) |
| Smale 6, bodies n | n = 3 (Euler–Lagrange), n = 4 (Hampton–Moeckel), n = 5 generic (Albouy–Kaloshin) | n ≥ 6 | open | CITED; each n co-∃ℝ (stock), ceiling 4·7^{(n²+3n)/2} (Thm 1) |

**Diophantine and geometric** (from D. Ganz, Hexagon 2612.00860, and our packages)

| Parameter | Decidable | Undecidable | Gap | Source |
|---|---|---|---|---|
| unknowns k, quadratic systems over ℤ, QS(k) | k ≤ 3 | — | k = 4 reduces to three geometric cores | Ganz 2612.00860; QuadraticSystemsInFourUnknownsThreeHardCores |
| factors n, product systems Hₙ | n ≤ 2 | n ≥ 109 | 3 ≤ m* ≤ 109 | Ganz 2612.00860 |
| left unknowns r, bilinear systems BLINᵣ over ℤ | r ≤ 2 (r = 2 NP-hard) | r ≥ 12 | 3 ≤ β* ≤ 12; r = 3, 4 open (BLIN₄ undecidable under Sun's Conj. 1.1) | Ganz 2612.00860; BilinearThreeLeftUnknowns, BilinearFourLeftUnknowns |
| point degree Δ, point-line realisability, infinite fields | Δ ≤ 2 (linear time) | Δ = 3 (≡ H10(K), lines ≤ 7) | (Δ, λ) = (3, 3) | Ganz 2612.00860; ConfinementAndTheConcurrenceWall |
| rank, integer partial matrix completion | rank 2 (NP-complete) | rank 3 | none | CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable; Ganz 2612.00860 (rank 3 ≡ H10 over every ring) |
| nilpotency rank, one-commutator systems | H₃(ℤ) | H₅(ℤ) | rank 4 | OneCommutatorSystemsInClassTwoGroups |
| complex variables, function rings ℚ[z] ⊆ R ⊆ C(ℂᵈ, ℂ) | d = 1 (C, C^∞, C^ω) | d = 2 | none | Ganz 2612.00860 |
| real dimension, real function rings | d = 1 | d = 2 | none | Ganz 2612.00860 |
| manifold dimension m, immersion of simply connected m-manifolds in ℝ^{m+c}, c ≥ 2 even | m < 2c + 2 | m ≥ 2c + 2 (sharp) | none | Ganz 2612.00860 |
| field K, H10_ℤ(K) = binary tensor rank over K | 𝔽_q, ℝ, ℂ, ℚ_p | ℚ, every number field | ℂ(t), ℚ^ab | Cor 2b |
| field K, tensor border rank over K̄ | always decidable; NP-hard | — | — | Ganz, Hexagon 2612.02001 |

**Reading.** Of the rows with an undecidable side, five have a cliff located at a single value (function rings in d, real dimension, immersion, rank completion, field type for number fields). Three have unresolved intervals (Hₙ: [3, 109], BLINᵣ: [3, 12], one-commutator rank 4), and QS(4) has three named hard cores. In dynamics, no body-number cliff for *undecidability* is proved at all. The commentary's "sharp phase diagram showing the exact dimension, degree, or number of bodies" is accurate for the first group only.

## 6. Verdicts on the commentary's Front 3

1. *"(Cn)^{Cn²} turns finiteness into a concrete bounded search."* Overstated. The bound is (Theorem 1) an equivalent reformulation of each case, not a search space for the whole problem. Theorem 1 sharpens it to 4·7^{(n²+3n)/2}.
2. *"n = 4 for unbounded gravity."* No theorem. The source is Conjecture C2 (relative noise; "Σ⁰₁-complete for some n ≥ 4"; heuristic). Exact unbounded gravity has no undecidability result for any n. The only proved body-number cliff is at n = 3, for PSPACE-hardness of finite-time prediction (Theorem 3).
3. *"Mathematics no longer has to guess."* Only for the single-point cliffs listed in §5. The intervals m* ∈ [3, 109] and β* ∈ [3, 12], QS(4), BLIN₃, Moore's question and Smale's sixth problem for n ≥ 6 remain open.
4. *Attribution.* Border-rank NP-hardness is Hexagon 2612.02001, not 2612.03193. What 2612.03193 contributes here is the sparse rank/border-rank gate (Theorem "Four entries per slice"), which is what Theorem 2 composes with.

## Open questions

1. Make Koiran's sentence Φₙ explicit-size (degree of the polynomial in n), giving an explicit format for Tₙ in Corollary 2a.
2. Close the window between n log n and 1.41 n² for log₂ max #RE (for n = 4, Hampton–Moeckel's 8472 is far below 4·7^{14}). Is the maximum 2^{O(n log n)}?
3. Theorem 4(c) in PSPACE for Γ = ℤ? This needs a polynomial-space bound on counter values in succinct one-dimensional ℤ-VASS reachability.
4. Does some robust, symmetric system with symmetry lattice F₂ × F₂ realise undecidable rational subset membership? This would give a *proved* undecidability cliff driven by symmetry alone.
5. Conjecture C2: produce approximate-symmetry zero tests from strong encounters. Theorem 4 shows this is unavoidable.
6. Tensor rank over ℂ(t) (coefficient-free H10 over ℂ(t)) is open; by Corollary 2b it is the same problem.
7. The intervals 3 ≤ m* ≤ 109 and 3 ≤ β* ≤ 12.

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767.
- D. Ganz, *Changing the Domain of a Mathematical Problem*, Hexagon 2612.03193 (Theorem "Four entries per slice"); *The decidability frontier of Diophantine problems*, Hexagon 2612.00860; *Complex Tensor Border Rank Is NP-Hard*, Hexagon 2612.02001; *Constant-factor hardness of complex tensor border rank*, Hexagon 2612.02657.
- J. Milnor, *On the Betti numbers of real varieties*, Proc. AMS 15 (1964). F. R. Moulton, *The straight line solutions of the problem of n bodies*, Ann. Math. 12 (1910).
- P. Koiran, *The real dimension problem is NP_ℝ-complete*, J. Complexity 15 (1999); *Hilbert's Nullstellensatz is in the polynomial hierarchy*, J. Complexity 12 (1996).
- Y. Shitov, *How hard is the tensor rank?*, arXiv:1611.01559. M. Schaefer and D. Štefankovič, *The complexity of tensor rank* (2016). J. Håstad, *Tensor rank is NP-complete*, J. Algorithms 11 (1990).
- S. Basu, R. Pollack, M.-F. Roy, *Algorithms in Real Algebraic Geometry*. J. Canny, STOC 1988.
- B. Bhargava and A. Burungale, arXiv:2611.16130 (ℤ Diophantine in ℚ) and 2612.08971; Alpöge et al. (Dec 2026); together: H10 undecidable over every number field. Matiyasevich–Robinson–Davis–Putnam (MRDP).
- C. Haase and S. Halfon, *Integer vector addition systems with states*, RP 2014. Z. Grunschlag, PhD thesis, UC Berkeley (1999). M. Benois (1969). K. A. Mihailova (1958). S. Eilenberg and M.-P. Schützenberger, rational sets in commutative monoids (1969).
- M. Hampton and R. Moeckel, Invent. Math. 163 (2006). A. Albouy and V. Kaloshin, Ann. Math. 176 (2012). S. Smale (1998).
- J. Ax and S. Kochen; Yu. Ershov (p-adic fields).
- Companion packages: RobustInfiniteHorizonGravityAndSmaleSixthComplexity, ArithmeticPlacementOfThreeBodyQuestions, ThreeBodyPredictionBetweenPSPACEAndEXP, RobustThreeBodyPredictionIsPSPACEComplete, LinearGroupGateDichotomyForThreeBodyDeflections, FixedFormatRationalTensorRankIsUndecidable, QuadraticSystemsInFourUnknownsThreeHardCores, BilinearThreeLeftUnknowns, BilinearFourLeftUnknowns, ConfinementAndTheConcurrenceWall, CorrectionsToRankTwoIntegerMatrixCompletionIsDecidable, OneCommutatorSystemsInClassTwoGroups.
