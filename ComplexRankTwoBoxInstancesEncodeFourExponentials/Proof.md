# Proofs

[G] = D. Goel, Hexagon 2612.00955. Angles live in T = R/2πZ. All semialgebraic data have rational coefficients.

## 1. Setting

Let λ, r > 1 be rationals that are multiplicatively independent. Let R_θ ∈ Q^{2×2} be a rotation such that ω = e^{iθ} is not a root of unity; Pythagorean triples give such rotations. Put

  M := diag(λ) ⊕ r R_θ ∈ Q^{3×3}.

For Question 8.1(2) of [G]: λ = 2, r = 3, cos θ = 3/5, sin θ = 4/5. Other signs (λ < 1 or r < 1) are handled in the same way, replacing x_1 by 1/x_1 or |x′| by 1/|x′| in the source condition below; we omit them.

Write x = (x_1, x′) with x′ ∈ R^2. For angles a < a′ with a′ − a < π whose points e^{ia}, e^{ia′} have rational coordinates, the sector

  Sec(a, a′) := {w ∈ R^2 : det(e^{ia}, w) > 0, det(w, e^{ia′}) > 0} = {w ≠ 0 : arg w ∈ (a, a′)}

is semialgebraic with rational coefficients. Its length is a′ − a.

**The box instances.** The parameters are rationals c_1, c_2, s > 0, a rational ε > 0 with 1 + ε < min(λ, r), and two rational sectors Sec_0, Sec_2 of total length < 2π. Put η := log(1 + ε) and

  P_1 := {y ∈ R^3 : c_1 < y_1 < (1 + ε)c_1},
  P_2 := {y ∈ R^3 : c_2² < y_2² + y_3² < (1 + ε)²c_2², (y_2, y_3) ∈ Sec_2},
  S := {x ∈ R^3 : x_1 > 0, x′ ∈ Sec_0, s²|x′|² < x_1² < (1 + ε)²s²|x′|²}.

- I_MR := the MR_2 instance (M, S, T = P_1 ∪ P_2).
- I_OMR := the OMR_2 instance (M, S; T_1, T_2), with (T_1, T_2) = (P_2, P_1) if log r > log λ and (P_1, P_2) otherwise. For Question 8.1(2) the order is P_2 first.

## 2. Reduction to a box condition

**Lemma 2.1.** Each x ∈ S visits P_1 at most once and P_2 at most once.

*Proof.* The values λ^n x_1 grow by the factor λ > 1 + ε, so at most one lies in the interval (c_1, (1 + ε)c_1). Likewise |r^n R_θ^n x′| = r^n|x′| grows by the factor r > 1 + ε. ∎

So I_MR is positive iff some x ∈ S and n_1 ≠ n_2 in N have M^{n_1}x ∈ P_1 and M^{n_2}x ∈ P_2. For I_OMR, n_2 < n_1 is required if log r > log λ, and n_1 < n_2 otherwise.

**Lemma 2.2.** Put u(n_1, n_2) := n_2 log r − n_1 log λ, and

  K := (log(c_2 s/c_1) − η, log(c_2 s/c_1) + 2η),  Q := Sec_2 − Sec_0 (an open arc in T of length |Sec_0| + |Sec_2|).

For (n_1, n_2) ∈ N^2:

  ∃x ∈ S: M^{n_1}x ∈ P_1 ∧ M^{n_2}x ∈ P_2  ⇔  (u(n_1, n_2), n_2θ) ∈ K × Q.

*Proof.* Write a := log x_1, b := log|x′|, φ := arg x′. The conditions are:
- a ∈ A := (log c_1 − n_1 log λ, log c_1 − n_1 log λ + η);
- b ∈ (log c_2 − n_2 log r, log c_2 − n_2 log r + η);
- a − b ∈ (log s, log s + η);
- φ ∈ Sec_0;
- φ + n_2θ ∈ Sec_2.

The pair (a, b) and the angle φ are independent.

Pair (a, b): some b exists iff a lies in the interval (L_B, L_B + 2η) with L_B := log(c_2 s) − n_2 log r. With L_A := log c_1 − n_1 log λ, the intervals A and (L_B, L_B + 2η) meet iff L_B − L_A ∈ (−2η, η). Now L_B − L_A = log(c_2 s/c_1) − u(n_1, n_2), so this is u ∈ K.

Angle: some φ ∈ Sec_0 has φ + n_2θ ∈ Sec_2 iff n_2θ ∈ Sec_2 − Sec_0 = Q. ∎

As c_1, c_2, s and the sector endpoints vary over rationals, the centre of K runs over a dense subset of R and the centre of Q over a dense subset of T. Both lengths can be made as small as we like.

So each instance asks whether some admissible (n_1, n_2) has Ψ(n_1, n_2) ∈ K × Q, where

  Ψ : Z^2 → R × T,  Ψ(n_1, n_2) := (n_2 log r − n_1 log λ, n_2θ).

## 3. The hinge

  (H)  θ/π ∉ Q + Q·(log r / log λ).

**Lemma 3.1.** Ψ(Z^2) is dense in R × T iff (H) holds. If (H) fails, say θ/π = A/c′ + (B/c′)·log r/log λ with integers A, B, c′ and c′ > 0, then B ≠ 0 and χ(u, φ) := yu + cφ with

  c := 2c′,  y := −2πB/log λ

is a nontrivial continuous character of R × T (up to the factor i in the exponent) with χ(Ψ(n)) ∈ 2πZ for all n ∈ Z^2.

*Proof.* The continuous characters of R × T are (u, φ) ↦ e^{i(yu + cφ)} with y ∈ R, c ∈ Z. By Pontryagin duality, the closure of a subgroup is the common kernel of the characters that are trivial on it. Triviality on Ψ(e_1) = (−log λ, 0) and Ψ(e_2) = (log r, θ) means

  y log λ ∈ 2πZ  and  y log r + cθ ∈ 2πZ.

The first gives y = 2πk/log λ. The second then gives cθ = 2πl − 2πk·log r/log λ.
- If c = 0, then k log r/log λ = l. By multiplicative independence log r/log λ ∉ Q, so k = l = 0 and y = 0.
- If c ≠ 0, then θ/π = (2l − 2k log r/log λ)/c, against (H).

So under (H) the closure is everything.

Conversely, given the relation, B ≠ 0 because θ/π is irrational (ω is not a root of unity). With the stated c and y:
- −y log λ = 2πB ∈ 2πZ;
- y log r + cθ = −2πB log r/log λ + 2πA + 2πB log r/log λ = 2πA.

Hence χ(Ψ(n_1, n_2)) = n_1(−y log λ) + n_2(y log r + cθ) = 2π(Bn_1 + An_2). ∎

**Lemma 3.2 (density on a cone).** Assume (H). Let κ := (log r, log λ) and let C ⊂ R^2 be an open cone containing the ray R_{>0}κ. Then Ψ(C ∩ Z^2) is dense in R × T.

*Proof.* u(κ) = log λ log r − log r log λ = 0. Fix g ∈ R × T and ε > 0. By Lemma 3.1 there is f ∈ Z^2 with Ψ(f) within ε/2 of g.

Ψ is injective on Z^2: u(q) = 0 for q ≠ 0 would make log r/log λ rational. R × T is not discrete and Ψ(Z^2) is dense, so for every δ > 0 infinitely many q ∈ Z^2 have |Ψ(q)| < δ, and |q| → ∞ along them. Write q = tκ + w with w ⊥ κ. Then |w| ≤ |u(q)|/‖(log λ, log r)‖ is bounded, so |t| → ∞. Replacing q by −q if necessary (|Ψ(−q)| = |Ψ(q)|) gives t → +∞. For t large, f + q = tκ + (f + w) ∈ C, since f + w is bounded and C is an open cone around R_{>0}κ. With δ = ε/2, Ψ(f + q) is within ε of g. ∎

Both coordinates of κ are positive. Its first coordinate is the larger one iff log r > log λ. So κ lies in the open cone {0 < n_2 < n_1} when log r > log λ and in {0 < n_1 < n_2} otherwise, which is the order prescribed in I_OMR.

## 4. Theorem

**Theorem 4.1.** For M = diag(λ) ⊕ rR_θ as in Section 1:
(a) if (H) holds, every box instance I_OMR and I_MR is positive;
(b) if (H) fails, there are explicit negative instances of both kinds, computable from (A, B, c′).

*Proof.* (a) K × Q is a nonempty open set. By Lemma 3.2 it contains Ψ(n) for some n with n_1, n_2 ≥ 0, n_1 ≠ n_2, in the order of I_OMR. Lemmas 2.1 and 2.2 turn this into a positive answer for both instances.

(b) Take χ from Lemma 3.1. Pick (u°, φ°) with χ(u°, φ°) ≡ π (mod 2π). Choose rational parameters so that K × Q lies in a neighbourhood of (u°, φ°) on which χ stays in (π/2, 3π/2) + 2πZ, which requires |y|·|K| + |c|·|Q| < π and centres close enough. Then no n ∈ Z^2 has Ψ(n) ∈ K × Q, and Lemma 2.2 makes both instances negative. ∎

## 5. Status of the hinge

**Proposition 5.1.** The four exponentials conjecture implies (H).

*Proof.* Suppose θ log λ = π(q_0 log λ + q_1 log r) with rationals q_0, q_1. Take a common denominator D and put L := log(λ^{Dq_0} r^{Dq_1}). With log ω = iθ and log(−1) = iπ, the matrix

  [[ iθ , iπ ], [ L , D log λ ]]

has determinant D(iθ log λ − iπ(q_0 log λ + q_1 log r)) = 0. Since iπ ≠ 0, row 2 = μ·row 1 with μ := D log λ/(iπ). So the entries are x_k y_j with x = (1, μ) and y = (iθ, iπ).
- 1 and μ are Q-linearly independent, since μ is purely imaginary and nonzero.
- iθ and iπ are Q-linearly independent, since θ/π ∉ Q.

The four numbers e^{x_k y_j} are ω, −1, λ^{Dq_0}r^{Dq_1} and λ^D, all algebraic. This contradicts the four exponentials conjecture. ∎

What is known: θ/π is transcendental by Gelfond–Schneider (ω = (−1)^{θ/π} is algebraic and not a root of unity), which excludes q_1 = 0. The case q_1 ≠ 0 is a 2×2 instance of the four exponentials conjecture. As far as we know it is open; the six exponentials theorem needs a third Q-independent column.

**Corollary 5.2 (Question 8.1(2) of [G]).** Take M = diag(2) ⊕ 3R with cos θ = 3/5:
- All box instances of MR_2 (and of OMR_2) are positive iff θ/π ∉ Q + Q·log 3/log 2.
- A single negative instance refutes this four exponentials instance.
- Under the four exponentials conjecture all are positive.

**Corollary 5.3 (uniform version).** Over the class of maps diag(λ) ⊕ rR_θ, the relation set {(λ, r, θ) : (H) fails} is a priori Σ⁰₂: there exist rationals with an equality of computable reals, which is Π⁰₁. It becomes Σ⁰₁ relative to any decision procedure for MR_2 on this class, because (H) fails iff some box instance is negative.

**Remark 5.4 (calibration).**
- If r is a rational power of λ (modulus rank 1), (H) reads θ/π ∉ Q, which is true. This matches [G, Theorem 1.1].
- Without the rotation (real spectrum, modulus rank 2), the analogous hinge is log r/log λ ∉ Q, which is true. It is the Gelfond–Schneider input of [G, Lemma 6.1].
- The complex rank-2 hinge is the first that mixes a logarithm ratio with an angle ratio. It is a four exponentials statement, and it appears at m = 2.
- For real rank 3, the box family of the companion package BoxSentencesAreRankThreeReachabilityInstances needs m = 3. With real spectrum and m = 2, two integer unknowns map into R^2 by a 2×2 matrix of logarithms. The image is a discrete lattice unless that determinant vanishes.
