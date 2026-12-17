# Extensions of "Absolutely Continuous Spectrum for the Anderson–Bernoulli Model at Large Disorder and Quantum Percolation in High Dimensions"

Source: S. Liu, Y. Shi, Z. Zhang, [hexagon:2612.03331v2](https://hexagonmath.org/2612.03331v2), 17 December 2026.

**Status.** Everything except Theorem 4(b) is conditional on Theorem 1.1 or Corollaries 1.2 and 1.4 of the source. The source proof is 252 pages, largely LLM-generated, and its authors claim only a partial understanding of it; it has not been checked here. No search for prior publication of the results below has been done, and none of them is formalized in Lean.

## Setup and inputs

- A is the adjacency operator of ℤᵈ, and (ω_x) are i.i.d. with P(ω_x = 0) = P(ω_x = 1) = ½.
- H = H_{λ,ω} = 2d − A + λω on ℓ²(ℤᵈ).
- d₀, a\* > 0 and the compact interval I ⊂ (−∞, 0) are the constants of the source. Throughout, d ≥ d₀ and λ ≥ 2√(2d)·a\* is fixed, unless stated otherwise.
- O = {x : ω_x = 0} is the set of open sites. L = −A/√(2d) compressed to ℓ²(O), and L∞ is its restriction to the infinite open cluster.
- f₀ is the density of the a.c. part of the spectral measure ν₀ of L at the origin, with ν₀ = 0 if the origin is closed.
- U is multiplication by (−1)^{|x|₁}, so UAU = −A.
- "a.c." means absolutely continuous. The carrier S_ac of an operator is the set of energies, modulo null sets, where its a.c. part lives.

Inputs from the source:

- **Theorem 1.1.** Almost surely H has nonzero a.c. spectrum in 2d + √(2d)·I.
- **Corollary 1.2.** Almost surely |S_ac(H) ∩ (2d + √(2d)·I)| ≥ √(2d)(|I| − ε_d) ≥ ½√(2d)|I|, where 0 ≤ ε_d ≤ |I|/2 and ε_d → 0.
- **Corollary 1.4.** (After possibly increasing d₀.) Almost surely there is a unique infinite open cluster. There is a deterministic Borel set I∞ ⊂ I with |I \ I∞| ≤ ε_d such that almost surely S_ac(L∞) contains I∞ ∪ (−I∞) up to a null set. There are an absolute constant γ > 0 and numbers ξ_d → 0 with P(f₀(E) ≥ γ/(1+d) | 0 ∈ O) ≥ 1 − ξ_d for almost every E ∈ I∞.

## Overview

| # | Result | Main tool |
|---|---|---|
| 1 | Both spectral bands delocalize | Bipartite symmetry |
| 2 | Inhomogeneous Bernoulli potentials | Kakutani |
| 3 | Summable perturbations | Kato–Rosenblum |
| 4 | Bounded noise localizes at every λ | Fractional moments |
| 5 | Stability under products | Convolution of measures |
| 6 | Two-phase graph, multiplicity at least 2 | Open/closed symmetry |
| 7 | Transport lower bound | Guarneri–Combes–Last |
| 8 | Quantitative escape on percolation | RAGE, Wiener |
| 9 | Eigenvalue counts in finite boxes | Vague convergence |

## Theorems

### Theorem 1 (both bands delocalize)

Almost surely H also has nonzero a.c. spectrum in the reflected window 2d + λ − √(2d)·I, and the total Lebesgue measure of its a.c. carrier is at least √(2d)|I|.

**Proof.** Since UAU = −A,

U H_{1−ω} U = 2d + A + λ − λω = 4d + λ − H_ω.

The field 1−ω has the same law as ω, so Corollary 1.2 applies to H_{1−ω}. The map E ↦ 4d + λ − E sends 2d + √(2d)·I to 2d + λ − √(2d)·I. The first window lies below 2d and the second above 2d + λ, so they are disjoint. Each contributes at least ½√(2d)|I|. ∎

### Theorem 2 (inhomogeneous Bernoulli)

Let ω_x be independent with P(ω_x = 1) = p_x and Σₓ (p_x − ½)² < ∞; for example, p_x = ½ + O(|x|^{−d/2−ε}) with ε > 0. Then every almost-sure conclusion of the source holds for this field, both for H and for percolation.

**Proof.** By Kakutani's theorem the product law of the new field is absolutely continuous with respect to the fair product law. Hence every event of full measure under the fair law keeps full measure. ∎

**Note.** Only almost-sure statements transfer. The conditional probability bound on f₀ in Corollary 1.4 does not transfer by this argument.

### Theorem 3 (summable perturbations)

Let W be a real potential, possibly random and dependent on ω, with Σₓ |W_x| < ∞ almost surely. Then almost surely H + W has the same a.c. carrier as H up to null sets.

**Proof.** Multiplication by W is trace class. By Kato–Rosenblum the a.c. parts of H and H + W are unitarily equivalent. ∎

### Theorem 4 (bounded noise destroys the effect)

Let u_x be i.i.d. uniform on [0,1], independent of ω. There is a constant K_d, independent of λ, such that:

- (a) for each λ ≥ 2√(2d)·a\*, almost surely H has nonzero a.c. spectrum (this is K = 0);
- (b) for each K ≥ K_d and each λ ≥ 0, almost surely H + Ku is pure point.

So noise of a fixed size localizes the model however large λ is.

**Proof.** (a) is Theorem 1.1. Part (b) does not use the source and holds in every dimension.

The law of V_x = λω_x + Ku_x has density at most 1/K, uniformly in λ. Fix 0 < s < 1. By the Schur complement, G(x,x) = (V_x − Σ_x)⁻¹ with Σ_x independent of V_x, so averaging over V_x gives E|G(x,x)|^s ≤ C_s K^{−s}, uniformly in the spectral parameter off the real axis.

For x ≠ y, G(x,y) = G(x,x) Σ_{x'~x} G^{(x)}(x',y), where G^{(x)} is the Green function with x deleted and is independent of V_x. Using |a+b|^s ≤ |a|^s + |b|^s, averaging over V_x and iterating along self-avoiding paths gives

E|G(x,y)|^s ≤ C (2d·C_s K^{−s})^{|x−y|₁}

once 2d·C_s K^{−s} ≤ ½. This exponential decay is uniform near the real axis. Since the single-site law is a.c., the Simon–Wolff criterion gives pure point spectrum almost surely. ∎

### Theorem 5 (stability under products)

Let H₂ be a bounded self-adjoint operator on ℓ²(Γ), with Γ countable and nonempty. Then almost surely H⊗1 + 1⊗H₂ has a nonzero a.c. component, even if H₂ is fully localized. The same holds with L∞ in place of H.

**Proof.** Take a unit vector φ in the a.c. subspace of H and any unit vector η ∈ ℓ²(Γ). The spectral measure of φ⊗η for the sum is the convolution μ_φ \* μ_η. It is a.c. because μ_φ is. ∎

**Examples.**

- Potentials λω_x + W(y) on ℤᵈ × ℤᵏ, for any bounded real W.
- Two non-interacting particles in the same Bernoulli environment.
- The adjacency operator of the Cartesian product of the infinite cluster with any bounded-degree graph.

### Theorem 6 (two-phase graph)

Keep only the edges {x,y} of ℤᵈ with ω_x = ω_y. Almost surely the adjacency operator of this graph, rescaled by −1/√(2d), has a.c. spectrum of multiplicity at least 2 almost everywhere on I∞ ∪ (−I∞). Equivalently, this holds for −(A + σAσ)/(2√(2d)), where σ is multiplication by i.i.d. fair signs.

**Proof.** The operator is the direct sum of the open-site and closed-site percolation operators. The two have the same law, so Corollary 1.4 applies to both almost surely, with the same deterministic set I∞. The multiplicities add. For the second form take σ_x = 1 − 2ω_x and note that ½(A + σAσ) has entries ½A_{xy}(1 + σ_xσ_y). ∎

### Theorem 7 (transport lower bound)

Almost surely there is a set of starting sites x of positive density such that for every q > 0 there are C, T₀ > 0 with

(1/T) ∫₀ᵀ ⟨|X − x|^q⟩ dt ≥ C·T^{q/d} for all T ≥ T₀,

where the dynamics starts from δ_x. This holds for H, and for L∞ with x in the infinite cluster. In particular, dynamical localization fails at every λ ≥ 2√(2d)·a\*.

**Proof.** If the spectral measure at the origin had no a.c. part almost surely, then by stationarity the same would hold at every site, contradicting Theorem 1.1. So it has one with positive probability, and the ergodic theorem gives a positive density of such sites. At each of them the Guarneri–Combes–Last bound applies, since balls of radius R contain O(Rᵈ) sites. For L∞, argue the same way from Corollary 1.4. ∎

### Theorem 8 (quantitative escape on percolation)

Put m_d = γ|I| / (2(1+d)). With probability at least 1 − 2ξ_d, conditional on the origin being open, the evolution e^{−itL}δ₀ satisfies both:

- for every finite set F, the limsup as T → ∞ of the time-averaged probability of being in F is at most 1 − m_d;
- the time-averaged return probability (1/T)∫₀ᵀ |⟨δ₀, e^{−itL}δ₀⟩|² dt converges to a limit at most (1 − m_d)².

**Proof.** By Corollary 1.4, the expected measure of {E ∈ I∞ : f₀(E) < γ/(1+d)} given 0 ∈ O is at most ξ_d|I∞|. By Markov's inequality, with conditional probability at least 1 − 2ξ_d this set has measure at most |I∞|/2. Since |I∞| ≥ |I|/2, the a.c. mass of ν₀ in I is then at least γ|I|/(4(1+d)).

Conjugation by U sends L to −L and fixes δ₀ up to sign, so ν₀ is symmetric. As I and −I are disjoint, the total a.c. mass is at least m_d.

The first claim follows from the RAGE theorem, since the continuous part of δ₀ leaves every finite set in time average and the pure point part has mass at most 1 − m_d. For the second, Wiener's theorem gives the limit Σ_E ν₀({E})² ≤ (Σ_E ν₀({E}))² ≤ (1 − m_d)². ∎

### Theorem 9 (eigenvalue counts in finite boxes)

Let L_N be the compression of L to the open sites of a box of side N. Almost surely, for every open interval J ⊂ I,

liminf_{N→∞} N^{−d}·#{eigenvalues of L_N in J} ≥ (1 − ξ_d)·γ·(|J| − ε_d) / (2(1+d)).

**Proof.** By the ergodic theorem applied to moments, with boundary terms of order N^{d−1}, almost surely the eigenvalue counting measures divided by Nᵈ converge vaguely to E[ν₀]. By the portmanteau theorem the liminf is at least E[ν₀(J)], and

E[ν₀(J)] ≥ ½ ∫_{J∩I∞} E[f₀(E) | 0 ∈ O] dE ≥ ½ |J ∩ I∞| (1 − ξ_d) γ/(1+d).

Finally, |J ∩ I∞| ≥ |J| − ε_d. The bound is informative only when |J| > ε_d. ∎

## Conjectural targets

- **A. Other densities.** The same results for every fixed p ∈ (0,1) once d ≥ d₀(p). The source's sign-reversal construction uses the fair ±1 symmetry, so its reports would need re-centering.
- **B. Finitely many values.** For a potential with k well-separated values, each taken with fixed positive probability, a.c. spectrum near every value in high dimension.
- **C. Sharp noise threshold.** In Theorem 4, a critical K_c(d) > 0 such that a.c. spectrum survives for K < K_c(d), uniformly in λ. The missing step is stability of the source's construction under small noise.
- **D. Purity at finite λ.** Purely a.c. spectrum in a subwindow for H. The analogue on the percolation cluster fails, because the source notes that eigenvalues are dense there.

## Priorities

1. **Theorem 4**, with C as its sequel: it shows the delocalization depends on near-exact degeneracy of the potential values.
2. **Theorem 2** is the cleanest immediate extension.
