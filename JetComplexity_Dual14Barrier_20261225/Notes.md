# What decides whether the P3 rule LP reaches η = 1/4: barrier notes

Status: informal, partial. Lead (a), whether Dual(1/4) is feasible, is **still open**. These notes record two facts that narrow it down, plus one restatement.

Setting: Paper 3 of jet-complexity/ai-complexity-notes ("Number-on-the-Forehead Lower Bounds in E^NP for Polynomially Many Players"), §3.2, Lemma "Balanced finite rule list". The split rules come from Uznański (arXiv 2610.10494, Appendices A and B). The LP framing and the dual system (call it Dual(η)) are P3's. For each rule, Dual(η) asks for v with

  Σ_T w_T v(T) + g ≤ η c,

where v(D_X) = v(D_Y) = 0 and v(D_Z(q)) = ln q. P3 proves that Dual(η) is infeasible for every η < 1/4. A finite balanced list with g > ηc exists if and only if Dual(η) is infeasible. P3 states that direction explicitly; the converse is weak duality, summing the inequalities against the list's multiplicities.

## 0. Restatement (already implicit in P3, line "For any split sharing leg Z ...")

For intermediate tensors T, put 𝒱(T) = z(T) v(T) and E(T) = exp v(T). Dual(η) is then equivalent to the conjunction of the following:

- **Supply:** 0 ≤ v(A(x,y)) ≤ η ln(x+y+1). The lower bound 0 ≤ v also holds for B and comes from disposal.
- **Split sharing an input leg X or Y:** 𝒱(P) ≥ Σ_j 𝒱(T_j). This is superadditivity of the volume-scaled valuation, because p_j = z(T_j)/z(P) is forced.
- **Split sharing Z:** E(P) ≥ Σ_j E(T_j). Here P includes the factor D_Z(2) when rule (2) is used. This is superadditivity of the exponentiated valuation, after optimising p (Gibbs).

So a feasible point is a single function that is volume-superadditive on input-leg splits and exp-superadditive on output-leg splits, and is capped by η ln(output size) on the supplied tensors.

## 1. Universal spectral functionals cannot certify any barrier below η = 1/2

**Claim.** Let Φ be any functional on tensors that is monotone under degeneration, multiplicative under ⊗, additive under ⊕, and has Φ(⟨1⟩) = 1. Examples are Strassen's upper support functionals ζ^θ, the quantum functionals, and the flattening ranks. Then the bound Φ yields on the output of any finite balanced list is g ≤ c/2, and nothing stronger.

*Proof.* All the rules are degenerations: [e^0] extraction after Laurent substitutions, followed by restriction. After tensor-power amplification, a balanced list therefore exhibits ⟨M, K, M⟩ with M = e^{c/2}, K = e^{g} (up to e^{o(·)} factors) as a degeneration of a direct sum of about e^{c} unit tensors. Monotonicity and normalisation give Φ(⟨M,K,M⟩) ≤ M^{2+o(1)}.

For a support functional with weight θ = (θ_1, θ_2, θ_3), the leg dimensions of ⟨a,b,c⟩ are ab, bc, ca, so

  ζ^θ(⟨M,K,M⟩) = M^{θ_1+θ_2+2θ_3} K^{θ_1+θ_2}.

Using θ_1+θ_2 = 1−θ_3, this becomes K^{1−θ_3} ≤ M^{1−θ_3}, that is K ≤ M, or g ≤ c/2 (η ≤ 1/2). The same computation applies to every point of the asymptotic spectrum that has been evaluated on matrix multiplication: they all take the value M^{θ-weighted} K^{θ-weighted} with the same exponent balance. In general, no spectral point can do better on ⟨M,K,M⟩ versus ⟨M²⟩ than the case θ_3 = 0. If some spectral point did, it would bound K strictly below M, and the asymptotic spectrum would then refute ω = 2. That is not known to be refuted. ∎

**Consequence.** If Dual(1/4) is feasible, any certificate must use the *restricted shape* of the rule family: only convolution tensors C_ij(r,s), only the two split identities, and the forced volume-proportional frequencies on input-leg splits. It cannot come from a degeneration invariant. Equivalently, Dual(1/4) is a barrier for this method, not a statement about ω(1,θ,1). This is the same situation as the known barriers for the laser method (Ambainis–Filmus–Le Gall; Alman–Vassilevska Williams; Christandl–Vrana–Zuiddam), which are also method-specific.

## 2. The supply bound alone cannot close the gap at η = 1/4

P3 derives a(n) ≤ η ln n + o(ln n), where a(n) is the common limiting slope of 𝒜(n,·) and 𝓑(n,·). The derivation uses only concavity of 𝒜(n,·), the value 𝒜(n,0) = 0, and the supply cap.

**Claim (sharpness of that step).** Under exactly those three constraints, the largest possible slope is

  a*(n) = min_{y>0} η (n+y+1) ln(n+y+1) / y = η (ln n + ln ln n + 1 + o(1)).

*Proof.* A concave 𝒜(n,·) with 𝒜(n,0) = 0 and limiting slope a satisfies 𝒜(n,y) ≥ a y for every y, so a ≤ a*(n). Conversely, the chord y ↦ a*(n) y is concave and lies below the convex cap η(n+y+1) ln(n+y+1), touching it at the minimising y. Write y = tn. The objective becomes (1+1/t)(ln n + ln(1+t)) + O(1/n), and its minimum is at t ~ ln n, with value ln n + ln ln n + 1 + o(1). ∎

P3's two-sided estimate at the end of the proof is

  ½ ln N − O(1) ≤ a_N + b_N ≤ a(N) + a_N + D_N/(2N).

On a subsequence where D_N/N = O(1), this gives a contradiction only if a(N) + a_N ≤ (2η) ln N with 2η < 1/2 strictly. At η = 1/4:

- a_N ≤ ¼ ln(2N+1) is tight to O(1).
- a(N) is only bounded by ¼ (ln N + ln ln N + O(1)), and §2 shows this cannot be improved from supply plus concavity.

So the right-hand side is ½ ln N + ¼ ln ln N + O(1). The slack is of order ln ln N, and it sits entirely in a(N). Hence **any proof that Dual(1/4) is infeasible must bound the limiting slope a(N) using rule (3) or the Z-splits**, not supply. Conversely, a feasible point at η = 1/4 must make a(N) − a_N grow, of size up to ¼ ln ln N, while keeping D_N = O(N) along a subsequence. Pinning down which of these happens is the open part.

## What remains open

- (a) Whether Dual(1/4) is feasible. It is equivalent to whether P3's finite LP can reach inner exponent exactly 1/2, or only approach it. By §1 a certificate must be method-specific. By §2 it must control a(N) beyond the supply bound.
- Leads (b) and (c) from the P3 list were not started.

## Credits

The rules, the LP and the dual system are from P3, which builds on Uznański, arXiv 2610.10494, Appendices A and B. The rectangular exponent ω(1,θ,1) = 2 for θ ≤ 1/2 is Uznański's result. Support functionals are Strassen's; the method-barrier viewpoint follows Ambainis–Filmus–Le Gall, Alman–Vassilevska Williams, and Christandl–Vrana–Zuiddam. The only new material here is the two observations in §1 and §2: §1 is a routine application of known theory, and §2 is an elementary sharpness check.
