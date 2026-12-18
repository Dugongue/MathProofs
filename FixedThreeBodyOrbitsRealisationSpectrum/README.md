# What one fixed three-body orbit computes with only time as input: the realisation spectrum

Status: Informal, for review.

Doron-Arad and Mossel (arXiv:2612.22767) prove that predicting the distance between two of three Newtonian bodies within a factor 2^{|I|^δ} is PSPACE-hard. Their reduction varies the masses (ratio ≥ 2^{|Φ|}), positions and velocities, and they ask whether hardness survives with fixed masses, positions and velocities and only the time as input. The companion package ThreeBodyPredictionWithOnlyTimeAsInput showed, modulo the Alekseev–Moser symbolic dynamics of the Sitnikov problem, that one fixed *real* datum makes binary-time sign prediction universal, and it posed conjectures C1 (fixed rational data), C2 (positive third mass) and C3 (equal masses). This note sharpens that picture into an exact **realisation spectrum**: which languages a single fixed orbit can realise at binary or unary time, as a function of how complicated its initial condition is allowed to be. (1) For the paper's own quantity (the distance between two bodies, not a sign), one fixed real Sitnikov datum is universal with an **exponential gap factor 2^{Ω(|t|)}**, far beyond the 2^{|I|^{1/5}} of the varying-data theorem. The only physical input beyond Moser's theorem is an elementary excursion lemma, proved here. (2) At unary time, fixed real data realise exactly the languages that many-one reduce to tally sets. (3) Computable data realise only decidable languages, and polynomial-time computable data only languages in EXP. These upper bounds are unconditional, via the Pouly–Graça theorem, whose statement we checked against the source. (4) Conversely, every decidable language is realised by a datum computable from a low degree, modulo Moser. Under an explicit effectivity hypothesis on Moser's horseshoe, every decidable language is realised by a computable datum and every EXP language by a **polynomial-time computable** datum. So binary-time prediction for one fixed, explicitly computable Sitnikov orbit is EXP-complete. Hence C1 is exactly the question of whether *rational* points of the three-body flow can carry what polynomial-time computable reals provably can. (5) C2: the positive-third-mass case is Alekseev's own setting. We prove a general transfer theorem from time-coded symbolic dynamics to universality, so C2 holds modulo Alekseev's theorem in its timed form. For fixed masses that are not all equal, in the full planar problem, the hyperbolic horseshoe of Guardia–Martín–Paradela–Seara reduces bounded-mass-ratio universality to one timing statement, which we isolate. Equal masses remain open. (6) A definability obstruction: the time-port of every oscillating orbit, even a periodic one with rational data, already interprets arithmetic (via Hieronymi's theorem). So the "definable port ⇔ universality" law cannot detect the difference between easy and hard fixed orbits.

## Results

| # | Statement | Status |
|---|---|---|
| E | Excursion lemma for the Sitnikov equation: an excursion of duration T has height ≤ (2√2·T/π)^{2/3}; a time at distance ≥ d from both ends of its excursion has \|z\| ≥ ((d − 2.64)/1.87)^{2/3} | PROVED |
| A1 | Time-coded transfer: any flow with time-coded symbolic dynamics (hypothesis TC) has one fixed real datum to which every language reduces (≤ᵖₘ) at binary time, via a sign readout with the promise \|z\| ≥ 1 | PROVED (given TC) |
| A2 | Distance version: under TC plus excursion shape bounds, every language reduces to the paper's gap problem for one fixed real datum with factor ρ(ℓ) = 2^{ℓ/C} | PROVED (given TC) |
| A3 | The Sitnikov problem satisfies TC with c = B = 2π, so A1 and A2 hold there. A2 gives an exponential-gap, distance-readout universal datum | PROVED MODULO Moser |
| B1 | Unary time, arbitrary real datum: the realised languages are exactly those ≤ᵖₘ some tally set | PROVED MODULO Moser (⊇); PROVED (⊆) |
| B2 | Computable datum ⇒ realised languages are decidable; poly-time computable datum ⇒ in EXP (binary time), in P (unary time) | PROVED (Pouly–Graça, verified) |
| B3 | Every decidable L is realised by a Sitnikov datum of low degree; every L by one low over L | PROVED MODULO Moser |
| B4 | Under hypothesis EH (effective Moser horseshoe): every decidable L by a computable datum, every L ∈ EXP by a polynomial-time computable datum. Hence there is a fixed polynomial-time computable real Sitnikov datum whose binary-time sign (and distance-gap) prediction is EXP-complete | PROVED MODULO Moser + EH |
| C2 | Full three-body problem, small positive third mass, isosceles (Sitnikov) configuration: A1 and A2 hold | PROVED MODULO Alekseev's theorem in timed form (timed form not verified against the original) |
| G | Full planar problem with fixed masses not all equal: A1 and A2 hold provided the Guardia–Martín–Paradela–Seara horseshoe satisfies the timing statement (T) of §5 | CONJECTURE (reduced to (T); half of (T) verified in their Lemma) |
| H | The zero set of z along any Sitnikov orbit with infinitely many zeros and gaps o(t), with the real field, defines ℤ, hence every projective set | PROVED MODULO Hieronymi (2010) |
| C3 | Equal masses: real-data universality, and PSPACE-hardness with varying data and bounded ratio | OPEN (no proof; obstruction to the shift route given in §6) |

---

## 0. Setting

**The Sitnikov problem.** Two primaries of mass ½ each move on Kepler ellipses of eccentricity e and period 2π in the plane z = 0, with centre of mass at the origin. Each is at distance r(t) ∈ [(1−e)/2, (1+e)/2] from the origin. A massless third body moves on the z-axis:

  z̈ = −z / (r(t)² + z²)^{3/2}.  (S)

The setting is checked against Guardia–Martín–Paradela–Seara (arXiv:2207.14351, §1.3) and against arXiv:2610.25750 (§2.1). Collisions are impossible, since r(t) > 0. Write D(t) = ‖x₃(t) − x₁(t)‖ = (r(t)² + z(t)²)^{1/2}. This is the paper's quantity, after relabelling the bodies.

Some elementary facts follow from (S). Zeros of z are transversal: z = ż = 0 forces z ≡ 0. Consecutive zeros are at least π·((1−e)/2)^{3/2} apart, because the restoring force is at most z/r_min³. The same equation, written as a polynomial ODE, is

  X, Ẋ ∈ ℝ², Ẍ = −X u³, u̇ = −u³(X·Ẋ), z̈ = −z w³, ẇ = −w³(X·Ẋ/4 + zż),

with u = 1/|X| and w = (|X|²/4 + z²)^{−1/2}.

**Moser's theorem (cited).** (Moser, *Stable and Random Motions in Dynamical Systems*, 1973, Ch. III; after Sitnikov 1960 and Alekseev 1968–69.) For all sufficiently small e > 0 there is m₀ such that every sequence (s_k) of integers ≥ m₀ is realised by a solution of (S). Its consecutive zeros t_k satisfy s_k = ⌊(t_{k+1} − t_k)/2π⌋. The proof constructs a quadrilateral Q in the section {z = 0}, vertical strips V_k (k ≥ m₀) and horizontal strips H_k = φ(V_k) under the return map φ, with Moser's cone conditions and contraction μ < 1.

**Problems.** A datum S is fixed. For the *sign problem* the input is a time t (binary, or unary) and the task is to decide sign z(t) under the promise |z(t)| ≥ 1. For the *gap problem* FD(S, ρ) (the paper's notion) the input is t and the output is a ρ(|t|)-approximation of D(t). A language L reduces to it if a poly-time map x ↦ (t, r) satisfies L(x) = 1 ⇒ r < D(t)/ρ and L(x) = 0 ⇒ r ≥ ρD(t). L is *realised* by S if L ≤ᵖₘ the sign problem, or the gap problem, of S.

---

## 1. The excursion lemma

**Lemma E.** Let 0 < e < 1, and let (a, b) be an excursion of a solution of (S): z ≠ 0 on (a, b) and z(a) = z(b) = 0. Put T = b − a.

1. sup_{(a,b)} |z| ≤ (2√2·T/π)^{2/3}. In particular D ≤ (2√2·T/π)^{2/3} + 1 on [a, b].
2. If q ∈ (a, b) with q − a ≥ d and b − q ≥ d, then |z(q)| ≥ ((d − 2.64)/1.87)^{2/3} whenever d > 2.64. In particular d ≥ 2π gives |z(q)| > 1.5.

*Proof.* Assume z > 0 on (a, b); the other case is symmetric. Write a(t, z) = z/(r(t)² + z²)^{3/2} for the restoring acceleration. Since r(t) ≤ 1,

  a₁(z) := z/(1 + z²)^{3/2} ≤ a(t, z) ≤ 1/z².

(1) Let H = max z, attained at t_m. On (t_m, b), z̈ < 0 and ż(t_m) = 0, so z decreases strictly and we can parametrise by height. Since d(ż²/2)/dz = z̈, the speed at height h satisfies ż²/2 = ∫_h^H a ≤ 1/h − 1/H. So b − t_m ≥ ∫₀^H dh/√(2(1/h − 1/H)) = (π/2√2)·H^{3/2}, the radial Kepler fall time. Hence T ≥ (π/2√2)H^{3/2}.

(2) Suppose first that ż(q) ≤ 0. From height h₀ = z(q), the body moves monotonically down to 0, since z̈ < 0. The speed at height y satisfies ż² ≥ 2∫_y^{h₀} a₁. So b − q ≤ F(h₀) := ∫₀^{h₀} dy/√(2∫_y^{h₀}a₁).

To bound F, note that a₁(z) ≥ 2^{−3/2}z⁻² for z ≥ 1, so the part above height 1 takes at most the Kepler fall time with GM = 2^{−3/2}, which is 2^{3/4}(π/2√2)h₀^{3/2} ≤ 1.87h₀^{3/2}. Also a₁(z) ≥ 2^{−3/2}z for z ≤ 1, so the part below height 1 takes at most the quarter period (π/2)·2^{3/4} ≤ 2.64 of the weaker linear force. Extra speed gained above height 1 only shortens it.

So d ≤ b − q ≤ 1.87h₀^{3/2} + 2.64. If ż(q) > 0, the same bound applies to q − a, because (S) keeps its form under time reversal t ↦ −t, with r(−t) obeying the same bounds. ∎

---

## 2. Time-coded symbolic dynamics and universality

**Hypothesis TC (time-coded symbolic dynamics).** A fixed flow, a continuous readout ζ (a sign coordinate) or D (a distance), and constants c > 0 (a polynomial-time computable real), B ≥ 0 and m₀ satisfy the following. For every sequence (s_j)_{j≥1} of integers ≥ m₀ there is a solution with event times 0 = t₁ < t₂ < ⋯ (the zeros of ζ, all transversal) such that

  t_{j+1} − t_j ∈ [c·s_j − B, c·s_j + B].

For the distance version we also require shape bounds: there are A, B′, α > 0 such that on [t_j, t_{j+1}] we have D ≤ A(1 + t_{j+1} − t_j)^α, and D(q) ≥ A⁻¹(d − B′)^α when q is at distance ≥ d from both t_j and t_{j+1}.

The Sitnikov problem satisfies TC with c = 2π, B = 2π, α = 2/3 (Moser's theorem and Lemma E). The proofs below are written for these constants; the general case changes only constants.

### Theorem A1 (sign universality)

For every L ⊆ {0,1}* there is a fixed real datum S_L such that L ≤ᵖₘ the binary-time sign problem of S_L. The promise |z| ≥ 1 holds at every time the reduction produces.

*Proof.* This repeats the companion package's argument, with the margin made explicit. Index strings by k(x) = value of the binary string 1x. Put L_k = L(x_k), N = m₀, M_k = 4k + 8, and

  s_{2k−1} = N + M_k·L_k,  s_{2k} = N + M_k·(1 − L_k).

Each pair sums to 2N + M_k. Put Σ_k = Σ_{i<k}(2N + M_i) = 2N(k−1) + 2k(k−1) + 8(k−1). Each gap lies in [2πs_j, 2π(s_j + 1)], so t_{2k−1} ∈ [2πΣ_k, 2π(Σ_k + 2k − 2)].

Let q_k be an integer with 2π(Σ_k + N + 2k) < q_k < 2π(Σ_k + N + 2k + 1). It needs π to O(log k) bits.

- If L_k = 0: t_{2k} ≤ 2π(Σ_k + N + 2k − 1) < q_k − 2π, and t_{2k+1} ≥ 2π(Σ_k + 2N + M_k) > q_k + 2π. So q_k lies in (t_{2k}, t_{2k+1}), at least 2π from both ends.
- If L_k = 1: t_{2k−1} < q_k − 2π, and t_{2k} ≥ 2π(Σ_k + N + M_k) > q_k + 2π, since M_k ≥ 2k + 3. So q_k lies in (t_{2k−1}, t_{2k}), at least 2π from both ends.

The sign alternates between excursions, and reflecting z ↦ −z normalises it, so sign z(q_k) = +1 iff L_k = 1. By Lemma E(2), |z(q_k)| > 1. The datum S_L is the state of Moser's solution at t₁. ∎

### Theorem A2 (distance-gap universality, exponential factor)

There is an absolute constant C such that for every L there is a fixed real Sitnikov datum S_L with L ≤ᵖₘ FD(S_L, ρ), where ρ(ℓ) = 2^{ℓ/C}. Distinguishing D(t) ≤ Z from D(t) ≥ ρ(|t|)²·Z at the produced times is equivalent to deciding L.

*Proof.* Unlike a sign, a distance cannot tell which of two long excursions we are in. So the yes-case must sit in the middle of a long excursion, where D is large, and the no-case inside a run of short excursions, where D is small. The run must be wide enough to absorb the accumulated timing uncertainty.

**Construction.** Block k (for k ≥ 1) has R_k + 1 gaps, in one of two orders depending on L_k:

- L_k = 1: (b_k, a_k, a_k, …, a_k), with R_k copies of a_k;
- L_k = 0: (a_k, …, a_k, b_k).

Both orders have the same number of gaps and the same nominal sum b_k + R_k·a_k. With λ_k = 64k³:

  a_k = 2(k + N), R_k = 3λ_k + 6, E_k = λ_k(a_k + 1),
  G_k = Σ_{j<k}(R_j + 1), b_k = G_k + 2E_k, c_k = G_k + E_k, Σ_k = Σ_{j<k}(b_j + R_j·a_j).

G_k and Σ_k are explicit polynomials in k of degrees 4 and 5, so they are computable in time poly(log k).

**Timing.** Block k starts at a zero T_k ∈ [2πΣ_k, 2π(Σ_k + G_k)], because each of the G_k earlier gaps contributes uncertainty at most 2π. Let q_k be a rational with |q_k − 2π(Σ_k + c_k)| ≤ 1.

- **L_k = 1.** The long excursion is [T_k, T_k + g] with g ∈ [2πb_k, 2π(b_k + 1)]. Then q_k − T_k ≥ 2πE_k − 1 and T_k + g − q_k ≥ 2π(b_k − c_k) − 1 = 2πE_k − 1. By Lemma E(2), D(q_k) ≥ |z(q_k)| ≥ E_k^{2/3} =: Y.
- **L_k = 0.** The run of short excursions covers [T_k, T_k + 2πR_k·a_k]. We have q_k ≥ T_k. We also have q_k < 2π(Σ_k + G_k + E_k + 1) ≤ T_k + 2πR_k·a_k, because R_k·a_k ≥ G_k + E_k + 1. That inequality holds since G_k ≤ k(3λ_k + 7), λ_j being increasing:

  R_k·a_k − (G_k + E_k + 1) ≥ (6λ_k + 12)(k + N) − k(3λ_k + 7) − λ_k(2k + 2N + 1) − 1 = λ_k(k + 4N − 1) + 5k + 12N − 1 > 0.

  So q_k lies in a short excursion of duration < 2π(a_k + 1), and Lemma E(1) gives D(q_k) ≤ (4√2(a_k + 1))^{2/3} + 1 ≤ 4.5(a_k + 1)^{2/3} =: Z.

**Gap.** Y/Z ≥ λ_k^{2/3}/4.5 = 16k²/4.5 > 3k². All quantities are poly(k), so |q_k| ≤ C₀·log k. With C = 2C₀ we get ρ(|q_k|) ≤ k/2, so we can choose a poly-time computable rational threshold r_k ∈ [ρZ, Y/ρ). For example, take r_k = 5ρ·w² with w = ⌈(a_k + 1)^{1/3}⌉. Then every ρ-approximation y of D(q_k) satisfies [y > r_k] = L_k. All symbols are ≥ N = m₀, so Moser's theorem provides the orbit. ∎

**Remarks.**

- The factor 2^{Ω(|t|)} is exponential in the input length, while the paper's varying-data theorem gives 2^{|I|^δ} with δ < 1/4. The price is real, non-rational data, together with the restricted problem; §4 recovers the full problem modulo Alekseev.
- This is the standard-model counterpart of the observation of Vasiliev–Pavlov, surveyed in arXiv:2612.22767, that Sitnikov prediction at time t can require reading Θ(t) digits of the initial state.

---

## 3. The realisation spectrum of a fixed orbit

Fix the Sitnikov problem with Moser's e. "Realised" refers to the sign problem with the promise |z| ≥ 1, or equally to the gap problem of A2.

| Datum allowed | Unary time | Binary time |
|---|---|---|
| any real | exactly the languages ≤ᵖₘ a tally set (B1) | all languages (A1, A2) |
| low over L | — | every L (B3) |
| computable | decidable languages ≤ᵖₘ a tally set | exactly the decidable languages (⊆ B2; ⊇ B3 low, B4 computable under EH) |
| polynomial-time computable | exactly P (nontrivial) | ⊆ EXP (B2); = EXP under EH (B4) |
| rational | ⊆ P | ⊆ EXP; ⊇ PSPACE is conjecture C1 |

**B1.** (⊆) The unary-time sign problem is a promise problem over tally inputs 1^t, so anything that reduces to it reduces to the tally set {1^t : z(t) > 0}. (⊇) Let L ≤ᵖₘ T via f, with T tally. Map x to the unary time q_j if f(x) = 1^j, and to a fixed no-instance time if f(x) is not of the form 1^j. Here q_j is from Theorem A1, with the datum realising the set {x_j : 1^j ∈ T}; it has O(j²) size in unary. ∎

**B2.** Suppose S is computable. At a promised time, the sign of z(t) (or a factor-2 value of D, since D ≥ (1−e)/2) is determined by a finite-precision computation, so L is decidable.

Now suppose S is polynomial-time computable. The polynomial system of §0 has dimension 8. Along the orbit, |z| ≤ (2√2·t/π)^{2/3} + O(1) by Lemma E(1), and the other variables are bounded, so the Pouly–Graça pseudo-length Len(0, t) = ∫₀ᵗ Σp·max(1, ‖Y‖)^{deg p} is poly(t).

By their Theorem (Complexity and correctness of SolvePIVPEx; checked against the source), Y(t) is computed from a rational initial value to accuracy ε in time poly(deg p, Len, log‖Y₀‖, log Σp, −log ε)^d. By their initial-value dependency theorem, an initial error η is amplified by at most exp(deg p · Σp ∫(ε + ‖Y‖)^{deg p − 1}) = exp(O(Len)). So computing the datum to O(Len) bits suffices. That is poly(t) bits, i.e. time poly(t): polynomial for unary t, exponential for binary t. ∎

**B3 (low datum, modulo Moser).** Let s = s(L) be the gap sequence of Theorem A1, and let P_s be the set of section points p = (phase, ż) in the box [0, 2π] × [½, 10] whose forward zeros satisfy t_{j+1} − t_j ∈ [2πs_j, 2π(s_j + 1)] for all j. By Moser, P_s ≠ ∅. The box contains Moser's quadrilateral, which lies near the parabolic crossing speed √(2/r) ∈ [√2, 3]. The proof of A1 used only these closed windows, so every p ∈ P_s realises L.

P_s is closed. If p_n → p with windowed zeros, pass to a subsequence with convergent zero times. The limits are zeros of p's orbit, spaced ≥ π r_min^{3/2} apart. No extra zero lies between consecutive limits, since transversal zeros persist under perturbation.

Its complement is c.e. relative to s: failure is witnessed by validated finite-time integration with strict inequalities, either a transversal zero outside a window or z bounded away from 0 past a window's end. So P_s is a nonempty Π⁰₁(s) class in a computably compact space. By the Jockusch–Soare low basis theorem, transported through a computable surjection from Cantor space, it has a member low over s. For decidable L, s is computable and the datum is low. ∎

**Hypothesis EH (effective Moser horseshoe).** There are:

- a computable chart in which Moser's quadrilateral is [0,1]²;
- strip boundaries V_k = {v_k^−(w) ≤ u ≤ v_k^+(w)}, computable to precision 2^{−n} in time poly(n, k);
- the return map φ on a neighbourhood of ∪V_k, computable in time poly(n, k) with Lipschitz constant ≤ poly(k);
- orientation signs ε_k ∈ {±1}, computable from k, such that φ maps the left vertical boundary of V_k to the left (ε_k = +1) or right (ε_k = −1) side of Q.

EH is an effectivity statement about objects constructed in Moser's proof. We do not verify it here.

**B4 (modulo Moser + EH).** Under EH:

(i) every decidable L is realised by a computable datum;
(ii) every L ∈ EXP is realised by a polynomial-time computable datum.

Hence, for an EXP-complete L, the binary-time sign problem (and the A2 gap problem) of one fixed polynomial-time computable real Sitnikov datum is EXP-complete.

*Proof.* Use the two-sided sequence (…, m₀, m₀; s₁, s₂, …). Let p be the point of the vertical curve ∩_K V_{s_0⋯s_K} on the horizontal line w = ½. Moser's cone conditions give width(V_{s_0⋯s_K}) ≤ μ^K.

**Comparison oracle.** For u ∈ [0, 1], iterate φ from (u, ½) while p_j ∈ V_{s_j}. At the first j where p_j ∉ V_{s_j}, read whether p_j lies left or right of V_{s_j}. Multiply by ε_{s_0}⋯ε_{s_{j−1}} to obtain the side of u relative to I_K = {u : (u, ½) ∈ V_{s_0⋯s_K}}.

This is correct for the following reasons. Disjoint vertical strips are linearly ordered left to right and are met in that order by every horizontal curve. φ maps horizontal curves in V_k to horizontal curves crossing Q, monotonically with orientation ε_k. Points mis-classified within numerical tolerance η of a strip boundary map near a vertical side of Q, so they are still sorted consistently. Bisection to width 2^{−n} needs K = O(n) symbols and O(n) comparisons. Each comparison costs K evaluations of φ at precision n + Σ_j log Lip(φ|V_{s_j}) = poly(n) bits.

**Cost of the symbols.** In Theorem A1 the symbols are s ≤ N + 4K + 8, so time poly(n) suffices once the bits L_k for k ≤ K are known. For L ∈ DTIME(2^{m^c}), place the string x of length m at index k(x) = 2^{(m+1)^c + 1} + rank_m(x). The index ranges are disjoint for distinct m. All other indices get L-bit 0, and the closed form of Σ_k does not depend on the bits. Then the bits for indices k ≤ K need L only on strings with 2^{m^c} ≤ K, which takes time O(K) each. The reduction x ↦ q_{k(x)} still has |q| = O(m^c).

For (i), the same procedure with a decider for L gives a computable p. ∎

**Reading.** In this sense the three-body flow restricted to the horseshoe is a *digit shifter*. Everything hard in B4 is in the datum: its 2^{poly}-th digits encode an EXP computation, and the dynamics delivers them at time 2^{poly}. This matches B2 exactly. Conjecture C1 asks whether a *rational* point, whose digits carry no information, can have an itinerary that encodes PSPACE. That would require the Newtonian flow itself to run a clocked computation, as a fixed Turing machine does in the companion package's Theorem 5. It is the analogue, for the time port, of "one fixed bilinear object realises exactly NP" in the fixed-object universality packages. There the object is rational and fixed, and the computation is done by the integer marking. Here the marking is time, which carries only log-magnitude information. So, unlike in the bilinear case, the dynamics must do the work.

---

## 4. Positive third mass (C2)

**Status of the dynamics.** Alekseev extended Sitnikov's oscillatory motions to the full (unrestricted) three-body problem, in the Sitnikov configuration with a small positive third mass, and developed the symbolic-dynamics (quasi-random) description. See Guardia–Martín–Paradela–Seara (arXiv:2207.14351, §1.2): "the Sitnikov problem with a third positive small mass". See also arXiv:2610.25750, §1. So the dynamical input to C2 is classical, not conjectural.

**Invariance.** With m₁ = m₂, the configuration x₁ = (X/2, ζ), x₂ = (−X/2, ζ), x₃ = (0, 0, z₃) is invariant for every m₃ > 0. Rotation by π about the vertical axis swaps bodies 1 and 2 and fixes the axis, so by uniqueness the configuration persists. The centre of mass gives 2m₁ζ + m₃z₃ = 0. The sign readout ζ := z₃ is therefore well defined, and D = ‖x₃ − x₁‖.

**Theorem C2 (PROVED MODULO Alekseev, timed form).** Suppose Alekseev's symbolic dynamics for small m₃ > 0 holds in the timed form TC: gaps between consecutive zeros of z₃ equal c·s_j + O(1) with c the binary period, uniformly. Then A1 and A2 hold for the full three-body problem with fixed masses (½, ½, m₃).

The shape bounds of Lemma E hold with modified constants for small m₃, because z₃ obeys z̈₃ = −(1 + O(m₃))·z₃/(ρ² + z₃²)^{3/2} relative to the centre of mass, with ρ bounded above and below. The comparison argument of Lemma E used only pointwise bounds on the restoring acceleration.

We could not access Alekseev's original papers. Secondary sources confirm the positive-mass extension and the symbolic coding, but not the exact timed form; this is the one unverified link.

---

## 5. Fixed masses, not all equal, in the planar problem

Guardia, Martín, Paradela and Seara (arXiv:2207.14351, Theorems 1.2–1.3) prove the following. For every masses m₀, m₁, m₂ > 0 with m₀ ≠ m₁, and large total angular momentum (a fixed dimensionless parameter), a Poincaré map of the planar three-body problem has an iterate 𝒫^M with an invariant hyperbolic set conjugate to (σ, rotation) on ℕ^ℤ × 𝕋. Symbols record how close each passage comes to parabolic infinity. In their Lemma lem:bandeshoritzontalsabandeshoritzontals (Appendix "BlockGlobal"), strip n is cut out by the condition T̃ ∈ [n, n + δ] on the time coordinate T̃ ≳ τ^{−3/2} after the first local passage. So the symbol does measure elapsed time of the first leg.

**(T) Timing statement (unverified).** For points of their hyperbolic set with symbol n, the duration of one iterate of their return map Ψ = Ψ_{1,2} ∘ Ψ_{1,1}^{M−1} ∘ Ψ_{2,1} is c·n + O(1), with c > 0 fixed, and the third body's distance from the binary obeys shape bounds as in TC with α = 2/3.

**Conjecture G (reduced to (T)).** Under (T), Theorems A1 (with a distance readout replacing the sign) and A2 hold for the full planar three-body problem with fixed bounded masses, for example (1, 2, 1). That is, there is one fixed real datum with bounded mass ratio whose distance-gap prediction at binary time is universal, with factor 2^{Ω(|t|)}. The proof is A2 verbatim, with constants from (T).

Their lemma verifies half of (T), the first leg. The remaining M legs and the global maps take place near homoclinic channels, where we expect bounded duration, but we have not checked this.

**Equal masses.** m₀ = m₁ is excluded by GMPS, and the exclusion is essential to their splitting computation in the hierarchical regime. For three equal masses, neither real-data universality nor varying-data hardness is known (C3 remains open).

---

## 6. Varying data with bounded mass ratio: why the shift route cannot work

Theorems A–B never compute anything with the dynamics: the shift delivers digits that were put into the datum. For the paper's varying-data problem with bounded mass ratio, the reduction must compute a *rational* instance from Φ in polynomial time.

- If it takes a universal datum S* and a time t_Φ, it must output S* to the precision that controls the orbit up to t_Φ. In A1 the query for index k comes after Θ(k) returns, each expanding errors by a factor ≥ μ⁻¹, so it needs Ω(k) = 2^{Ω(|Φ|)} bits.
- If it re-indexes, so that the answer for Φ is queried after poly(|Φ|) returns, then the digits encoding TQBF(Φ) sit at polynomial depth in the datum, and the reduction must compute TQBF(Φ) to write them.

So bounded-ratio PSPACE-hardness with varying data needs a computing mechanism inside the dynamics, such as deflection gates driven by a small parameter. With bounded masses that parameter must be geometric (scale separation), and by the Pouly–Graça bound (B2) hard instances must have superpolynomial pseudo-length unless PSPACE = P, and pseudo-length 2^{|I|^{Ω(1)}} unless PSPACE ⊆ QP (the Taylor-budget dichotomy of the companion package ThreeBodyPredictionBetweenPSPACEAndEXP). This is a heuristic obstruction to one route, not an impossibility theorem.

---

## 7. A definability obstruction (the time port interprets arithmetic)

**Theorem H.** Let z(t) be a solution of (S) with infinitely many zeros 0 < t₁ < t₂ < ⋯, where t_{k+1} − t_k = o(t_k). This includes every periodic orbit, every bounded oscillating orbit and every Moser orbit with s_k ≤ poly(k). Then the structure (ℝ, <, +, ·, Z), where Z = {t_k}, defines ℤ. Hence it defines every projective set, and its theory is undecidable. The same holds for (ℝ, <, +, ·, z|_{[0,∞)}), and for (ℝ, <, +, ·, D, r), where r is the primaries' radius function.

*Proof.* Z is closed and discrete, since the gaps are ≥ π r_min^{3/2}. The ratio map f(x, y) = x/y on Z² has image dense in [1, ∞). Given (α, β) with 1 < α < β, choose k with (t_{j+1} − t_j)/t_k < β − α for all j ≥ k. Then the increasing sequence t_j/t_k (j ≥ k) steps from 1 to ∞ by less than β − α, so it meets (α, β).

By Hieronymi (Proc. AMS 138, 2010), if D ⊆ ℝ is closed and discrete and f: Dⁿ → ℝ has somewhere dense image, then (ℝ, +, ·, f) defines ℤ. Here f is definable from Z. The zero set Z is definable from z, and also from (D, r) as {t : D(t) = r(t)}. ∎

**Consequence.** The fixed-object universality packages proved that universality through a definable port is equivalent to interpreting arithmetic. For the time port of a three-body orbit, interpreting arithmetic is automatic: it already happens for periodic orbits with rational data, whose prediction is in FP (companion package, §4). So the definable-port law, which holds at the level of logic, gives no information on C1 at the level of complexity. An obstruction to C1, or a proof of it, must use quantitative dynamics.

---

## 8. Verification of the cited statements

- **Moser (Sitnikov).** The setting (masses ½, period 2π, equation (S), eccentricity small) agrees with arXiv:2207.14351 §1.3 and arXiv:2610.25750 §2.1. GMPS describe Moser's method as homoclinic intersections of the parabolic infinity manifolds plus "well-aligned strips and cone conditions" giving the infinite-symbol horseshoe, which is the structure used in B3 and B4. The coded form s_k = ⌊(t_{k+1} − t_k)/2π⌋ is Moser's, as stated in his book; we did not have the book itself at hand.
- **Alekseev.** The positive-third-mass extension is confirmed by two independent recent sources (above). Status of C2: the dynamics is classical, and only the timed form is unverified.
- **Pouly–Graça (arXiv:1409.0451, TCS 2016).** Verified. Their bit complexity is poly(deg p, Len(0, t), log‖y₀‖, log Σp, −log ε)^d, where Len = ∫ Σp·max(1, ‖y‖)^{deg p}, for *rational* initial data. Two consequences:
  - The coefficient size Σp enters Len linearly, so an exponential mass ratio makes Len exponential. This is consistent with the need for exponential ratios or lengths.
  - Real (polynomial-time computable) initial data are not covered by the published theorem. They require the initial-value dependency theorem (also verified), which allows the datum to be truncated to O(Len) + log(1/ε) bits.

## 9. Remarks on the companion package ThreeBodyPredictionWithOnlyTimeAsInput

- Its Theorem 4 states the FP/FEXP bounds for "rational, or polynomial-time computable real" data, citing Pouly–Graça. For the real case the citation should add their initial-value dependency theorem (§8). The conclusion stands.
- Its conjecture C2 concerns a setting whose dynamics is Alekseev's own (positive small third mass). Only the timed coding needed for the reduction is not in the literature we could check. Its open question 3 (computable or polynomial-time datum) is answered here: ⊆ is unconditional, ⊇ is low-degree modulo Moser, and computable or polynomial-time modulo EH.

## Open questions

1. **C1, sharpened.** Is there rational Sitnikov or three-body data whose binary-time prediction is PSPACE-hard? By B2 it would lie between PSPACE and EXP, and by B4 polynomial-time real data already reach EXP. Equivalently: do rational points of the Moser horseshoe have itineraries of high time-bounded Kolmogorov complexity at exponential depth?
2. Prove EH, i.e. polynomial-time computability of Moser's quadrilateral (bounded by arcs of the parabolic invariant manifolds), its strips and the orientation signs. This would make B4 unconditional modulo Moser.
3. Verify (T) for the Guardia–Martín–Paradela–Seara horseshoe, giving bounded-mass-ratio universality in the full planar problem (Conjecture G).
4. Equal masses: is there any infinite-symbol horseshoe with time coding (for example near triple collision, after Moeckel) for three equal masses?
5. Is the low-degree datum of B3 improvable to a computable one without EH, using only Moser's theorem as a black box? A nonempty Π⁰₁ class need not have computable members, so some geometry is needed.

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767: the problem, the main theorem (not claimed here), the open question on fixed data and bounded mass ratios, and the survey of Vasiliev–Pavlov.
- K. Sitnikov, Soviet Phys. Dokl. 5 (1960); V. M. Alekseev, *Quasirandom dynamical systems I–III*, Math. USSR Sb. (1968–69), and *Final motions in the three-body problem and symbolic dynamics*, Russian Math. Surveys 36(4) (1981); J. Moser, *Stable and Random Motions in Dynamical Systems*, Princeton 1973.
- M. Guardia, P. Martín, J. Paradela, T. M. Seara, *Hyperbolic dynamics and oscillatory motions in the 3 body problem*, arXiv:2207.14351.
- *On the Hausdorff dimension of oscillatory motions in three-body problems*, arXiv:2610.25750 (literature survey used for verification).
- A. Pouly and D. S. Graça, *Computational complexity of solving polynomial differential equations over unbounded domains*, Theoret. Comput. Sci. 626 (2016), arXiv:1409.0451.
- C. Jockusch and R. Soare, Π⁰₁ classes and degrees of theories, Trans. AMS 173 (1972) (low basis theorem).
- P. Hieronymi, *Defining the set of integers in expansions of the real field by a closed discrete set*, Proc. AMS 138 (2010).
- N. N. Vasiliev and D. A. Pavlov (as surveyed in arXiv:2612.22767).
- Companion packages in this repository: ThreeBodyPredictionWithOnlyTimeAsInput (sparse-time barrier, real-data universality, FP/FEXP bounds), ThreeBodyPredictionBetweenPSPACEAndEXP (Taylor-budget dichotomy), and the fixed-object universality packages (definable-port law; one fixed bilinear object realises exactly NP).
