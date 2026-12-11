# Special-linear tensor isomorphism over global fields by reduction modulo primes

Status: informal, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135: is TI_SL polynomial-time reducible to TI?) remains open over every field.** This package proves a transfer *from* finite fields *to* global fields on the rigid core. It also shows by explicit examples that the transfer needs the Grunwald–Wang exclusion.

## Setting

K is a global field: a number field, or F_q(t) with p = char F_q ∤ n. T is **strongly rigid** over a field F if Aut_F(T) = Z(F) = {(aI, bI, cI) : abc = 1}. For strongly rigid T and T′ = g₀T the charge c(T, T′) lives in Q_F = (F^*)³/{(a^n, b^n, c^n) : abc = 1}, and TI_SL(T, T′) ⟺ c = 1. The charge has a geometric part χ = d₁d₂d₃ ∈ F^* and a Kummer part in (F^*/F^{*n})² (see SpecialLinearChargeUnderChangeOfScalars and the packages cited there). At a place v where T and g₀ are integral and g₀ is invertible, reduction gives c_v ∈ Q_{k_v}. If T_v is strongly rigid over k_v, then TI_SL,k_v(T_v, T′_v) ⟺ c_v = 1.

**(K, n) is special** if n is divisible by 2^s with s ≥ 3 and K(ζ_{2^s})/K is not cyclic, where 2^s ∥ n (the Grunwald–Wang special case). Function fields with p ∤ n are never special, because K(ζ_{2^s})/K is a constant-field extension, hence cyclic.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Density of detecting places.** Let (K, n) be non-special and c ∈ Q_K, c ≠ 1. The places v with c_v ≠ 1 have Dirichlet density 1 if χ(c) ≠ 1, and density ≥ 1/(n·φ(n)) otherwise. For function fields the same holds among places of degree e, for e in a suitable residue class modulo some f′ ≤ nφ(n). | proved (Chebotarev + Grunwald–Wang) |
| 2 | **Function fields: finite fields ⇒ F_q(t).** Suppose TI_SL ≤ TI holds uniformly over all finite fields F_{q^e} (randomised polynomial-time Turing reduction, correct on strongly rigid tensors). Then TI_SL ≤ TI over F_q(t) by a randomised polynomial-time Turing reduction, correct on pairs with T strongly rigid over K and (UR_B): the places where T is non-integral or T_v is not strongly rigid have total degree ≤ B. Every oracle call is a TI query over F_q(t) itself. The running time is polynomial in n, log q, B, the t-degree of the inputs, and log D_g, where D_g bounds the t-degree of some transporter. | proved, given the height promise D_g (standard function-field Bézout gives log D_g = O(n²) + log(input degree); not re-derived here) |
| 3 | **Number fields under GRH.** Same as 2 for non-special (K, n). Queries go to TI over K and to TI_SL over prime fields F_p with p of polynomial bit length. These become TI_{F_p} queries under the finite-field hypothesis. | proved modulo GRH (Lagarias–Odlyzko effective Chebotarev) and the height promise |
| 4 | **The reduction picture needs the 2-adic place (ℚ, n = 8).** Let T be an integral 8×8×8 tensor, strongly rigid over ℚ̄, and T′ = (diag(16, 1, …, 1), diag(1/16, 1, …, 1), I)·T. Then TI_SL fails over ℚ and over ℚ₂. It holds over ℝ, over every ℚ_p with p odd, and for the reductions over every F_p with p odd. So no set of odd primes detects the charge, although Hasse holds. | proved |
| 5 | **Explicit Hasse failure for TI_SL (K = ℚ(√7), n = 8).** The same pair over K: TI_SL holds over K_v for every place v and fails over K. This is an explicit instance of the Ш¹(K, μ₈) ≠ 0 case recorded abstractly in ArithmeticChargeOfConnectedTensorStabilisers, Result 4. | proved |
| 6 | **Direction of transfer.** Together with the regular-descent theorem of SpecialLinearChargeUnderChangeOfScalars (F_q is the constant slice of F_q(t)): OQ 1.9 over all finite fields of characteristic p implies OQ 1.9 over F_q(t) on the uniformly rigid core. OQ 1.9 over F_q(t) implies TI_SL,F_q ≤ TI_{F_q(t)}. The global problem reduces to the local finite-field problems, and contains them as a slice; neither closes the finite-field case. | proved (structural) |

## What this settles and what it does not

- **Settled.** On the rigid core, special-linear isomorphism over a global function field is no harder than over its finite residue fields: a conditional transfer, unconditional in its number theory, since Weil's Riemann hypothesis gives effective Chebotarev. Over number fields the same holds under GRH. Results 4–5 show where the exclusion is genuinely needed: an n = 8 pair over ℚ that no odd prime detects, and an explicit Hasse failure over ℚ(√7).
- **Not settled.** Nothing here reduces the finite-field problem to anything else. The direction is finite ⇒ global. Over ℚ the rigid core is already decidable by transporter search followed by an n-th-power test (ArithmeticChargeOfConnectedTensorStabilisers L7). Result 3 is about polynomial-time reductions, not decidability.

## Prior art

Grunwald–Wang (Wang 1950; Artin–Tate, *Class Field Theory*; Neukirch–Schmidt–Wingberg, Ch. IX). The example "16 is an 8-th power locally everywhere in ℚ(√7) but not globally" is classical (Wang). Chebotarev density; its effective forms: Lagarias–Odlyzko 1977 under GRH for number fields, and Weil's bound for function fields (e.g. Fried–Jarden, *Field Arithmetic*, the function-field Chebotarev theorem). No theorem numbers from these sources are used. In this repository, ArithmeticChargeOfConnectedTensorStabilisers has the abstract Ш statement and good-prime reduction for integral membership; HeightBarrierForTensorSearchOverQ has Hensel and LLL search transfer. New here: the density bound for detecting places, the randomised transfer from finite fields to global fields with all oracle calls inside TI_K (function fields), and the explicit special-case pairs.

## Open questions

1. Remove the height promise in Result 2 with a self-contained bound on transporter degrees for strongly rigid tensors over F_q(t).
2. Uniform rigidity (UR_B) with B polynomial for generic T over F_q(t): a degree bound for the non-rigid locus would give it.
3. A converse: does OQ 1.9 over F_q(t) on non-constant inputs say anything about F_q beyond the constant slice?

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9). W. Grunwald, S. Wang, E. Artin, J. Tate (Grunwald–Wang). N. Chebotarev; J. C. Lagarias, A. M. Odlyzko; A. Weil; M. Fried, M. Jarden. Earlier packages in this repository as cited.

Proofs: [Proof.md](Proof.md).
