# Arithmetic Placement of Three-Body Questions: Finite Time, Infinite Time, and Exact Equality

Status: Informal, for review.

## Summary

Doron-Arad and Mossel (arXiv:2612.22767) prove that approximating, within a factor 2^{|I|^δ}, the distance between two bodies of a promised (collision-free, planar, rational) three-body instance at a given time is PSPACE-hard. This note places the neighbouring questions in the arithmetical hierarchy and asks where undecidability can and cannot enter for a fixed number of bodies. Rewriting the three-body equations as a polynomial ODE puts the problem inside the known computability theory of maximal intervals of polynomial initial-value problems (Graça–Zhong–Buescu). That gives exact placements: the collision-free promise is Σ⁰₁, the gap problem of the theorem is decidable, an exact threshold is Σ⁰₁ or Π⁰₁, and every infinite-horizon orbit question for a single rational instance is arithmetical (Σ⁰₁ up to Σ⁰₃ at face value), never Σ¹₁. Σ¹₁ can only enter through quantification over real initial data. A robustness lemma shows that undecidability for a fixed number of bodies can never come from margin-carrying predicates such as the paper's gap. It must come from exact or asymptotic predicates: collision ever, bounded motion, oscillation, exact distance. On the exact-equality side, Smale's sixth problem (finiteness of relative equilibria) is equivalent to a single Π⁰₁ sentence of arithmetic. For each fixed n it is a decidable sentence of real-closed-field arithmetic, and for fixed n and given rational masses the central configurations can be counted in polynomial time. Assuming Schanuel's conjecture (by Macintyre–Wilkie), the integrable islands are decidable exactly: the two-body problem, homographic three-body solutions, and the decoupled limit of the paper's construction. The time port is sharply split. A single periodic solution, read over all real times, defines ℤ, so its first-order theory is undecidable. On any bounded time window the same solution is o-minimal.

## Results

| # | Result | Status |
|---|--------|--------|
| 1 | Smale's sixth problem (finiteness of planar relative equilibria for all n and all positive masses) is equivalent in ZFC to a Π⁰₁ sentence. For each n it is one Tarski sentence σₙ computable from n. If it is independent of ZFC it is true. The generic-mass version is also Π⁰₁. | PROVED (modulo Tarski–Seidenberg) |
| 2 | For fixed n and given rational masses, whether there are finitely many central configurations is decidable, and their number is computable in time polynomial in the bit size of the masses. | PROVED MODULO Basu–Pollack–Roy |
| 3 | Polynomialization: the planar three-body problem is a polynomial ODE in ℝ¹⁵ with computable (algebraic) initial data and the same maximal interval [0, β). | PROVED |
| 4 | Finite horizon: the promise "collision-free on [0, t*]" is Σ⁰₁, and "collision by t*" is Π⁰₁. On the promise, the gap problem of Doron-Arad–Mossel is decidable. "d₁₂(t*) > r" is Σ⁰₁ and "d₁₂(t*) = r" is Π⁰₁. | PROVED MODULO Graça–Zhong–Buescu and Painlevé–von Zeipel |
| 5 | Infinite horizon, one rational instance (n = 3): "ever within r" is Σ⁰₁. "Collision ever" (β < ∞) is Σ⁰₂. "Global existence" is Π⁰₂. "Bounded motion" is in Σ⁰₂ ∧ Π⁰₂. "Unbounded" is Π⁰₂. "Oscillatory" is Σ⁰₃ ∧ Π⁰₂. All are arithmetical. | PROVED MODULO item 4 |
| 6 | Hyperbolic-type escape (final motions H, HE) is Σ⁰₁. | PROVED MODULO a standard escape criterion (sketched) |
| 7 | Robustness lemma: a reduction whose yes and no images are both witnessed with a positive margin in finite time can only reduce decidable sets. Fixed-n undecidability needs exact or asymptotic predicates. | PROVED |
| 8 | Σ¹₁ boundary: "∃ data in a rational box whose orbit stays forever in a compact collision-free region" is Π⁰₁. "∃ data in a box with an oscillatory orbit" is Σ¹₁ at face value, and its true level is open. | PROVED / OPEN |
| 9 | Exact integrable islands: assuming Schanuel's conjecture, exact distance comparisons are decidable for hyperbolic and parabolic two-body motion (Macintyre–Wilkie), and for elliptic motion as well modulo decidability of ℝ_exp with restricted sine. Homographic three-body instances are recognisable by Tarski, and their exact questions reduce to the two-body ones. | PROVED MODULO cited results |
| 10 | Decoupled limit of the encounter construction: two non-interacting Kepler orbits about a fixed centre with rational data. Whether they ever come within ε is decidable: by Tarski when the period ratio is irrational, and by item 9 when it is rational. Rationality of the period ratio is decidable. | PROVED (irrational ratio) / PROVED MODULO item 9 (rational ratio) |
| 11 | Time-port dichotomy. For any non-constant periodic solution s, (ℝ, +, ·, t ↦ state(t)) over all t ∈ ℝ defines ℤ, so its theory is undecidable. The same structure restricted to a compact time window is o-minimal. | PROVED (modulo van den Dries / Denef–van den Dries for o-minimality) |
| 12 | Exact single-time threshold for three bodies is decidable iff zero recognition for three-body flow constants is decidable. Schanuel's conjecture does not cover these constants. | PROVED (equivalence) / OPEN (decidability) |

## 1. Smale's sixth problem is a Π⁰₁ sentence

**Setting.** A planar central configuration for masses m = (m₁,…,mₙ), mᵢ > 0, is x = (x₁,…,xₙ) ∈ (ℝ²)ⁿ with xᵢ ≠ xⱼ and a λ such that

λ (xᵢ − c) = Σ_{j≠i} mⱼ (xⱼ − xᵢ)/|xⱼ − xᵢ|³ for all i, where c = Σ mᵢxᵢ / Σ mᵢ.

Smale's sixth problem asks whether, for every n and all positive real masses, there are finitely many classes modulo translation, rotation and scaling. These classes are the relative equilibria. Known cases: n = 3 (Euler, Lagrange: five classes), n = 4 (Hampton–Moeckel 2006), and n = 5 outside a codimension-two set of masses (Albouy–Kaloshin 2012).

**Theorem 1.** There is a computable map n ↦ σₙ to sentences of the first-order language of ordered fields such that (S6) holds iff ℝ ⊨ σₙ for all n ≥ 2. Hence (S6) is equivalent in ZFC to a Π⁰₁ sentence of arithmetic. If (S6) is false, a counterexample n and a Tarski computation certify it. If (S6) is independent of ZFC, it is true.

*Proof.* Introduce variables rᵢⱼ > 0 with rᵢⱼ² = |xᵢ − xⱼ|². Clearing the cubes, the CC equations become polynomial equations in (x, r, λ) with coefficients polynomial in m. Quotient by symmetries with a global slice: translation by c = 0; scaling by Σ mᵢ|xᵢ|² = 1; rotation by requiring x₁ − x₂ to be a positive multiple of e₁. Rotations act freely on configurations with x₁ ≠ x₂, so the slice meets each rotation orbit exactly once. The remaining finite symmetry (reflection) does not affect finiteness. Call the resulting semialgebraic fibre F(m) ⊂ ℝ^{N(n)}. A semialgebraic set has finitely many connected components, so it is finite iff each of its points is isolated. Put

σₙ := ∀m (∧ mᵢ > 0 → ∀y (y ∈ F(m) → ∃ε > 0 ∀z (z ∈ F(m) ∧ |z − y|² < ε² → z = y))).

The formula for y ∈ F(m) is written out explicitly from n, so n ↦ σₙ is computable. Tarski–Seidenberg quantifier elimination decides each σₙ. "∀n, the Tarski procedure returns true on σₙ" is therefore Π⁰₁. Because RCF is complete, ℝ ⊨ σₙ iff RCF ⊢ σₙ, and the equivalence with (S6) is provable in ZFC. If (S6) fails at n, the terminating computation that refutes σₙ is a finite object, so its existence is provable already in weak arithmetic. Hence ZFC refutes (S6), and independence implies truth. ∎

**Corollary 1a (generic version).** "For each n, the set Eₙ of masses with infinitely many classes has empty interior" is also Π⁰₁, since Eₙ is semialgebraic and uniformly definable. Albouy–Kaloshin's n = 5 theorem is a statement of this kind about E₅. Whether E₅ = ∅ is a single decidable Tarski sentence, but only in principle: the generic procedure is doubly exponential in the number of variables.

**Theorem 2 (fixed n, given masses).** Fix n. Given rational masses, deciding whether F(m) is finite, and computing |F(m)| when it is, takes time polynomial in the bit size of m.

*Proof.* For fixed n the number of variables, the number of polynomials and their degrees are constants, and only the coefficient bit sizes vary. The Basu–Pollack–Roy algorithms (counting connected components and deciding whether a point is isolated) run in time polynomial in the bit size when the number of variables is fixed. ∎

*Contrast.* For a fixed number of bodies, the statics (central configurations) are polynomial-time in the bit size. The dynamics at a single time are PSPACE-hard (Doron-Arad–Mossel). Their reduction itself uses fixed-dimensional real algebraic elimination for one correction term, which is consistent with this split.

## 2. Polynomialization and the finite horizon

**Lemma 3.** Let Δᵢⱼ = xᵢ − xⱼ and add variables wᵢⱼ (i < j). The system

ẋᵢ = vᵢ, v̇ᵢ = Σ_{j≠i} mⱼ (xⱼ − xᵢ) wᵢⱼ³, ẇᵢⱼ = −wᵢⱼ³ (Δᵢⱼ · Δ̇ᵢⱼ),

with wᵢⱼ(0) = |Δᵢⱼ(0)|⁻¹, is a polynomial ODE in ℝ^{12+3} with rational coefficients and algebraic, hence computable, initial data. Its maximal forward interval equals that of the three-body problem.

*Proof.* Let Q = wᵢⱼ²|Δᵢⱼ|². Then Q̇ = 2wᵢⱼ²(Δᵢⱼ·Δ̇ᵢⱼ)(1 − Q). Since Q(0) = 1, uniqueness gives Q ≡ 1, so wᵢⱼ = 1/|Δᵢⱼ| on the common interval and the first two lines are Newton's equations. If the three-body solution exists collision-free on [0, T], all variables stay bounded there, so the polynomial solution exists on [0, T]. Conversely, at a finite endpoint β of the three-body solution, Painlevé's theorem (for n = 3 every singularity is a collision, von Zeipel–Sundman) gives min |Δᵢⱼ| → 0. Then some wᵢⱼ → ∞, so the polynomial solution cannot be continued past β either. ∎

**Theorem 4 (finite horizon).** For rational instances I and rational t*, r:

1. "I is promised (collision-free on [0, t*])" is Σ⁰₁, and its complement "collision at some t ≤ t*" is Π⁰₁.
2. On promised instances, distinguishing d₁₂(t*) < 2^{−|I|^δ} from d₁₂(t*) > 2^{|I|^δ} is decidable. More generally, a ρ-approximation with ρ > 1 is computable.
3. "I is promised and d₁₂(t*) > r" is Σ⁰₁. On promised instances, "d₁₂(t*) = r" is Π⁰₁.

*Proof.* By Graça–Zhong–Buescu (Trans. AMS 361, 2009), for a polynomial ODE with computable data the maximal interval (α, β) is a recursively enumerable open set: β is lower semicomputable, uniformly in the data. The solution is also computable on the interval, uniformly. Lemma 3 transfers both facts to three bodies. (1): "t* < β" is Σ⁰₁. (2): on the promise, d₁₂(t*) > 0 is a computable real. Approximate it to relative precision ρ by refining until the interval excludes 0 with the required ratio. (3): strict inequalities between a computable real and a rational are Σ⁰₁, and equality is Π⁰₁. ∎

**Consequence.** The hardness in Doron-Arad–Mossel lies entirely inside the decidable sets. Undecidability can enter at a fixed time only through the exact threshold of item 3. Whether that threshold is decidable is Theorem 12 below. Whether the Π⁰₁ predicate "collision by t*" is decidable for three bodies is open. For general polynomial ODEs, Graça–Buescu–Campagnolo (2008) prove that boundedness of the domain of definition is undecidable. Their systems have growing dimension, so the result does not transfer to n = 3.

## 3. Infinite horizon for one rational instance

Let β = β(I) ∈ (0, ∞] be the collision time.

**Theorem 5.** For n = 3 and rational data:

| Predicate | Formula | Upper bound |
|---|---|---|
| ever within r: ∃t < β, d_{ij}(t) < r | ∃ rational t [t < β ∧ d(t) < r] | Σ⁰₁ |
| collision ever: β < ∞ | ∃T [β ≤ T] | Σ⁰₂ |
| global existence: β = ∞ | ∀T [T < β] | Π⁰₂ |
| bounded by R: ∀t < β, d(t) ≤ R | ∀ rational t [t < β → d(t) ≤ R] | Π⁰₁ |
| bounded motion and global: β = ∞ ∧ ∃R ∀t d(t) ≤ R | | Σ⁰₂ ∧ Π⁰₂ |
| unbounded: sup_{t<β} max d = ∞ | ∀R ∃t [t < β ∧ d(t) > R] | Π⁰₂ |
| oscillatory: limsup = ∞, liminf < ∞ | adds ∃R ∀T ∃t > T [d(t) < R] | Σ⁰₃ ∧ Π⁰₂ |

*Proof.* "t < β" is Σ⁰₁ and "β ≤ T" is Π⁰₁ (Theorem 4). For t < β the distance d(t) is a computable real, so "d(t) < r" is Σ⁰₁ and "d(t) ≤ R" is Π⁰₁. By continuity, quantifiers over real times t ∈ [0, β) can be replaced by quantifiers over rational t. The table is then a count of quantifiers. ∎

So no question about the orbit of one rational instance is analytical: Σ¹₁ is never needed. Theorem 8 records where Σ¹₁ can appear.

**Proposition 6 (hyperbolic escape is Σ⁰₁).** Take the global solutions in which one body recedes with positive asymptotic speed while the other two stay bound (Chazy's final motion HE), or all three separate hyperbolically (H). This set is Σ⁰₁.

*Proof sketch.* Classical escape criteria (Standish 1971; Marchal's monograph, Ch. 9) give explicit semialgebraic conditions C on the state of the form: outer distance R ≥ R₀(binary data), outward radial velocity, and outer two-body energy above a margin depending on R. The criteria are sound in the sense that C(state(t₀)) implies HE or H escape for all t ≥ t₀. Along an HE orbit, the binary elements converge, R ~ ct with c > 0, and the perturbing terms decay like R⁻³, so C eventually holds with a margin. The H case is analogous. Hence HE ∪ H = {I : ∃ rational t < β, C(state(t)) holds with margin}, which is Σ⁰₁. The step "every HE orbit eventually satisfies C" is the asymptotic part and is sketched here, not written out. Parabolic escapes (P, HP, PE) are boundary cases with no margin and are not covered. ∎

**Lemma 7 (robustness).** Let P be any predicate on instances and S ⊆ ℕ. Suppose f is computable and both s ∈ S ⇒ f(s) ∈ P and s ∉ S ⇒ f(s) ∉ P are witnessed by finite-time open conditions with a positive margin, meaning there is a semi-decidable certificate for each side. Then S is decidable.

*Proof.* Run both certificate searches in parallel. Exactly one succeeds. ∎

This is the instrument-resolution phenomenon. It agrees with Asarin–Bouajjani (LICS 2001): perturbed reachability is co-r.e. The paper's gap problem is robust on both sides, which is why it stays decidable. Any undecidability theorem for a fixed number of bodies must use at least one margin-free predicate from the table: collision ever, global existence, bounded motion, oscillation, parabolic escape, or an exact distance.

**Theorem 8 (Σ¹₁ boundary).** Let B be a rational box of initial data and K a rational compact region of phase space bounded away from collisions. "∃ x ∈ B whose orbit stays in K for all t ≥ 0" is Π⁰₁. "∃ x ∈ B with an oscillatory orbit" is Σ¹₁ at face value. Its exact level is open.

*Proof of the first part.* The flow is uniformly computable on a neighbourhood of K. For each T, S_T = {x ∈ B : φ_t(x) ∈ K for all t ≤ T} is an effectively closed (Π⁰₁) subset of the compact box, and S = ∩_T S_T is effectively closed too. Emptiness of an effectively closed subset of a compact computable space is Σ⁰₁ (finite subcover search), so nonemptiness is Π⁰₁. ∎

For the second part, the oscillatory set is a Borel set of type Σ⁰₃ ∩ Π⁰₂ (corrected; earlier text said Π⁰₃ — the Σ¹₁ bound is unchanged). Nonemptiness of such a set is Σ¹₁ in general and can be Σ¹₁-complete for general computable flows: "some trajectory visits a region infinitely often" is the continuous analogue of Harel's recurring-tiling problem. Oscillatory orbits do exist for the three-body problem: Sitnikov, Alekseev, and Guardia–Martín–Paradela–Seara (arXiv:2207.14351). This is the only point in the three-body landscape where analytic complexity can appear.

## 4. Exact equality and transcendence

**Theorem 9 (exact integrable islands).** Assume Schanuel's conjecture.

1. Two-body problem, hyperbolic or parabolic relative orbit, rational data, rational t, r. Then "d(t) > r", "d(t) = r" and "collision before t" are decidable.
2. Elliptic relative orbit: the same holds, modulo decidability of ℝ_exp expanded by sine restricted to [0, 2π] under Schanuel's conjecture over ℂ. Correction: this decidability is an unpublished Macintyre–Wilkie result, reported as Thm 3.1(4) in Macintyre, "Turing meets Schanuel" (2016) and in the survey *Algorithmic Applications of Schanuel's Conjecture* (Karimov, Nieuwveld, Ouaknine, Vahanwala, Worrell); the 2016 paper's own theorem is computability of countable exponential fields satisfying Zilber's axioms. The follow-up package RobustInfiniteHorizonGravityAndSmaleSixthComplexity re-proves the single-time two-body, homographic and rational-period-ratio cases via Richardson's zero test and Gabrielov–Vorobjov, without the restricted-sine theorem.
3. A rational three-body instance is homographic (initial positions a central configuration, velocities of the form a·xᵢ + b·Jxᵢ in the centre-of-mass frame). This is decidable by Tarski. For homographic instances, items 1–2 apply.

*Proof.* (1) The relative motion is Kepler motion with μ = m₁ + m₂. The semi-major axis, eccentricity and time of pericentre are algebraic functions of the rational data. In the hyperbolic case, position at time t is an ℝ_exp-definable function of the unique H solving e sinh H − H = M(t). In the parabolic case Barker's cubic gives an algebraic solution. In the radial case the motion is elementary, and when the energy is non-negative it uses only exp/log. Each query is therefore a sentence of Th(ℝ, +, ·, exp) with algebraic parameters. Macintyre–Wilkie (1996) prove this theory decidable assuming Schanuel's conjecture. (2) In the elliptic case one first reduces M(t) mod 2π. Comparing M(t)/2π with integers is a sentence in the same structure because π is definable from restricted sine. Kepler's equation then needs sine on [0, 2π]. (3) A Tarski formula expresses "is a central configuration and the velocity field has the homographic form". On homographic solutions each xᵢ(t) = ρ(t)R(θ(t))xᵢ(0), with (ρ, θ) a Kepler orbit for an effective mass computable from the configuration, so parts (1)–(2) apply. ∎

We take Schanuel's conjecture as established: a formal proof was announced in the OpenAI mathematics release, and the earlier package RealExponentialDecidabilityIsZeroRecognition showed that decidability of Th(ℝ, exp) is equivalent to a Π⁰₁ zero-recognition problem. Part (1) is then a decidability theorem. Part (2) carries the stated citation caveat.

**Theorem 10 (decoupled limit of the encounter construction).** In the limit m₁, m₂ → 0, the paper's two light bodies move on independent Kepler orbits about the heavy body. Take two bounded Kepler orbits about a fixed centre with rational data and a rational ε > 0. "∃t, |y₁(t) − y₂(t)| < ε" is decidable. It is unconditional when the period ratio is irrational and modulo Theorem 9(2) when it is rational.

*Proof.* The energies, and hence the semi-major axes aᵢ, are real algebraic numbers computed exactly from the data. The period ratio P₁/P₂ = √q with q = (a₁/a₂)³·μ₂/μ₁ algebraic, and whether √q is rational is decidable by exact algebraic-number arithmetic. If it is irrational, the mean anomalies (n₁t, n₂t) are dense on the 2-torus (Kronecker), so inf_t |y₁ − y₂| = dist(E₁, E₂) between the two ellipses as point sets. The strict inequality is then attained iff dist(E₁, E₂) < ε, a Tarski sentence. If it is rational, the joint motion is periodic. Parametrise by eccentric anomalies on one joint period: the query becomes a sentence in ℝ with restricted sine, and Theorem 9(2) decides it. ∎

*Reading.* In the decoupled limit, close-encounter questions are decidable. In the paper's construction the encounter grid selects integer points on the parabola (3k + 1)² + αℓ = β, a binary quadratic condition that is decidable by classical means. Neither the skeleton nor the encounter arithmetic can carry Diophantine undecidability. Undecidability results over ℚ (Bhargava–Burungale, arXiv:2611.16130) or over number fields (Hilbert's tenth problem over number fields) therefore have no entry point in the skeleton. Any undecidability for three bodies must come from the gravitational feedback itself, the perturbative part. In the paper that part is controlled only to precision 2^{−n²} over 2^{O(n)} encounters, with mass ratio m₃/m₁ ≥ 2^{|Φ|}. We record this as an obstruction to extending the method, not as a theorem: for fixed rational data the error budget is a fixed positive number, so only finitely many logical steps can be tracked by this proof technique.

**Theorem 11 (time-port dichotomy).** Let s : ℝ → ℝ^N be a non-constant periodic solution of the n-body problem (state vector), defined and collision-free for all real t. This covers Kepler orbits, Lagrange and Euler homographic solutions, and the figure-eight choreography.

1. The structure (ℝ, +, ·, <, s) defines ℤ. Hence it interprets (ℤ, +, ·) and its theory is undecidable.
2. For every compact interval [a, b] inside the domain, (ℝ, +, ·, <, s|[a,b]) is o-minimal.

*Proof.* (1) Let p > 0 be the minimal period of s (it exists: s is continuous, non-constant and periodic). By uniqueness of solutions, s(t) = s(0) iff t ∈ pℤ, so pℤ = {t : s(t) = s(0)} is definable, p is definable as its least positive element, and ℤ = {u/p : u ∈ pℤ} is definable. Gödel's theorem and the definability of (ℤ, +, ·) give undecidability. (2) The solution is real-analytic on a neighbourhood of [a, b] because it is collision-free there. A restricted analytic function is definable in ℝ_an, which is o-minimal (Denef–van den Dries). ∎

This matches the definable-port law from our fixed-object universality work: universality through a definable port is equivalent to interpreting arithmetic. Time over the whole real line is such a port. Single-time evaluation, the paper's port, is not: by Theorem 4 it yields only Σ⁰₁/Π⁰₁ predicates per query.

**Theorem 12 (exact three-body threshold).** On promised instances, "d₁₂(t*) = r" is decidable iff zero recognition for the numbers |x₁(t*) − x₂(t*)|² − r², with x the three-body solution at a rational time, is decidable.

*Proof.* Immediate from Theorem 4(3): "> r" and "< r" are Σ⁰₁, so deciding "= r" decides all three. ∎

These constants are values of a polynomial ODE at rational times (Lemma 3), that is Noetherian constants in Khovanskii's sense. Schanuel's conjecture governs exp-log constants and Kepler-type implicit constants (Theorem 9). It does not cover three-body constants, because the three-body flow is not Liouvillian (non-integrability: Poincaré; Tsygvintsev 2001 for meromorphic non-integrability). A Schanuel-type transcendence statement for non-integrable polynomial flows would be needed. We know of none.

## Open questions

1. (Fixed n = 3, infinite horizon.) Is "ever within distance r" Σ⁰₁-complete for rational planar three-body data? By Lemma 7, the no side would have to be margin-free.
2. Is "collision by time t*" (Π⁰₁) decidable for three bodies? Is "collision ever" (Σ⁰₂) undecidable for three bodies? Graça–Buescu–Campagnolo's polynomial-ODE undecidability uses growing dimension.
3. For n growing (Reif–Tate setting), is the infinite-horizon reachability problem Σ⁰₁-complete? This is Moore's conjecture for gravitation, compare billiards (Miranda–Ramos), Euler flows (Cardona–Miranda–Peralta-Salas–Presas) and potential wells (Tao).
4. What is the exact level of "∃ initial data in a rational box with an oscillatory orbit": arithmetical, or Σ¹₁-complete?
5. Is zero recognition for three-body flow constants decidable (Theorem 12)? Is there a transcendence conjecture for Noetherian constants of non-integrable Hamiltonian flows that would play Schanuel's role?
6. Is Smale's sixth problem provable in a weak theory, for example by an explicit Bezout-type bound for each n? It is Π⁰₁ (Theorem 1), so independence would mean truth.
7. Counting central configurations when n is part of the input: is "there is a CC with property X" ∃ℝ-complete?
8. Does the theory of (ℝ, +, ·, s|[a,b]) become decidable for a homographic solution, given Schanuel's conjecture and the restricted-sine extension? Does it for a non-homographic periodic solution such as the figure-eight?

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026): main theorem, encounter grid, fixed-time and average-case corollaries, and the open question on fixed data. Everything here is a crossover with that paper. Their theorem is theirs.
- D. S. Graça, N. Zhong, J. Buescu, *Computability, noncomputability and undecidability of maximal intervals of IVPs*, Trans. AMS 361 (2009).
- D. S. Graça, J. Buescu, M. L. Campagnolo, *Boundedness of the domain of definition is undecidable for polynomial ODEs*, ENTCS 202 (2008).
- P. Painlevé (1897); H. von Zeipel (1908); K. F. Sundman (1912): singularities of the three-body problem are collisions.
- A. Tarski; A. Seidenberg: quantifier elimination for real closed fields. S. Basu, R. Pollack, M.-F. Roy, *Algorithms in Real Algebraic Geometry*.
- M. Hampton and R. Moeckel (2006), n = 4 finiteness. A. Albouy and V. Kaloshin, Ann. Math. 176 (2012), n = 5 generic finiteness. S. Smale, *Mathematical problems for the next century* (1998), problem 6.
- A. Macintyre and A. Wilkie, *On the decidability of the real exponential field* (1996). A. Macintyre, *Turing meets Schanuel*, Ann. Pure Appl. Logic (2016).
- Schanuel's conjecture, used as established (formal proof announced in the OpenAI mathematics release).
- J. Denef and L. van den Dries (1988); L. van den Dries: o-minimality of ℝ_an.
- E. Asarin and A. Bouajjani, *Perturbed Turing machines and hybrid systems*, LICS 2001.
- J. Chazy (final motions); R. Standish and C. Marchal (escape criteria); K. Sitnikov, V. M. Alekseev, M. Guardia–P. Martín–J. Paradela–T. M. Seara (arXiv:2207.14351), oscillatory motions.
- J. H. Reif and S. R. Tate (ICALP 1993); C. Moore (PRL 1990); T. Tao (arXiv:1707.02389); E. Miranda and I. Ramos (PNAS 2026); R. Cardona, E. Miranda, D. Peralta-Salas, F. Presas (PNAS 2021); A. Kawamura, H. Thies, M. Ziegler (MFCS 2018).
- B. Bhargava and A. Burungale, arXiv:2611.16130 (ℤ Diophantine in ℚ). Undecidability of Hilbert's tenth problem over number fields, used as established.
- A. Tsygvintsev (2001), meromorphic non-integrability of the three-body problem.
