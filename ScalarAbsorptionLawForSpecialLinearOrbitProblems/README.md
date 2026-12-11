# The scalar-absorption law for special-linear orbit problems

Status: **informal, not independently audited.** Written proofs. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** OQ 1.9 asks whether special-linear 3-tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI.

## The problem

Let G = ∏ GL_{n_i}(F) act linearly on V. For a set S of factors, G_S is the subgroup where det g_i = 1 for i ∈ S. When does the G_S-orbit problem reduce to the G-orbit problem? Special cases:
- Special-linear tensor isomorphism versus TI (CGQTZ, OQ 1.9).
- SL-conjugacy and SL-equivalence of matrix tuples.
- SL-orbits of quiver representations.
- SL-equivalence of forms.

This package gives the general bookkeeping law for all such problems. It says:
- which part of the difference between the two orbit problems is forced by the format;
- when that part vanishes identically;
- how it splits into a geometric part and a Kummer part;
- why module-type problems are easy.

OQ 1.9 is one corollary, and it is exactly the case where the law stops.

## Results

| Statement | Status |
|---|---|
| **Law 1 (charge).** v′ ∈ G_S·v ⟺ v′ = g₀v and det_S(g₀) ∈ det_S Stab(v). The charge group (F*)^S / det_S Stab(v) is a quotient of the format charge group Q_S = (F*)^S / det_S(K), where K is the scalar kernel of the action. | proved |
| **Law 2 (Smith form).** Over F_q, Q_S is the cokernel of an explicit integer matrix mod q − 1, computable in polynomial time. **d-tensors:** Q ≅ Z/(q−1) ⊕ ⊕_j Z/gcd(e_j, q−1), where the e_j are the elementary divisors of the matrix with columns n_j e_j − n_d e_d. For d = 3: e_1 = gcd(n_1, n_2, n_3) and e_1e_2 = gcd(n_1n_2, n_1n_3, n_2n_3). The free part is read by the format character π_fmt = ∏ det_i^{L/n_i}, L = lcm(n_i). | proved |
| **Corollary (Kummer-free formats).** For 3-tensors with pairwise coprime n_1, n_2, n_3, the Kummer part vanishes for every q, and Q ≅ F* via π_fmt. | proved |
| **Partial SL.** For S ⊊ [d], Q_S = ⊕_{i∈S} Z/gcd(n_i, q−1). This is pure Kummer: the n_i-th power class of det g_i. | proved |
| **Law 3 (collapse, all inputs).** (a) TI^S = TI identically if S ⊊ [d] and gcd(n_i, q−1) = 1 for i ∈ S. (b) In a Kummer-free format, TI_SL(T, T′) ⟺ some transporter has π_fmt = 1, for every tensor, rigid or not. | proved |
| **Non-concise modes are free.** TI^S(T, T′) ⟺ TI^{S′}(core T, core T′), where S′ drops the modes in which T is not concise. Deterministic polynomial time. | proved |
| **Special-linear ladder.** TI ≤ TI^{1} ≤ TI^{12} ≤ TI_SL, each step by one zero slice. OQ 1.9 ⟺ all three steps collapse. | proved |
| **Law 4 (algebra stabilisers).** If the G-problem has polynomial-time search and Stab(v) is the unit group of a computable algebra E, then every G_S-problem is in randomised polynomial time. det_S(E^×) is computed by Wedderburn decomposition, and membership by Smith form and power-residue tests; no discrete logarithms are needed. | proved |
| **Corollary (quivers).** SL_α-isomorphism of quiver representations over F_q, for any subset of SL vertices, is in randomised polynomial time. This includes SL-conjugacy and SL_a × SL_b-equivalence of matrix tuples. The format charge group of a connected quiver is (Z/(q−1))^{\|S\|−1} ⊕ Z/gcd(α_S, q−1). | proved modulo polynomial-time module isomorphism (Chistov–Ivanyos–Karpinski; Brooksbank–Luks; cited, not re-opened) |
| Forms and bilinear forms | format charge groups computed (Section 5 of the proof) |

## What this says about OQ 1.9

- **Format.** For 3-tensors the format charge group is F* × (Z/γ)² in the cube case, with γ = gcd(n, q−1). Laws 1–3 do all the format bookkeeping.
- **Not a reduction.** Law 4 is the mechanism that makes module-type SL problems easy. It does not apply to 3-tensors, because Stab(T) under GL³ is a general algebraic group, not a unit group of an algebra.
- **Kummer-free formats.** A pairwise coprime format removes the Kummer part for every q, but no algebraic construction moves a cube tensor into such a format while keeping the Kummer information (Kummer conservation, RigidChargeSplittingAndKummerConservation, Theorem 2).

The tree package SpecialLinearTensorIsomorphismReductionTree uses these laws as its format, ladder and concise-core edges.

## Prior art

- Lemma 1.1 is the standard coset argument; it is used throughout the companion packages for cube tensors.
- The rigid charge group F* × (Z/γ)² is from RigidTensorSpecialLinearCharge.
- Semi-invariants of quivers (King; Derksen–Weyman) describe the geometric characters of quiver SL-actions.
- Module isomorphism in polynomial time is due to Chistov–Ivanyos–Karpinski and Brooksbank–Luks. Rónyai gives the algorithmic Wedderburn decomposition.

New here, as far as we found:
- the Smith-form formula for general formats;
- the Kummer-free pairwise-coprime formats;
- the partial-SL collapse;
- the non-concise collapse and the ladder;
- the algebra-stabiliser law and its quiver corollary (elementary, possibly folklore).

## Open questions

1. A version of Law 4 for stabilisers that are F_q-points of connected solvable groups with explicitly given tori. This would recover the torus packages in one statement.
2. Whether some non-algebraic construction maps cube-format Kummer charge into the geometric charge of a Kummer-free format.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9); A. L. Chistov, G. Ivanyos, M. Karpinski; P. A. Brooksbank, E. M. Luks (module isomorphism); L. Rónyai (algorithmic Wedderburn theory); A. D. King; H. Derksen, J. Weyman (quiver semi-invariants).

Proofs: [Proof.md](Proof.md).
