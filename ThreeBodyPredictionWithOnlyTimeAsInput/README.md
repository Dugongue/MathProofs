# Three-body prediction with only time as input: barriers, equivalences and a real-data universality

Status: Informal, for review.

Doron-Arad and Mossel (arXiv:2612.22767) prove that approximating the distance ‖x₁(t*) − x₂(t*)‖ of a promised planar rational three-body instance within a factor 2^{|I|^δ} is PSPACE-hard, also with fixed prediction time t* = 10⁹. Their construction needs mass ratio m₃/m₁ ≥ 2^{|Φ|}, and they leave open whether hardness survives with fixed masses, positions and velocities and only the time as input, and whether the mass ratio can be bounded. This note studies that question. (1) If the admissible times are sparse (unary time, or times written with O(log)-bit mantissas, or times 2^k), the fixed-data problem cannot be PSPACE-hard unless P = PSPACE, cannot be NP-hard unless P = NP, and cannot be Turing-hard for PSPACE unless PSPACE = MA. This holds for any fixed data, any number of bodies, even non-computable real data, and uses no physics. (2) By Newton rescaling, "only time as input" is equivalent to "only the units of length and time as input". Mass ratios are invariant under the whole symmetry group, so the exponential mass ratio of the construction cannot be removed by symmetry. (3) With fixed real data, binary time is universal. Modulo the Alekseev–Moser symbolic dynamics of the Sitnikov problem, there is one fixed real initial condition to which every language whatsoever many-one reduces in polynomial time, so the open question only makes sense for rational or efficiently computable data. (4) Modulo the Pouly–Graça complexity bound for polynomial ODEs, fixed data whose trajectory has polynomially bounded speed, size and inverse separation give a unary-time problem in FP and a binary-time problem in FEXP. Periodic data with a polynomial-time computable period are easy even at binary time. (5) For a fixed Turing machine, and (modulo Graça–Campagnolo–Buescu) for a fixed polynomial ODE with fixed initial data, binary-time prediction is EXP-complete. So no general principle forbids hardness with only time as input. The three-body question is specific to Newtonian dynamics and rational data.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Sparse-time collapse. The fixed-data problem with a sparse set of admissible times is PSPACE-hard (≤ᵖₘ, the paper's notion) ⇒ P = PSPACE; NP-hard ⇒ P = NP; PSPACE ≤ᵖ_T it ⇒ PSPACE ⊆ P/poly ⇒ PSPACE = MA. This covers any approximation factor ρ ≥ 1 + 1/poly, any fixed data (real, even non-computable) and any number of bodies. | PROVED (Turing part modulo LFKN–Shamir) |
| 1′ | Corollary: any PSPACE-hardness proof with only time as input must use times whose binary mantissa has ω(log m) significant bits. Hard instances must specify the time to super-logarithmically many significant digits. | PROVED |
| 2 | Units ≡ time. For fixed dimensionless data, the problem with the length and time units as input is polynomial-time equivalent to the fixed-data problem with time as input. Mass ratios are invariant under scaling, rigid motions, Galilean boosts and time translation or reversal. | PROVED |
| 3 | Real-data universality. In the Sitnikov problem there is one fixed real initial condition such that every language L ⊆ {0,1}* reduces (≤ᵖₘ) to reading the sign of z(t) at a binary rational time t. | PROVED MODULO Alekseev–Moser |
| 4 | Upper bounds for computable data. If the fixed trajectory has polynomially bounded growth Γ(T), the unary-time problem is in FP and the binary-time problem is in FEXP. Periodic data with a polynomial-time computable period, including the Lagrange and Euler relative equilibria, are in FP even at binary time. | PROVED MODULO Pouly–Graça |
| 5 | Time-only universality elsewhere. There is a fixed Turing machine on blank tape whose state bit at binary time t is EXP-complete to predict. The same holds for a fixed polynomial ODE with fixed initial data. | PROVED (machine); PROVED MODULO Graça–Campagnolo–Buescu (ODE) |
| 6 | Bounded mass ratio. Theorem 1 gives no barrier for bounded ratios, because positions and velocities still give exponentially many instances. Only families with polynomially many instances per length collapse. By Theorem 2 no symmetry bounds the ratio. | PROVED (barrier side); hardness OPEN |
| C1 | There is fixed rational planar data with binary time for which the gap problem is PSPACE-hard. | CONJECTURE |
| C2 | Theorem 3 holds in the full three-body problem with a small positive third mass. | Update: PROVED MODULO a timed form of Alekseev's theorem in the follow-up package FixedThreeBodyOrbitsRealisationSpectrum (Alekseev's classical setting; only the timed coding is unverified) |
| C3 | Equal masses, with the small parameter supplied by a hierarchical scale separation, still give PSPACE-hardness when the data vary. | CONJECTURE |

---

## 0. Setting

Fixed data S = (mᵢ, xᵢ⁰, vᵢ⁰)ᵢ₌₁ⁿ is given once and for all; it is not part of the input. The entries may be real, and any number n ≥ 2 of bodies in any dimension is allowed. A set T ⊆ ℚ_{>0} of admissible times, with an encoding, is fixed as well. The *fixed-data problem* FD(S, T, ρ) has:

- input: t ∈ T, under the promise that the solution with data S exists and is collision-free on [0, t];
- output: a ρ(|t|)-approximation y of D_S(t) := ‖x₁(t) − x₂(t)‖, i.e. D/ρ ≤ y ≤ ρD.

Here ρ: ℕ → [1, ∞) is non-decreasing. The paper's factor is ρ(ℓ) = 2^{ℓ^δ}.

Hardness is taken in the paper's sense. A language L many-one reduces to FD if a polynomial-time g maps each x to an admissible time t = t(x) and a rational threshold r = r(x) such that, for **every** ρ-approximation y of D_S(t), [y > r] = L(x).

Since the y's fill [D/ρ, ρD], correctness for every y means

- L(x) = 1 ⇒ r < D_S(t)/ρ, and
- L(x) = 0 ⇒ r ≥ ρ·D_S(t). (★)

T is *sparse* if #{t ∈ T : |t| ≤ m} ≤ p(m) for a polynomial p. Examples are integers in unary; k/q in unary with q fixed; t = 2ᵏ written in binary, since its length is k + 1; and the times M·2ᵉ with |M| ≤ c·log m and |e| ≤ m^c. Integers in binary are *not* sparse.

---

## 1. Sparse-time collapse

**Lemma 1 (pruning for quantified formulas).** Let g be polynomial-time and κ a polynomial-time labelling of the strings g outputs. Suppose:

- (i) TQBF(Φ) = TQBF(Φ′) whenever κ(g(Φ)) = κ(g(Φ′));
- (ii) κ∘g takes at most q(m) distinct values on formulas of length ≤ m, for a polynomial q.

Then TQBF ∈ P. The same holds with SAT in place of TQBF.

*Proof.* This is Berman's pruning argument, which needs no change for alternation.

Let Φ = Q₁x₁ ⋯ Qₙxₙ ψ. For a ∈ {0,1}ⁱ let Φ_a be the closed formula Q_{i+1}x_{i+1} ⋯ Qₙxₙ ψ[x₁…xᵢ := a]. Write constants in place of variables, so that |Φ_a| ≤ 2|Φ|.

Put S₀ = {ε}. For i = 0, …, n − 1:

1. Form the children C = {a0, a1 : a ∈ S_i}.
2. Compute λ(b) = κ(g(Φ_b)) for each b ∈ C.
3. Let S_{i+1} contain one representative per label, and record the map rep: C → S_{i+1}.

By (ii), |S_i| ≤ q(2|Φ|), so the forward pass is polynomial. Next evaluate the quantifier-free Φ_a for a ∈ S_n directly. Going backwards, set

val(a) = val(rep(a0)) ∘_{i+1} val(rep(a1)),

where ∘ is ∨ for Q_{i+1} = ∃ and ∧ for ∀.

By downward induction, val(a) = TQBF(Φ_a) for every a ∈ S_i. The base case is the direct evaluation. In the inductive step, rep(b) has the same label as b, so (i) gives TQBF(Φ_b) = TQBF(Φ_{rep(b)}). Then val(ε) = TQBF(Φ). ∎

**Theorem 1.** Let S be any fixed data and T any sparse time set. Assume ρ(ℓ) ≥ 1 + 1/q₀(ℓ) for a polynomial q₀; the paper's ρ = 2^{ℓ^δ} qualifies, since then ρ ≥ 2.

- (a) If FD(S, T, ρ) is PSPACE-hard under ≤ᵖₘ, then P = PSPACE.
- (b) If it is NP-hard under ≤ᵖₘ, then P = NP.
- (c) If PSPACE ⊆ P^{FD(S,T,ρ)} (Turing reductions, where the oracle may return any valid approximation), then PSPACE ⊆ P/poly, and hence PSPACE = MA.

*Proof.* (a) Let g: Φ ↦ (t, r) reduce TQBF to FD, with outputs of length ≤ p₁(|Φ|).

For formulas of length ≤ m, put c_m := (1 + 1/q₀(p₁(m)))², which is ≤ ρ(|t|)² for every output t. Define the label as follows:

- κ(t, r) = (t, "nonpos") if r ≤ 0;
- κ(t, r) = (t, ⌊log_{c_m} r⌋) if r > 0.

The floor is computable in polynomial time by comparing r with the rational powers c_m^j.

**Condition (i).** First, r ≤ 0 forces L(x) = 1 by (★), so every image labelled "nonpos" is a yes-instance. Next suppose two images (t, r₁) and (t, r₂) share the label (t, j), with x₁ a yes-instance and x₂ a no-instance. Then (★) gives r₁ < D/ρ and r₂ ≥ ρD, so r₂/r₁ > ρ² ≥ c_m. But r₁ and r₂ both lie in [c_m^j, c_m^{j+1}), so r₂/r₁ < c_m. This is a contradiction.

**Condition (ii).** The threshold r = a/b has |a|, |b| < 2^{p₁(m)}, so |log_{c_m} r| ≤ p₁(m)·ln 2 / ln c_m = O(p₁(m)·q₀(p₁(m))). The number of times is at most p(p₁(m)) by sparseness. So the number of labels is polynomial.

Lemma 1 now gives TQBF ∈ P, and TQBF is PSPACE-complete.

(b) Identical, with SAT.

(c) On inputs of length m the oracle machine queries only admissible times t with |t| ≤ p₁(m), and there are polynomially many of them. The advice lists, for each such t, the first p₁(m) bits of the encoding of the valid approximation 2^{⌊log₂ D_S(t)⌋}; the machine cannot read further. A valid oracle is thereby simulated with polynomial advice, so PSPACE ⊆ P/poly.

If PSPACE ⊆ P/poly, then the honest prover of the interactive proof for TQBF has polynomial-size circuits. Here we use the interactive proof of Lund–Fortnow–Karloff–Nisan and Shamir, in which the prover is a PSPACE function. Merlin sends the circuit and Arthur runs the protocol against it, so PSPACE = MA. ∎

**Remarks.**

- No property of gravity is used: D_S can be any positive function of t. The barrier is about the *information* in the input, not about the dynamics. It is the PSPACE analogue of the sparse-family barrier for Kronecker coefficients in the companion package SparseKroneckerFamiliesAreNotSharpPHard. Here the uniform collapse P = PSPACE is available, not only the nonuniform one, because the gap (★) lets the threshold be rounded to polynomially many classes.
- Theorem 1 says nothing about binary time: there are 2^m times of length m.
- The exact comparison problem ρ ≡ 1 with unary time is a tally index combined with a monotone threshold in r. Rounding then fails, and Lemma 1 does not apply as stated (open question 2).

**Corollary 1′ (time precision).** Let T_c be the set of times M·2ᵉ with mantissa |M| ≤ c·log m and exponent |e| ≤ m^c, among inputs of length m. If FD(S, T_c, ρ) is PSPACE-hard, then P = PSPACE.

The same holds in decimal scientific notation. So a hardness proof with only time as input must ask for the distance at times specified to ω(log m) significant bits. The answer must depend on fine timing at scales ≪ t: chaotic sensitivity is forced. *Proof:* T_c is sparse. ∎

---

## 2. Units are time: the symmetry group

**Proposition 2.** Let σ_{a,b}S = (a³b²mᵢ, a xᵢ⁰, ab vᵢ⁰), for a, b ∈ ℚ_{>0}. Then D_{σ_{a,b}S}(t) = a·D_S(bt).

Hence the problem "input (a, b, t, r), decide the gap for σ_{a,b}S at time t with threshold r" reduces in polynomial time to "input (t′, r′) = (bt, r/a) for the fixed data S", and conversely (take a = b = 1). Rigid motions and Galilean boosts leave D unchanged.

Every symmetry of the n-body equations multiplies all masses by a common factor, so every ratio mᵢ/mⱼ is an invariant of the group. The symmetries are similarity (a, b), rotations, translations, boosts, time translation and time reversal.

*Proof.* Paper's Claim (Newton rescaling): yᵢ(t) = a xᵢ(bt) solves the equations with masses a³b²mᵢ, positions a xᵢ⁰ and velocities ab vᵢ⁰. Hence ‖y₁(t) − y₂(t)‖ = a‖x₁(bt) − x₂(bt)‖. The encodings of bt and r/a are polynomial in those of a, b, t and r. Under a boost xᵢ ↦ xᵢ + wt and under isometries, differences xᵢ − xⱼ are unchanged or rotated, so D is unchanged. Each listed map acts on masses by m ↦ λm with one common λ: λ = a³b² for similarity and λ = 1 otherwise. ∎

**Consequences.**

- "Fixed data, only time as input" is the same problem as "fixed dimensionless data, only the physical units as input".
- The paper's fixed-time corollary (t* = 10⁹, separations < 1 AU, speeds < 0.67 km/s) is this rescaling applied in the other direction. The hardness is carried entirely by the dimensionless data.
- In the construction, m₃/m₁ = H⁶ ≥ 2^{|Φ|}. The dimensionless data have Θ(n⁴ log² n) bits. No symmetry can make the ratio bounded or the dimensionless data fixed.

---

## 3. Fixed real data: binary time is universal

The Sitnikov problem has two primaries of mass ½ moving on Kepler ellipses of eccentricity e and period 2π in the plane z = 0, and a massless body on the z-axis:

z̈ = −z / (r(t)² + z²)^{3/2},

where r(t) is 2π-periodic.

**Cited theorem (Alekseev 1968; Moser, *Stable and Random Motions in Dynamical Systems*, 1973, Ch. III).** For 0 < e < e₀ there is m₀ such that for every sequence (s_k)_{k≥1} of integers s_k ≥ m₀ there is a solution with consecutive zeros t₁ < t₂ < ⋯ (no other zeros after t₁) and s_k = ⌊(t_{k+1} − t_k)/2π⌋.

**Theorem 3.** Fix such e. For every language L ⊆ {0,1}* there is a fixed real datum (phase of the primaries, z = 0, ż₀) such that L ≤ᵖₘ the binary-time problem "given rational τ, decide sign z(τ) > 0".

*Proof.*

**The orbit.** Index strings x by k(x) = (value of the binary string 1x), so k ≥ 1 and k(x) is computable both ways in polynomial time. Put L_k = [x_k ∈ L], N = m₀ and M_k = 4k + 8. Take

- s_{2k−1} = N + M_k·L_k,
- s_{2k} = N + M_k·(1 − L_k).

Take the Moser solution and shift time so that t₁ = 0. The fixed datum is its state at t₁: the primaries' phase, z = 0 and ż(t₁) = ż₀ ≠ 0. Zeros are transversal, since z = ż = 0 forces z ≡ 0. So the sign of z on (t_j, t_{j+1}) is σ(−1)^{j−1}, where σ = sign ż₀.

**Locating the zeros.** Each pair has constant sum s_{2k−1} + s_{2k} = 2N + M_k. Put Σ_k = Σ_{i<k}(2N + M_i), which equals 2N(k−1) + 2k(k−1) + 8(k−1). Each gap satisfies t_{j+1} − t_j ∈ [2πs_j, 2π(s_j + 1)). Hence t_{2k−1} ∈ [2πΣ_k, 2π(Σ_k + 2k − 2)].

Let q_k := ⌊2π(Σ_k + N + 2k)⌋ + 1. This integer has O(|x|) bits and needs π only to O(|x|) bits. It satisfies 2π(Σ_k + N + 2k) < q_k < 2π(Σ_k + N + 2k + 1).

**Case L_k = 0.** Then t_{2k} < t_{2k−1} + 2π(N + 1) ≤ 2π(Σ_k + N + 2k − 1) < q_k. Also t_{2k+1} ≥ t_{2k} + 2π(N + M_k) ≥ 2π(Σ_k + 2N + M_k) > q_k. So q_k ∈ (t_{2k}, t_{2k+1}) and the sign of z there is −σ.

**Case L_k = 1.** Then t_{2k−1} < q_k, and t_{2k} ≥ 2π(Σ_k + N + M_k) > q_k because M_k ≥ 2k + 1. So q_k ∈ (t_{2k−1}, t_{2k}) and the sign is +σ.

**The reduction.** It is x ↦ q_{k(x)}, with the answer read as σ·sign z(q_{k(x)}). Replacing ż₀ by −ż₀ (the reflected solution) makes σ = +1. ∎

**Meaning.** With fixed real data, "only time as input" is trivially universal: L may be TQBF, an EXPSPACE-complete set or the halting set. This is the fixed-data form of the infinite-precision pathology that the paper attributes to Vasiliev–Pavlov. It is also the dynamical counterpart of fixed-object universality, where one fixed object realises every c.e. set as one integer marking varies. The open question is therefore about *rational*, or polynomial-time computable, fixed data.

By Theorem 1, the unary-time version of the same datum is a tally set: it is never PSPACE-hard unless P = PSPACE, although it may be undecidable.

---

## 4. Computable data: upper bounds

Let S be rational, or polynomial-time computable real, and collision-free for all t ≥ 0. Put

Γ_S(T) = max over s ∈ [0, T] and i ≠ j of max(1, ‖xᵢ(s)‖, ‖vᵢ(s)‖, ‖xᵢ(s) − xⱼ(s)‖⁻¹).

**Theorem 4.** If Γ_S(T) ≤ C(1 + T)^C, then FD(S, unary ℕ, 2) ∈ FP and FD(S, binary ℚ, 2) ∈ FEXP.

*Proof.* Introduce uᵢⱼ = ‖xᵢ − xⱼ‖⁻¹. Then

- u̇ᵢⱼ = −uᵢⱼ³ (xᵢ − xⱼ)·(vᵢ − vⱼ),
- v̇ᵢ = Σⱼ mⱼ uᵢⱼ³ (xⱼ − xᵢ).

This is a fixed polynomial system Ẏ = p(Y) of fixed dimension, and along the solution ‖Y(s)‖ ≤ poly(Γ_S(s)).

By Pouly–Graça (TCS 626, 2016), Y(t) can be computed to absolute error 2^{−μ} in time polynomial in t, μ and the curve length ∫₀ᵗ max(1, ‖Y‖)^{deg p} ds, for fixed p and dimension. Here that is poly(t, μ). (Correction: that complexity theorem is stated for rational initial data; for polynomial-time computable real data, combine it with Pouly–Graça's initial-value dependency theorem (arXiv:1409.0451). The conclusion is unchanged.)

Since D_S(t) ≥ 1/Γ_S(t), absolute error 2^{−μ} with μ = O(log Γ_S(t)) gives a factor-2 approximation. Unary t costs poly(t) = poly(|t|); binary t costs poly(2^{|t|}). ∎

**Periodic data.** Suppose the orbit is periodic with period P, and P is a polynomial-time computable real. This holds for the Lagrange equilateral and Euler collinear circular relative equilibria with rational data, where ω² = M/a³; it holds in general when the periodic orbit is nondegenerate, by Newton's method on a Poincaré section. Then FD(S, binary ℚ, 2) ∈ FP.

*Proof.* Compute P to |t| + O(1) bits, reduce t mod P with error ≤ 1/Γ, and integrate over one period in polynomial time by Theorem 4's procedure. ∎

The same argument applies to quasi-periodic data, provided the frequency vector and the torus conjugacy are polynomial-time computable.

**Reading.** If fixed rational data with only binary time is PSPACE-hard, then:

1. it is necessarily at binary or other dense times (Theorem 1);
2. the trajectory is not computably periodic or quasi-periodic in the above sense;
3. if growth is polynomial, the problem sits in EXP.

No contradiction arises, so PSPACE-hardness (even EXP-hardness) is not excluded.

---

## 5. Only time as input is possible for fixed machines and fixed polynomial ODEs

**Theorem 5.** There is a fixed multitape Turing machine M* started on blank tapes such that P*(t) := "the out-bit of M*'s finite control at step t", with t in binary, is EXP-complete under ≤ᵖₘ.

*Proof.* Upper bound: simulate t ≤ 2^{|t|} steps.

**Construction.** Let L be EXP-complete, decided in time A(m) = 2^{m^c}. Fix a fully time-constructible W(m) ≥ 2^{m+4}·(A(m) + m^c)², for example W(m) = 2^{2m^c + 2m + 8}, padded to be fully time-constructible (Hopcroft–Ullman).

M* processes x ∈ {0,1}* in length-lexicographic order. For each x:

1. **Setup**, taking at most e(m) = O(A(m) + m^c) steps: move to fresh tape and write x and 1^m.
2. **Lockstep phase** of exactly W(m) steps. In the product construction a clock halting after exactly W(m) steps runs alongside the decider for L on x. When the decider halts, which takes at most A(m) steps, the out-bit is set to L(x). The out-bit is changed only at that moment.

**Timing.** Let B_x := Σ_{y<x} W(|y|). This is computable in polynomial time from x, as Σ_{m′<m} 2^{m′}W(m′) + rank(x)·W(m). The start of x's setup lies in [B_x, B_x + N_x·e(m)] with N_x ≤ 2^{m+1}. Put t_x := B_x + 2^{m+1}e(m) + e(m) + A(m).

Then t_x is at or after the moment x's answer is written. It is also before the next update, which occurs after B_x + W(m) > t_x. So P*(t_x) = L(x), and x ↦ t_x is a polynomial-time reduction with |t_x| = poly(m). ∎

**ODE form.** Graça, Campagnolo and Buescu (*Computability with polynomial differential equations*, Adv. Appl. Math. 40, 2008) simulate any Turing machine robustly by a polynomial ODE with computable initial data: for t ∈ [k, k + ½], y(t) stays within ¼ of the encoding of the configuration after k steps. Applied to M*, this gives a fixed polynomial ODE with fixed data whose binary-time readout of one coordinate is EXP-hard (PROVED MODULO that theorem).

Its curve length grows super-polynomially. This is consistent with Theorem 4.

So "only time as input" hardness is a property a fixed dynamical system *can* have. The open question asks whether Newtonian three-body dynamics with rational data can host such a clocked universal computation.

---

## 6. Bounded mass ratio

- **Barrier side (PROVED).** Theorem 1 collapses only families with polynomially many instances per length. More precisely, Lemma 1 applies whenever the set of instances of length ≤ m produced by the reduction, taken modulo the symmetries of Proposition 2, has polynomial size. Fixing the masses, or bounding their ratios, leaves positions and velocities with 2^{Θ(m)} values, so there is no barrier. Conversely, a finite set of mass vectors together with O(log m)-bit dimensionless positions and velocities and sparse times does collapse (labels: instance and rounded threshold class, as in Theorem 1).
- **No symmetry helps (PROVED, Proposition 2).** Any bounded-ratio hardness proof needs a new mechanism.
- **Conjecture C3.** The construction uses the small parameter μ = m₁/m₃ ≤ 2^{−|Φ|}: deflections in each encounter are O(μ) and accumulate controllably. In a hierarchical configuration with equal masses, a tight inner binary and a distant third body, the perturbation strength is a power of the axis ratio a_in/a_out. That ratio is dimensionless and could be made 2^{−poly} with polynomially many bits. We conjecture that an encounter-grid reduction exists in this regime, giving PSPACE-hardness with all masses equal. We have no proof.

---

## Open questions

1. **(Main, refined.)** Is there fixed rational planar three-body data S such that FD(S, binary ℚ, 2^{ℓ^δ}) is PSPACE-hard? By Theorems 1, 3 and 4 such S must be read at dense times, must not be computably (quasi-)periodic, and must store unbounded information in the low-order behaviour of a rational initial point. If its growth is polynomial, the problem is in EXP.
2. Exact comparison (ρ ≡ 1) with unary time: does PSPACE ≤ᵖₘ {(1ᵏ, r) : D(k) > r} imply P = PSPACE? This set combines a tally index with a threshold (P-selective) structure. Each alone collapses: Berman for tally sets, Selman for P-selective sets. Their combination is not covered by Lemma 1.
3. Does Theorem 3 hold for the full three-body problem with positive third mass (C2)? Can the datum be a computable real when L is decidable, and a polynomial-time computable real when L ∈ EXP? If so, the remaining gap to rational data is exactly the question of rational points carrying computational content. (Update: answered in FixedThreeBodyOrbitsRealisationSpectrum — every decidable language is realised by a low-degree datum, and under an effective-horseshoe hypothesis by a computable datum, with EXP realised by polynomial-time computable data.)
4. Bounded mass ratio (C3), and fixed masses with varying positions.
5. Under the growth bound of Theorem 4, is FD(S, binary) ever EXP-hard for rational three-body S?

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767. Main theorem, fixed-time corollary, the Newton rescaling claim, the open question and the prior-work survey. Their theorem is not claimed here.
- L. Berman, *Polynomial reducibilities and complete sets* (PhD thesis, Cornell 1977; tally-set pruning); S. Mahaney, *Sparse complete sets for NP*, JCSS 25 (1982); A. Selman, *P-selective sets*, Math. Systems Theory 13 (1979).
- C. Lund, L. Fortnow, H. Karloff, N. Nisan, *Algebraic methods for interactive proof systems*, JACM 39 (1992); A. Shamir, *IP = PSPACE*, JACM 39 (1992); L. Babai, L. Fortnow, C. Lund, *Non-deterministic exponential time has two-prover interactive protocols*, Comput. Complexity 1 (1991) (the PSPACE ⊆ P/poly ⇒ PSPACE = MA argument; see also Arora–Barak, *Computational Complexity*).
- K. Sitnikov, Soviet Phys. Dokl. 5 (1960); V. M. Alekseev, *Quasirandom dynamical systems I–III*, Math. USSR Sb. (1968–69); J. Moser, *Stable and Random Motions in Dynamical Systems*, Princeton 1973.
- N. N. Vasiliev and D. A. Pavlov, J. Math. Sci. 224 (2017), and arXiv:1709.03939 (as surveyed in arXiv:2612.22767).
- A. Pouly and D. S. Graça, *Computational complexity of solving polynomial differential equations over unbounded domains*, Theoret. Comput. Sci. 626 (2016).
- D. S. Graça, M. L. Campagnolo, J. Buescu, *Computability with polynomial differential equations*, Adv. Appl. Math. 40 (2008).
- J. Hopcroft and J. Ullman, *Introduction to Automata Theory, Languages, and Computation* (time-constructibility, product construction).
- Related packages in this repository: SparseKroneckerFamiliesAreNotSharpPHard (the analogous sparse barrier), and the fixed-object universality packages (one fixed object realising all c.e. sets as one marking varies).
