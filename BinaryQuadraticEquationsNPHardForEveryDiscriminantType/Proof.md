# Proofs

Source problem throughout: SUBSET SUM with positive w_1, ..., w_n, target T, all < 2^n, W = Σ w_i. Fix k = 2n + 6, so that 2W < 2^(k−4).

## 1. Result 1: sums of two squares with residues

**2-adic structure.** In Z_2[i] the norm-one elements form {±1, ±i} × U_1 with U_1 ⊆ 1 + 4Z_2[i] pro-cyclic. Let η = (1 + 2i)/(1 − 2i) = (−3 + 4i)/5 ∈ Z_2[i]. Then ηη̄ = 1, and η ≡ 1 mod 4 (since 5 ≡ 1 and −3 ≡ 1 mod 4), but η ≢ 1 mod 8. So η generates U_1 topologically, and its image modulo 2^k has order exactly 2^(k−2). Since ⟨η⟩ ⊆ 1 + 4Z_2[i], it meets {±1, ±i} only in 1.

**Reduction.** For i = 1, ..., n choose, at random, distinct Gaussian integers π_i = s_i + t_i·i with π_i ≡ η^(w_i) (mod 2^k Z[i]) and p_i = s_i² + t_i² prime. Sample (s, t) uniformly in the given residue classes inside the box |s|, |t| ≤ X = 2^(Ck), and test primality (AKS). Output

  n_0 = p_1⋯p_n,  ρ = η^(2T − W) mod 2^k, written ρ = r_1 + r_2·i,

and ask: is n_0 = x² + y² with x ≡ r_1, y ≡ r_2 (mod 2^k)?

**Correctness (always).** Each p_i ≡ 1 mod 4 is a split prime, and the p_i are distinct, so the Gaussian integers of norm n_0 are exactly u·∏_{i∈I} π_i ∏_{i∉I} π̄_i with u ∈ {±1, ±i} and I ⊆ {1..n}. Modulo 2^k, π̄_i ≡ η̄^(w_i) = η^(−w_i). So such an element is ≡ u·η^(2Σ_I w_i − W). It is ≡ ρ iff u·η^(2S − W) = η^(2T − W) with S = Σ_I w_i. Since ⟨η⟩ ∩ {±1, ±i} = 1, this forces u = 1 and 2S ≡ 2T mod 2^(k−2), i.e. S ≡ T mod 2^(k−3). As 0 ≤ S, T ≤ W < 2^(k−3), S = T. Conversely, a subset I with sum T gives x + yi = ∏_I π_i ∏_{I^c} π̄_i ≡ ρ. ✓

**Running time (announced ERH).** The ray class group of Q(i) modulo 2^k is (Z[i]/2^k)^*/{±1, ±i}. Prime ideals (π) of degree one in the ray class of η^(w_i) correspond to generators π ≡ η^(w_i) up to the four units, exactly one of which is in the class (the classes uη^(w), u a unit, are distinct). The announced ExtendedRiemannHypothesis.lean asserts the Riemann hypothesis for the Dedekind zeta function of every number field, in particular for the ray class field L of conductor 2^k over Q(i). Effective Chebotarev under GRH (Lagarias–Odlyzko 1977) gives

  |π_C(x) − li(x)/|G|| ≤ c( |G|^(−1) √x log(d_L x^{n_L}) + log d_L ),

with G = Gal(L/Q(i)) of order ≍ 4^k, n_L = 2|G| and log d_L ≪ n_L·k. The first error term is ≪ √x (k + log x), the second ≪ 4^k k. For x ≥ 2^(C'k) both are o(li(x)/|G|). So the number of admissible Gaussian primes of norm ≤ X² in the class is ≫ X²/(4^k log X), while the number of sample points (s, t) in the class is ≍ X²/4^k. Each sample succeeds with probability ≫ 1/log X = 1/O(k). (Primes of norm p with p ≡ 1 mod 4 whose generator lies in the box: every Gaussian prime of norm ≤ X² lies in the disc |π| ≤ X ⊂ box.) Distinctness costs nothing. Expected time is polynomial. ∎

**Membership.** x² + y² = n_0 forces |x|, |y| ≤ √n_0, so the problem is in NP. ∎

## 2. Result 2

This is Result 5 of TwoUnknownDiophantineEquationsAreNPComplete: (2^k x + r)·y = M is a BQDE with Δ = 2^(2k), a nonzero square.

## 3. Result 3 (sketch): the Pell type

Let a = 2^k m with m ≥ 1 odd chosen so that D = a² + 1 is not a square times anything forcing ramification at the primes used (any m works; D ≡ 1 mod 2^(2k)). In Z[√D]:

- **Units.** x² − Dy² = ±1 with y = 1 forces x = a, so ε = a + √D is the fundamental unit of the order Z[√D] (the smallest y ≥ 1 among units). ε² = 2D − 1 + 2a√D ≡ 2D − 1 ≡ 1 (mod 2^(k+1)), so modulo 2^k the units are ±1, ±ε ≡ ±√D.
- **2-adic picture.** D ≡ 1 mod 8 splits in Z_2: Z_2[√D] embeds in Z_2 × Z_2 via s + t√D ↦ (s + tδ, s − tδ), δ² = D, δ ≡ 1 mod 2^(2k−1), with image {(α, β) : α ≡ β mod 2}. Conjugation swaps the coordinates, and √D ≡ (1, −1).
- **Reduction.** Let η ∈ 1 + 4Z_2 have order 2^(k−2) modulo 2^k (η = 5). Choose random α_i = s_i + t_i√D with α_i ≡ (η^(w_i), 1) (mod 2^k) and |N(α_i)| = p_i prime, distinct and odd. Output n_0 = ∏ N(α_i) and the residue pair of (η^T, η^(W−T)).
- **Correctness.** Elements of Z[√D] of norm n_0 are ±ε^j ∏_I α_i ∏_{I^c} ᾱ_i. Indeed the ideal of such an element is a product of one prime above each p_i, these primes are invertible (p_i odd, coprime to the conductor 2 of Z[√D]), and principal generators differ by units. The residue is (±1 or ±(1, −1))·(η^S, η^(W−S)). Since −1 ∉ ⟨η⟩ ⊆ 1 + 4Z_2, matching (η^T, η^(W−T)) forces the unit to be ≡ (1, 1) and S ≡ T mod 2^(k−2), hence S = T. Conversely a good subset gives a solution.
- **Sampling.** Needed: a random s + t√D in a box with prescribed residues has prime norm with probability ≫ 1/poly(k). The ideal-side input is Chebotarev in the ray class field of conductor 2^k over Q(√D), under the announced ERH: prime ideals that are principal with a generator in a given residue class have density ≍ 1/(h·|ray part|). The small regulator (log ε ≍ k) means every principal ideal of norm N has a generator with |s|, |t|√D ≪ √(N·ε), and only O(log X / k) generators in the box. Converting the ideal count into an element count in the box is the step we have not written out. The class number h of Q(√D) may be as large as √D/k, but it cancels: we count elements, among which those of prime norm have density ≍ 1/log by the same Chebotarev count restricted to the principal ray classes. ∎ (sketch)

## 4. Result 4: parabolas over Z

If Δ = 0, then (2AX + BY)² is a square of a linear form, and the standard substitution (Lagarias 1980, §2) turns the equation into u² = αv + β with u, v integers related to X, Y by an invertible affine map over Z, up to finitely many residue classes modulo 2A·gcd-type constants. Here u ranges freely in congruence classes. So solvability is equivalent to: some residue class u_0 modulo |α|·M_0 satisfies u_0² ≡ β (mod |α|) and the class conditions. By the Chinese remainder theorem this is a conjunction of local conditions at the primes dividing |α|M_0. Each local condition at p^e is decided deterministically (quadratic character and Hensel's lemma for quadratics, explicit at p = 2). Certificate for "yes": u_0. Certificate for "no": the factorisation of |α|M_0 (primes certified by AKS) and a prime power where the condition fails. Hence NP ∩ coNP. Over N, the sign conditions turn this into "some u in an interval", which is the Manders–Adleman NP-complete problem. ∎

## 5. Result 5

Lagarias: BQDE over Z ∈ NP. Results 1–3 give Las Vegas hardness inside the ellipse, split and Pell types. If BQDE ∈ BPP, composing with the Las Vegas reduction (truncated at a polynomial multiple of its expected time, with Markov's inequality) puts every NP language in BPP. ∎

## 6. Self-check

- Result 1, conjugates: π̄_i ≡ conj(η^(w_i)) = η̄^(w_i) = η^(−w_i), using ηη̄ = 1 in Z_2[i] and that conjugation commutes with reduction modulo 2^k. ✓
- Result 1, units: residues uη^(2S−W) for the four units are pairwise distinct, because ⟨η⟩ has no element ≡ ±i or −1 (all elements are ≡ 1 mod 4). ✓
- Result 1, n_0 squarefree with split primes only: every representation comes from a Gaussian divisor; no ramified or inert primes occur. ✓
- ERH as stated in the Lean file: zeros of (s − 1)ζ_F(s) with Re s > 0 lie on Re s = 1/2, for every number field F. The ray class field L is a number field, so GRH for ζ_L holds; that is the hypothesis of Lagarias–Odlyzko. ✓
- Weakest step: the element-counting in Result 3 (sketch). Next: the quoted constant shape of effective Chebotarev.
