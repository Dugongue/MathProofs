# The analysis → algebra → logic pipeline as a theorem: cascade depth, not solvability, sets the level

Status: Informal, for review.

A recurring picture says the computational power of a dynamical system can be read off algebraically: take the system, extract a finitely generated matrix group (the derivative or monodromy group), and read off a complexity class from the group (solvable gives the counting hierarchy CH, non-solvable gives PSPACE), or read off an arithmetical class from the shape of the orbit question. For *linearised compilation* this is a theorem: the gate dichotomy of the package LinearGroupGateDichotomyForThreeBodyDeflections, built on the three-body hardness theorem of Doron-Arad and Mossel (arXiv:2612.22767). This note makes the pipeline precise and tests where it is sound, where it is exact, and where it breaks. **(1) Cascade-depth law.** We show that a volume-preserving triangular diffeomorphism of the torus Tᴰ (orientation-preserving circle fibres) must be a unipotent skew translation xᵢ ↦ xᵢ + hᵢ(x₁,…,xᵢ₋₁). These maps are distal, have zero entropy, and their derivative cocycle lies in the unipotent group UT_D, so it is nilpotent. Even so, robust prediction for succinct sequences of them is **complete for the D-th level C_D = PP^{PP^{⋯}} of the counting hierarchy**, and **PSPACE-complete when D is part of the input**. With affine couplings it stays PP-complete for every D. So the level is set by the depth of *nonlinear* coupling, which linearisation cannot see. This answers open question 4 of the gate-dichotomy package (yes, nonlinear effects do it), and it qualifies the slogan "solvable symmetry ⇒ counting hierarchy". **(2) Dissipation alone suffices.** Robust prediction for succinct sequences of orientation-preserving diffeomorphisms of an interval is PSPACE-complete, with a four-letter alphabet for each size, Lipschitz constant 2^{O(n)} and noise 2^{−O(n)}, although the derivative cocycle is abelian. **(3) The logic side is exact for universal systems.** One fixed entire map of ℝ^{1+k} is noise-robust: every pseudo-orbit with absolute noise ≤ η₀ tracks the exact orbit forever. For it, "oscillatory" is Σ⁰₃-complete, "returns to a bounded set infinitely often" is Σ⁰₃-complete, "tends to infinity" is Π⁰₃-complete, "unbounded" is Π⁰₂-complete, "bounded" is Σ⁰₂-complete and "reaches" is Σ⁰₁-complete. So every upper bound in the three-body placement table is attained by some computable system, *robustly*. "Noise makes infinite-horizon questions decidable" needs compactness (or scale-relative noise), and fails otherwise. **(4) Periodic orbits ↔ rational curves, for gravity.** A solution of the n-body problem whose coordinates are trigonometric polynomials, with finitely many frequencies, has constant mutual distances. In the plane it is a relative equilibrium. So the algebraic periodic orbits of gravity are exactly the relative equilibria, which are rational curves of degree 1. Smale's sixth problem is therefore the finiteness of the algebraic periodic orbits up to symmetry. Unbounded-degree rational-curve phenomena cannot enter gravity through algebraic orbits. **(5) Ceilings of a linear middle stage.** If the middle stage is a finitely generated linear group, evaluation questions are decidable (in L, coRP or PSPACE, depending on how the word is described), questions with k quantifiers over words are Σ⁰ₖ/Π⁰ₖ, and infinite-word questions with closed conditions are Π⁰₁ (König).

## Results

C_0 = P, C_{k+1} = PP^{C_k} (so C_1 = PP and CH = ⋃ C_k). "Robust prediction" is the promise problem RP of §1. P vs PSPACE, P vs NP and CH vs PSPACE are open, and nothing here assumes otherwise.

| # | Statement | Status |
|---|---|---|
| 1 | **Rigidity lemma.** A volume-preserving triangular C¹ diffeomorphism of Tᴰ with orientation-preserving fibre maps has the form xᵢ ↦ xᵢ + hᵢ(x₍<ᵢ₎) (h₁ constant). Its Jacobian is unipotent lower-triangular. | PROVED |
| 2 | **Cascade-depth law.** RP for succinct sequences of unipotent skew translations of ℝᴰ (depth D fixed) is C_D-complete. On Tᴰ it is C_D-hard and in P^{C_D}. With D in unary it is PSPACE-complete (also on Tᴰ). | PROVED |
| 2′ | With affine couplings (unipotent affine maps) RP is PP-complete for every D, D in unary included, and the exact version is C₌P-complete. SWP(UT_k(ℤ)) is in C₌P uniformly in k. | PROVED |
| 3 | **Answer to the open question on smooth solvable systems.** There are smooth, volume-preserving, distal, zero-entropy systems whose derivative cocycle along every orbit lies in a nilpotent group, and whose robust prediction is PSPACE-complete. For each fixed dimension, volume-preserving triangular torus systems stay in CH. | PROVED |
| 4 | **Dissipation.** RP for succinct sequences of orientation-preserving C^∞ diffeomorphisms of an interval is PSPACE-complete: a 4-letter alphabet per size, constant Lipschitz constant on the working region, noise 2^{−O(n)} after rescaling to [0,1]. | PROVED |
| 5 | **Transfer lemma.** If an orbit property is a lightface Σ⁰ₖ set in path space, then for any computable system it is Σ⁰ₖ on rational data. | PROVED (standard) |
| 6 | **Robust tightness.** A fixed entire map G of ℝ^{1+k}, robust to every noise sequence of size ≤ η₀, has: oscillation Σ⁰₃-complete, recurrence Σ⁰₃-complete, escape to ∞ Π⁰₃-complete, unbounded Π⁰₂-complete, bounded Σ⁰₂-complete, reach Σ⁰₁-complete. | PROVED |
| 6′ | Corollary: no theorem of the form "bounded noise ⇒ infinite-horizon questions decidable" holds without compactness or scale-relative noise. The compactness clauses of the earlier robust-ceiling results are necessary. | PROVED |
| 7 | **Algebraic orbits of gravity.** Every n-body solution whose coordinates are trigonometric polynomials (finitely many frequencies) has constant mutual distances. Planar case: it is a relative equilibrium. Spatial case: likewise, modulo the classical rigid-motion theorem. | PROVED (spatial RE: PROVED MODULO cited) |
| 8 | Smale's sixth problem ⇔ for each n and all masses, finitely many algebraic periodic orbits of period 2π modulo rotation and scaling. For a general polynomial vector field, "an entire-algebraic periodic orbit of degree ≤ e exists" is decidable, and "one exists" is Σ⁰₁. | PROVED / completeness OPEN |
| 9 | **Linear middle stage.** Through a f.g. linear group: explicit words L, SLP words coRP, circuit-succinct words PSPACE; k word quantifiers Σ⁰ₖ/Π⁰ₖ (both levels 1 attained undecidably); infinite words with effectively closed conditions Π⁰₁. | PROVED MODULO cited results |
| 10 | **Algebraic reading.** For fixed depth, polynomial cascades with formal increments have constant degree, so they lie in VP non-uniformly. Algebraic complexity is blind to cascade depth, while Boolean complexity climbs through C_D. | PROVED (elementary) |

---

## 0. The pipeline, formally

A *compilation scheme* is a triple (𝒮, ι, λ). Here 𝒮 is a class of systems with an associated decision problem Prob(S), ι is an algebraic invariant 𝒮 → 𝒜, and λ assigns a complexity or arithmetical class to each invariant. The scheme is *sound* if Prob(S) ∈ λ(ι(S)) for all S, and *exact* if Prob(S) is moreover λ(ι(S))-complete for every invariant value that occurs.

* The **derivative-group scheme** takes ι(S) to be the group generated by the linearised return maps and λ = {non-solvable ↦ PSPACE, solvable ↦ CH, infinite nilpotent ↦ C₌P}. It is sound and exact for *linearised compilation*. That is the content of the gate dichotomy (LinearGroupGateDichotomyForThreeBodyDeflections, Theorems 1–6). Theorems 2–4 below show that it is **not sound** for nonlinear robust prediction. The group can be nilpotent or abelian while the problem is PSPACE-complete.
* The **cascade-depth scheme**, ι(S) = depth D of the triangular coupling, λ(D) = C_D, is sound and exact on conservative triangular torus systems (Theorems 1–2). Dissipation (Theorem 4) or a non-solvable linear layer (the gate dichotomy) each give PSPACE outright.
* The **Borel scheme**, ι(P) = lightface Borel class of an orbit property P in path space, λ = the same arithmetical level, is sound for all computable systems (Theorem 5). It is exact on a single fixed robust entire map (Theorem 6). For three bodies it is sound, and exactness is open.

This mirrors the Krohn–Rhodes decomposition of finite automata into groups and resets: non-solvable groups and resets each give full power, solvable group cascades give counting. Here non-solvable linear layers (Barrington-type) and dissipation (resets) each give PSPACE, while conservative unipotent cascades give one counting level per nonlinear stage.

---

## 1. The robust prediction problem

Fix a class 𝔉 of maps of a domain Ω ⊆ ℝᴰ or Tᴰ. An instance of **RP(𝔉)** consists of the following data:

* D in unary;
* a Boolean circuit that, on input j < T (T ≤ 2^{poly}, in binary), outputs a description of F_j ∈ 𝔉. For skew translations this is a dyadic α_j and circuits that evaluate the coupling functions h_{j,i} to precision 2^{−r} in time poly(r, size), with Lipschitz constants ≤ 2^{poly};
* a dyadic start point x₀, a dyadic box U, and η = 2^{−e} with e in unary.

An η-pseudo-orbit is any sequence with x_j = F_j(x_{j−1}) + ε_j and ‖ε_j‖_∞ ≤ η. *Promise:* either every η-pseudo-orbit has x_T ∈ U, or none does. *Question:* which of the two holds.

This is the robustness notion of the package RobustThreeBodyPredictionIsPSPACEComplete, in which three-body prediction is PSPACE-complete. The deflection layer of arXiv:2612.22767 satisfies it: their Lemma th:word controls every perturbation sequence. So the comparisons below are like for like.

**Fact 1.1 (PSPACE ceiling).** If the maps are evaluable to precision 2^{−r} in time poly(r, size), RP is in PSPACE. *Proof.* Rounding each step to a dyadic grid of mesh ≤ η produces an η-pseudo-orbit. Compute it step by step, keeping only the current point. ∎

---

## 2. Conservative triangular systems: rigidity and the cascade-depth law

**Theorem 1 (rigidity).** Let F(x) = (g₁(x₁), g₂(x₁,x₂), …, g_D(x₁,…,x_D)) be a C¹ diffeomorphism of Tᴰ, where for each fixed x₍<ᵢ₎ the map xᵢ ↦ gᵢ(x₍<ᵢ₎, xᵢ) is an orientation-preserving circle diffeomorphism. If F preserves Lebesgue measure, then gᵢ(x) = xᵢ + hᵢ(x₍<ᵢ₎) for smooth hᵢ : T^{i−1} → ℝ, and h₁ = α is constant.

*Proof.* Put aᵢ = ∂gᵢ/∂xᵢ > 0. This function depends on x₁,…,xᵢ, and since the fibre map has degree 1, ∫₀¹ aᵢ dxᵢ = 1. The Jacobian is triangular, so volume preservation says ∏ᵢ aᵢ ≡ 1. Then a_D = (∏_{i<D} aᵢ)^{−1} does not depend on x_D, and integrating over x_D gives a_D = ∫ a_D dx_D = 1. Hence ∏_{i<D} aᵢ ≡ 1 and (g₁,…,g_{D−1}) is a volume-preserving triangular diffeomorphism of T^{D−1}. By induction every aᵢ ≡ 1, so gᵢ − xᵢ is independent of xᵢ. ∎

These are the Anzai–Furstenberg skew translations. Each is distal and has zero topological entropy, and its Jacobian is lower unitriangular, so every derivative cocycle lies in the nilpotent group UT_D(ℝ). We use the same maps on ℝᴰ, with bounded smooth hᵢ.

**Theorem 2 (cascade-depth law).** Let 𝔘_D be the class of maps x ↦ (x₁ + α, x₂ + h₂(x₁), …, x_D + h_D(x₍<D₎)).

(a) For fixed D, RP(𝔘_D) on ℝᴰ is C_D-complete.
(b) On Tᴰ it is C_D-hard and in P^{C_D}.
(c) With D in unary, RP(𝔘_D) is PSPACE-complete on ℝᴰ and on Tᴰ.

*Upper bound for (a).* Let r be the precision with 2^{−r} ≤ η. Define the rounded pseudo-orbit z(j) by z₁(j) = z₁(j−1) + α_j and zᵢ(j) = zᵢ(j−1) + ρ_{i,j}, where ρ_{i,j} is h_{j,i}(z₍<ᵢ₎(j−1)) rounded to the grid 2^{−r}ℤ. Every step error is ≤ η, so this is an η-pseudo-orbit and its endpoint decides the instance. We claim z_k(t) is computable in FP^{C_k}. For k = 1, z₁(t) = z₁(0) + Σ_{s≤t} α_s is a GapP sum of polynomial-time dyadics, so it lies in FP^{#P} = FP^{PP}. Inductively, ρ_{k,s} is computable in FP^{C_{k−1}} from z₍<k₎(s−1), and z_k(t) = z_k(0) + Σ_{s≤t} ρ_{k,s} is a GapP^{C_{k−1}} value, hence in FP^{PP^{C_{k−1}}} = FP^{C_k}. The final test "z(T) ∈ U" has four parts. The two threshold tests on z_D(T) are PP^{C_{D−1}} predicates, and PP^A is closed under intersection (Beigel–Reingold–Spielman; the proof relativises). The tests on lower coordinates are P^{C_{D−1}} and are absorbed. So the problem is in C_D.

*Upper bound for (b).* On Tᴰ the couplings are periodic, so the computation is the same up to the last step. Only the final arc test on z_D(T) mod 1 needs the low-order bits of a GapP^{C_{D−1}} value, which costs P^{C_D}.

*Hardness for (a) and (b).* A C_D-complete problem (Wagner; Torán) is to decide

Ψ = C^{θ₁}y₁ C^{θ₂}y₂ ⋯ C^{θ_D}y_D φ(y₁,…,y_D),

where yₖ is a block of bₖ Boolean variables, φ is polynomial-time, and C^{θ}y ψ means that at least θ assignments to y satisfy ψ. Use coordinates c₁,…,c_D. The triangular order runs base first, x₁ = c_D up to x_D = c₁. Set mₖ = bₖ + 2, so that 2^{−mₖ}·(count) ≤ 1/4. Let sₖ be a C^∞ nondecreasing step with sₖ(u) = 0 for u ≤ (θₖ − 3/4)2^{−mₖ} and sₖ(u) = 1 for u ≥ (θₖ − 1/4)2^{−mₖ}, with Lipschitz constant O(2^{mₖ}). For a prefix σ = (y₁,…,y_{k−1}) define a map sequence Pₖ(σ) by recursion.

* P_{D+1}(σ) is the single map c_D += 2^{−m_D}φ(σ). This is a translation of the base, with α = 0 or 2^{−m_D}.
* For 2 ≤ k ≤ D: Pₖ(σ) = [P_{k+1}(σ,τ) for τ ∈ {0,1}^{bₖ} in order] ; Gₖ ; [the inverses of the same maps in reverse order]. Here Gₖ : c_{k−1} += 2^{−m_{k−1}} sₖ(cₖ) is a skew translation of the coordinate c_{k−1} over cₖ.
* P₁ = [P₂(τ) for τ ∈ {0,1}^{b₁}], with no uncompute. The target is "c₁ ≥ (θ₁ − ½)2^{−m₁}".

Inverses of skew translations are skew translations (xᵢ ↦ xᵢ − hᵢ(⋯), solved base first), so every map is in 𝔘_D. *Invariant:* in the exact orbit, Pₖ(σ) adds 2^{−m_{k−1}}·[C^{θₖ}yₖ⋯φ(σ,·)] to c_{k−1} and restores cₖ,…,c_D. The inner sequences add the counts to cₖ, Gₖ thresholds them exactly (all values lie on the lattice 2^{−mₖ}ℤ, at distance ≥ ¼·2^{−mₖ} from the transition zone), and the reversed sequence undoes the inner sequences because it replays them in reverse with the same lower coordinates. So the exact orbit ends with c₁ = 2^{−m₁}·#{y₁ : …}, and the target test is Ψ.

*Robustness.* Let L be the total length; L ≤ 2^{O(Σbₖ + D)}, and the position-to-map circuit descends the recursion in polynomial time. Noise adds at most Lη to each coordinate over the whole run. If Lη ≤ min_k 2^{−mₖ}/8, every step function is evaluated in its flat zones, so the noise is not amplified at all. Every coordinate then stays within Lη of its exact value, and the margin of the final test exceeds Lη. Take η = 2^{−O(Σbₖ + D)}. All values stay in [0, ½], so on Tᴰ no wrap-around occurs. This gives C_D-hardness on both ℝᴰ and Tᴰ.

*Proof of (c).* Take D = n + 1 blocks of one variable each. ∃y is C^{1}y and ∀y is C^{2}y, so TQBF is an instance. All bounds above are polynomial in n, and η = 2^{−O(n)}. Membership is Fact 1.1. ∎

**Proposition 2′ (affine couplings).** If every hᵢ is affine, RP is PP-complete for every D (D in unary included), and the exact version "x_T = target" is C₌P-complete.

*Proof.* The exact orbit is an η-pseudo-orbit, and its endpoint is x_T = M x₀ + v, where M and v are products of T unipotent lower-triangular (D+1)×(D+1) matrices. An entry of such a product is a sum over chains c₀ < c₁ < ⋯ < c_s (s ≤ D) and times t₁ < ⋯ < t_s of products of s polynomial-time entries. That is one GapP sum, because the chain and the times together form a polynomial-size witness, whatever D is. Box tests are polynomially many PP thresholds, and PP is closed under polynomial-time truth-table reductions (Fortnow–Reingold). Hardness already holds for D = 1: x_T = x₀ + Σ_j α_j with α_j = 2^{−n−2}·[ψ(j)] is a robust #SAT threshold. Exact equality gives C₌P in the same way. ∎

In particular SWP(UT_k(ℤ)), the circuit-succinct word problem, is in C₌P uniformly in k, with generators given in binary. The torsion-free nilpotent case of the companion package DeflectionGatesSolvableGateLawAndRobustPSPACECeiling (Theorem D) is therefore uniform in the nilpotency class. Nilpotent *linear* layers never climb CH. *Nonlinear* unipotent cascades climb one level per stage.

**Corollary 3 (answer to the gate-dichotomy open question 4).** That question asked: "Can a smooth system whose derivative groups along all orbits are solvable still be robustly PSPACE-hard, through nonlinear effects?" Yes. The maps of Theorem 2(c) are C^∞, volume-preserving, distal and of zero entropy, and their derivative cocycles lie in the nilpotent group UT_{n+1}(ℝ). Their robust prediction is PSPACE-complete. For each fixed dimension, conservative triangular torus systems stay in CH (Theorems 1 and 2(b)). So they reach PSPACE only through growing depth, unless C_D = PSPACE for some D. Theorem 4 gives the dissipative counterpart in dimension 1.

*Hamiltonian reading.* The step c_{k−1} += h(cₖ) is the time-1 map of the Hamiltonian H = p_{k−1}h(cₖ) on T*Tᴰ, a cotangent lift. So piecewise-autonomous Hamiltonian systems whose pieces are integrable cotangent lifts already reach PSPACE. Non-integrability of the individual pieces is not needed.

---

## 3. Dissipation: one dimension, abelian derivatives, PSPACE

**Theorem 4.** RP for succinct sequences of orientation-preserving C^∞ diffeomorphisms of an interval is PSPACE-complete. For each n, a fixed alphabet of four diffeomorphisms suffices. On the working region the Lipschitz constant is an absolute constant, and the noise is 2^{−O(n)} after rescaling to [0,1].

*Proof.* We use a monotone stack machine. Let N = 2^{n+3} and code a stack of bits as the integer x (top bit = x mod 2), with a sentinel 1 at the bottom. The integer maps are

* p_b(x) = 2x + b (push b ∈ {0,1}),
* a(x) = 2⌊x/4⌋ + [x mod 4 = 3] (pop two bits, push their AND),
* o(x) = 2⌊x/4⌋ + [x mod 4 ≥ 1] (OR).

All of them are nondecreasing: on 4q,…,4q+3, a takes the values 2q,2q,2q,2q+1 and then 2q+2, and o takes 2q,2q+1,2q+1,2q+1 and then 2q+2. For Φ = Q₁x₁⋯Qₙxₙ ψ, let S(σ) = p_{ψ(σ)} for |σ| = n, and S(σ) = S(σ0) S(σ1) C_{Q_{|σ|+1}} otherwise, where C_∃ = o and C_∀ = a. By induction, S(σ) pushes the truth value of the subformula at σ. The stack depth is ≤ n + 2, so x < N. The length is O(2^n), and the j-th letter is found by descending the recursion and evaluating ψ at a leaf in polynomial time. No negation is needed, because the leaves push ψ(σ) itself.

*Realisation.* For g ∈ {p₀, p₁, a, o}, choose targets y_k = g(k) + (k mod 4)/16. They are strictly increasing in k: within a merged group of a or o the offset increases, and between groups g jumps by ≥ 1 > 3/16. Let φ_g be a C^∞ increasing map with φ_g(k+u) = y_k + u/64 for |u| ≤ 1/4. Interpolate increasingly between consecutive zones; the gaps between consecutive targets are between 1/16 and 2, so slopes stay bounded on the working region. Extend to an increasing diffeomorphism of [−½, N − ½] onto itself (above N/2, for p_b, and near the top end, slopes reach 2^{O(n)}). The zone |x − k| ≤ 1/4 is mapped into |x − g(k)| ≤ 3/16 + 1/256. After noise η ≤ 1/32 the point lies in the zone of g(k) again, so every η-pseudo-orbit follows the integer computation and ends within 1/4 of 2·1 + v(Φ). Membership is Fact 1.1. ∎

The derivative cocycle lies in the abelian group ℝ_{>0}. Contraction (resets) replaces non-solvability, as in Krohn–Rhodes. Theorem 1 says why no conservative analogue exists in fixed dimension on the torus: volume preservation forces the diagonal to be 1.

---

## 4. The logic side: transfer and robust tightness

**Lemma 5 (transfer).** Let X be a computable metric space with dense computable points, let Y be (ℝᴺ)^ℕ or C([0,∞),ℝᴺ), and let Φ : X → Y be computable (the orbit map of a computable system with global solutions). If P ⊆ Y is lightface Σ⁰ₖ (k ≥ 1), then {x rational : Φ(x) ∈ P} is Σ⁰ₖ, and likewise for Π⁰ₖ.

*Proof.* Φ^{−1}(P) is lightface Σ⁰ₖ in X: preimages of effectively open sets under computable maps are effectively open, uniformly, and countable unions and complements are preserved level by level. For k = 1, membership of a rational point is "∃n, x ∈ Bₙ" with Bₙ ranging over a c.e. list of rational balls, and membership in a rational ball is decidable. Induct on k. ∎

Upper bounds of this kind are the content of the "topology of the test set" law in MurphysLawForGeometricDecisionProblems, and of the placement table in ArithmeticPlacementOfThreeBodyQuestions. In particular, "oscillatory", meaning limsup = ∞ and liminf < ∞ of an observable, is Σ⁰₃ ∧ Π⁰₂. The next theorem shows the table is tight in the strongest sense: a single fixed system attains it, and it does so robustly.

**Theorem 6 (robust tightness).** There are k, η₀ > 0 and an entire map G : ℝ^{1+k} → ℝ^{1+k} with an observable o (a coordinate) such that the following holds. From integer initial points, every η₀-pseudo-orbit stays within 1/4 of the exact orbit for all time. On integer data:

| property of o along the orbit | level |
|---|---|
| ever ≥ r | Σ⁰₁-complete |
| bounded | Σ⁰₂-complete |
| unbounded | Π⁰₂-complete |
| liminf < ∞ (recurrence to a bounded set) | Σ⁰₃-complete |
| oscillatory (limsup = ∞, liminf < ∞) | Σ⁰₃-complete |
| o → ∞ | Π⁰₃-complete |

The answers are the same for every η₀-pseudo-orbit.

*Construction.* Fix a deterministic k-counter machine U with states 1..Q, instructions INCᵢ and "if cᵢ = 0 goto q₀ else (cᵢ −= 1; goto q₁)", and a distinguished output counter c_out. Let Z(c) = sin(πc)/(πc), so Z(0) = 1 and Z(m) = 0 for m ∈ ℤ∖{0}. Let L_q(s) = ∏_{p≠q}(s−p)/(q−p). Define F(s,c) as follows:

* s′ = Σ_q L_q(s)·[Z(c_{i(q)})q₀(q) + (1 − Z(c_{i(q)}))q₁(q)] (with the obvious form for INC states);
* c_j′ = c_j + Σ_q L_q(s)·δ_j(q, Z(c_{i(q)})), where δ is +1, −(1 − Z) or 0.

F is exact on configurations. Put R(u) = u − sin(2πu)/(2π), applied to each coordinate, and G = R ∘ F. R fixes the integers, R′(m) = 0 and |R(u) − m| ≤ π|u − m|².

*Robustness.* Z and Z′ are bounded on ℝ, and L_q and L_q′ are bounded within 1/4 of {1..Q}. So F is Λ-Lipschitz on the 1/4-neighbourhood of the configuration set, with Λ depending only on U and in particular not on the counter values. Let ε = min(1/4, 1/(2πΛ²)) and η₀ = ε/2. If x is within ε of the configuration C, then F(x) is within Λε ≤ 1/4 of F(C), and G(x) is within πΛ²ε² ≤ ε/2 of F(C). After noise η₀, the point is within ε of the next configuration. Induct.

*Completeness.* U is universal: on input ⟨e, x⟩, coded in the initial counters, it runs a program that drives c_out through a sequence s(0), s(1), … by INC/DEC steps. It suffices to realise the Σ⁰₃-complete case; the others are simpler and are listed after it.

* *Σ⁰₃.* Write A = {x : ∃ℓ W_{g(x,ℓ)} infinite} with g computable. In stage t the program dovetails the enumerations of W_{g(x,ℓ)}. When an element enters W_{g(x,ℓ)} it sets c_out to 2ℓ, and afterwards it sets c_out to the fresh filler value 2t + 1. Between targets, c_out moves monotonically, so in transition t it stays ≥ min(s(t), s(t+1)). Hence liminf c_out < ∞ iff some value ≤ R occurs as a target infinitely often. Fillers pass every bound, so that happens iff some 2ℓ is a target infinitely often, that is, iff x ∈ A. The fillers make limsup = ∞, so oscillation ⇔ recurrence ⇔ x ∈ A. "o → ∞" is the complement, so it is Π⁰₃-complete.
* *Σ⁰₂.* Let c_out count the elements enumerated so far into W_e. Then "bounded" ⇔ W_e is finite, which is Σ⁰₂-complete, and "unbounded" is Π⁰₂-complete.
* *Σ⁰₁.* Set c_out = 1 at halting.

By robustness, o stays within 1/4 of c_out on every pseudo-orbit. The upper bounds come from Lemma 5. ∎

**Corollary 6′ (where noise does and does not tame infinity).** The robust-ceiling results say: in compact regions, infinite-horizon robust questions are in PSPACE (RobustInfiniteHorizonGravityAndSmaleSixthComplexity, B1), and a fixed system at fixed noise is decidable in time O(log T) (DeflectionGatesSolvableGateLawAndRobustPSPACECeiling, A′). With relative noise and a compact shape space they are decidable (same package, C1). Theorem 6 shows that the compactness (or scale-relativity) hypothesis cannot be dropped. With absolute noise in an unbounded phase space, a single entire map is robustly Σ⁰₃-complete. The correct law is that noise collapses infinite-horizon questions only when the noise-resolved state space is finite at each scale. The statement "in any realistic, noisy universe infinite-horizon chaos is algorithmically tameable" is false without that clause. Gravity is unbounded, so for gravity the question remains open; B2 of the robust-infinite-horizon package already isolates escape from compact regions as the necessary route.

---

## 5. Periodic orbits ↔ rational curves for gravity

Call a solution *algebraic* if every coordinate is a trigonometric polynomial in finitely many frequencies. A periodic algebraic orbit t ↦ x(t) = A(e^{iωt}), with A a Laurent polynomial, is the image of ℂ* under a Laurent-polynomial map: a rational curve with at most two places at infinity, on which the vector field is the generator of the ℂ*-action.

**Theorem 7.** Every algebraic solution of the n-body problem in ℝ^d (centre of mass at rest, collision-free for all real t) has constant mutual distances. For d = 2 it is a relative equilibrium, a uniformly rotating central configuration. Conversely, every relative equilibrium is algebraic.

*Proof, one frequency.* Write each coordinate as a Laurent polynomial in q = e^{iωt}. For a Laurent polynomial A let A*(q) = conj-coefficients of A evaluated at 1/q, so A* = Ā on |q| = 1. Each P_ij = Σ_coords (Δ_ij)(Δ_ij)* is a Laurent polynomial, positive on the circle and self-reciprocal. The kinetic energy K = ½Σ m_i ẋ_i·ẋ_i* is a Laurent polynomial. Energy conservation gives K − h = Σ_{i<j} m_i m_j P_ij^{−1/2} on |q| = 1. Let S be the set of pairs with P_ij non-constant, and put

F := K − h − Σ_{(ij)∉S} m_i m_j P_ij^{−1/2}.

This is a Laurent polynomial, and on the circle F = Σ_{(ij)∈S} m_i m_j P_ij^{−1/2}. Choose q₀ on the circle such that the ray {rq₀ : r > 0} avoids all zeros of the P_ij (finitely many), and continue analytically along it. The identity persists by the identity theorem. For (ij) ∈ S with P_ij = Σ_{|k|≤s} p_k q^k, s ≥ 1, we have |P_ij(rq₀)|^{−1/2} ~ |p_s|^{−1/2}r^{−s/2} → 0 as r → ∞, and ~ |p_{−s}|^{−1/2}r^{s/2} → 0 as r → 0, whatever branch is taken. So F(rq₀) → 0 at both ends. A Laurent polynomial with that property is 0. Hence Σ_{(ij)∈S} m_i m_j/|Δ_ij| = 0 on the circle, a sum of positive terms, so S = ∅.

*Several frequencies.* Write x = A(e^{iω₁t},…,e^{iω_rt}) with ω rationally independent. Otherwise reduce to fewer frequencies by a monomial change of variables. The orbit of the linear flow is dense in T^r, so the energy identity holds on the whole real torus. Fix all variables but q₁ on the unit circle; the self-reciprocity in q₁ persists. The one-variable argument shows each P_ij is independent of q₁, and likewise of every q_l, so it is constant.

*Rigid ⇒ relative equilibrium (d = 2).* With all distances constant and the centre of mass fixed, z_i(t) = e^{iθ(t)}w_i, since a continuous family of isometries fixing 0 consists of rotations. Angular momentum Iθ̇ is conserved and I = Σm|w|² is constant, so θ̇ is constant. Newton's equations then say that w is a central configuration. For d = 3 we invoke the classical theorem that solutions with constant mutual distances are relative equilibria (see Albouy–Chenciner 1998). Conversely, e^{iνt}w is algebraic. ∎

The proof needs the parametrisation to be *entire* in complex time. If x(t) is rational in q with poles off the circle (complex-time singularities), F only vanishes at 0 and ∞, and the argument fails. That case is open (Q4).

*Example.* Elliptic Kepler motion has Fourier coefficients in mean anomaly given by Bessel values J_k(ke). They are non-zero for infinitely many k when 0 < e < 1, which is consistent with Theorem 7.

**Corollary 8.**

(i) For fixed n and masses, the algebraic periodic orbits of period 2π are exactly the relative equilibria with angular velocity 1. Modulo rotation (scaling is fixed by the period, via Kepler's third law for central configurations), they are in bijection with central configurations modulo similarity. So Smale's sixth problem holds iff every (n, m) has finitely many algebraic periodic orbits of period 2π modulo rotation. By the companion package's Theorem A1, this is a co-∃ℝ statement for each n.

(ii) For a polynomial vector field V on ℝᴺ or ℂᴺ with algebraic coefficients, "V has a non-constant periodic orbit x = A(e^{iωt}) with A a Laurent polynomial of degree ≤ e" is a sentence over the real or complex field in the coefficients of A and ω. The condition is the polynomial identity iωqA′(q) = V(A(q)), so it is decidable (Tarski; Chevalley). "Some degree" is Σ⁰₁.

(iii) *Obstruction.* For n-body systems the degree in (ii) is always 1, by Theorem 7. Any undecidability that arises from rational curves of unbounded degree, as in the unbounded-degree rational-curve problems over hypersurfaces whose c.e.-completeness is claimed in the pending-review package SmoothRationalCurveExistence, has no route into gravity through algebraic periodic orbits. Undecidability in gravity, if it exists, is transcendental and asymptotic (Theorem 6 and the robust-ceiling results), not algebraic.

---

## 6. Ceilings of a linear middle stage

**Theorem 9.** Let the algebraic stage be a finitely generated G = ⟨S⟩ ≤ GL_k(K), K a finitely generated field, and let the question be a first-order condition R, decidable by exact arithmetic in K, on products of words over S.

1. No word quantifier: explicit words are in L (Lipton–Zalcstein; Simon in positive characteristic); straight-line-compressed words are in coRP (Lohrey); circuit-succinct words are in PSPACE (gate dichotomy, Theorem 2), with the CH/PSPACE dichotomy by solvability.
2. k alternating word quantifiers give Σ⁰ₖ or Π⁰ₖ. Level 1 is attained undecidably on both sides. The ∃ side: membership in a subgroup of F₂ × F₂ ≤ SL₄(ℤ) (Mikhailova), the identity problem for semigroups in ℤ^{4×4} (Bell–Potapov), mortality in ℤ^{3×3} (Paterson). The ∀ side: "joint spectral radius ≤ 1" ⇔ ∀w ρ(A_w) ≤ 1 (Berger–Wang) is Π⁰₁ and undecidable (Blondel–Tsitsiklis). In SL₂(ℤ) the identity problem is decidable, in fact NP-complete (Bell–Hirvensalo–Potapov).
3. "∃ infinite word with an effectively closed condition on its prefix products" is Π⁰₁. The words form a finitely branching computable tree, and König's lemma reduces existence of an infinite path to "every level is non-empty".

*Proof.* (1) is cited. (2) holds because R(products) is decidable. (3) is König's lemma. ∎

*Reading.* A linear middle stage never yields non-arithmetical sets from finitely many word quantifiers, and with no word quantifier it never yields undecidability. Infinite words with recurrence (Büchi) conditions are Σ¹₁ at face value. Whether they are Σ¹₁-complete for matrix semigroups is open (Q5), the analogue of Harel's recurring tilings.

---

## 7. The algebraic (VP/VNP) reading

**Proposition 10.** Consider polynomial cascades cᵢ += pᵢ(c₍<ᵢ₎) of depth D and coupling degree ≤ e, with formal increments y_j on the base. After T steps every coordinate is a polynomial in the y's of degree ≤ e^{D−1}. For fixed D this degree is constant, so with polynomially many variables it has polynomial-size circuits with constants (expand the monomials), and the family lies in VP non-uniformly.

So the Boolean levels C_D of Theorem 2 are invisible to non-uniform algebraic complexity: the counting is absorbed into the constants. The pattern of the gate dichotomy repeats: unipotent linear layers are in VP, metabelian affine layers are VNP-hard (by VP ≠ VNP they are not in VP; gate dichotomy 7(b)), and non-solvable layers are of VPSPACE type. With D in unary the degree is 2^{Θ(D)}, which rules out VP for degree reasons alone. The exact algebraic class is open (Q6).

---

## 8. Fallout across the existing results (front 5)

* **Gate dichotomy package.** Its open question 4 is answered (Corollary 3). Its monodromy readings (§6.1 there) are statements about linearised compilation, as stated there. Theorems 2 and 4 show they do not extend to nonlinear robust prediction. No correction is needed, because the package already restricts the claim.
* **Deflection-gates package.** Theorem D (C₌P for torsion-free nilpotent groups) is uniform in the nilpotency class (Prop. 2′). The A′ clause "even for Turing-universal systems" is about compact domains, and Theorem 6 shows the compactness is essential.
* **Robust-infinite-horizon package.** B2's escape clause is sharp in the abstract (Theorem 6). Its "n = 3 vs n ≥ 4 Minsky threshold" is a CONJECTURE (C2 there) and remains one.
* **Arithmetic-placement package.** Every line of its infinite-horizon table is attained robustly by a fixed universal map (Theorem 6). Improving any line for three bodies therefore needs gravity-specific input. Smale's sixth problem acquires the algebraic-orbit form of Corollary 8(i).
* **Murphy's law for geometric decision problems.** Oscillation is the dynamical instance of its "closure against a closed test, Σ⁰₃" cell, now with a robust complete example.
* **Fixed-orbit realisation spectrum.** Its time-port obstruction (H) and Theorem 7 point the same way: algebraic or definable structure alone cannot separate easy orbits from hard ones in gravity.

### Audit of the five-fronts framing that prompted this note

* "Solvable linearised symmetry ⇒ counting hierarchy; non-solvable ⇒ PSPACE": correct for linearised compilation (gate dichotomy). As a law about physical, nonlinear dynamics it is **false**. Nilpotent conservative cascades reach PSPACE with growing depth (Theorem 2), and dissipative 1-D systems with abelian derivatives reach PSPACE (Theorem 4).
* "Infinite precision is required for undecidability; noisy chaos is tameable": correct only in compact regions or under scale-relative noise. **False** in general (Theorem 6).
* "(Cn)^{Cn²} bound for Smale's sixth problem": the cited result (Theorem A3 of the robust-infinite-horizon package) is an *equivalence*: finiteness for all n ⇔ the count is ≤ (Cn)^{Cn²}. It is not an unconditional bound and does not settle the problem.
* "n = 4 cliff for unbounded gravity": a conjecture, not a theorem.
* "Read off the exact Borel class": for three bodies only upper bounds are known. Exactness is proved here for universal systems (Theorem 6) and is open for gravity.
* Geometry side: complex tensor border-rank NP-hardness is D. Ganz, Hexagon 2612.02001 (constant-factor version 2612.02657). Hexagon 2612.03193 is the methods monograph "Changing the Domain of a Mathematical Problem". We found no source for a theorem on undecidability of smooth rational curves on complex hypersurfaces attributed to that work, and none is used here.

---

## 9. Open questions

1. General volume-preserving triangular diffeomorphisms of ℝᴰ, where non-unit diagonals such as (x, y) ↦ (2x, y/2) are allowed (solvable but not unipotent): is RP still in CH for fixed D?
2. Autonomous cascades: is there a single fixed unipotent skew product of Tᴰ whose prediction, with noise 2^{−e} and e in the input, is C_D-hard?
3. Can the PSPACE-hard cascades be realised inside a single smooth autonomous Hamiltonian system of growing dimension that is integrable in each energy shell?
4. Theorem 7 for orbits rational in e^{iωt} with complex-time poles: are they still relative equilibria?
5. Is "∃ infinite word whose prefix products return to a compact set infinitely often" Σ¹₁-complete for finite sets of integer matrices?
6. With depth D in unary, are polynomial cascades VNP-hard, or VPSPACE-complete, under algebraic reductions?
7. For general polynomial vector fields, is existence of an entire-algebraic periodic orbit Σ⁰₁-complete?

---

## 10. Credits

* I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767: the three-body theorem and the deflection gate layer.
* Companion packages: LinearGroupGateDichotomyForThreeBodyDeflections, DeflectionGatesSolvableGateLawAndRobustPSPACECeiling, RobustThreeBodyPredictionIsPSPACEComplete, RobustInfiniteHorizonGravityAndSmaleSixthComplexity, ArithmeticPlacementOfThreeBodyQuestions, FixedThreeBodyOrbitsRealisationSpectrum, MurphysLawForGeometricDecisionProblems, SmoothRationalCurveExistence (pending review).
* K. W. Wagner; J. Torán: the counting hierarchy and counting quantifiers. R. Beigel, N. Reingold, D. Spielman: PP is closed under intersection. L. Fortnow, N. Reingold: PP is closed under truth-table reductions. D. A. Barrington; K. Krohn and J. Rhodes (the analogy in §0).
* H. Anzai; H. Furstenberg: skew products, distality.
* D. S. Graça, M. L. Campagnolo, J. Buescu: robust simulation of Turing machines by analytic maps and flows (the idea behind Theorem 6). M. Minsky: counter machines.
* R. J. Lipton and Y. Zalcstein; H.-U. Simon; M. Lohrey (compressed word problem for linear groups); K. A. Mikhailova; M. S. Paterson; P. Bell and I. Potapov; P. Bell, M. Hirvensalo and I. Potapov; V. Blondel and J. Tsitsiklis; M. Berger and Y. Wang.
* A. Albouy and A. Chenciner (1998), mutual distances and rigid motions; S. Smale, problem 6.
* D. Ganz, Hexagon 2612.02001, 2612.02657 and 2612.03193 (cited for context in §8 only).
* VP ≠ VNP and Schanuel's conjecture are used only through the companion packages, where they are cited as established results.
