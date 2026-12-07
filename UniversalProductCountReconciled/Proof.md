# How many products make integer linear systems undecidable: the count, reconciled

Written proof, not independently audited. Informal bookkeeping; no computation.

## 0. The question and the two numbers in circulation

H_n: a linear system over Z plus n constraints l·l′ = l″ with integer affine l's; m* is the least n with H_n undecidable (H_n ≤_m H_{n+1}, so m* is a threshold). Two upper bounds appear in this repository: 107 (package MultiplicativeComplexityThresholds) and 99 (package ProductThresholdSignSavings). Neither number is stated by Z.-W. Sun; both are derived from his universal system.

**Verdict.** The two numbers are not in conflict. 107 = 50 + 3·19 is the first count; 99 = 50 + 3·14 + 3 + 4 is the same count after three proved savings among the 19 sign conditions. Citations of 107 after the later package are out of date. Every ingredient is re-checked below.

**Lower bound.** m* ≥ 3, because H_2 is decidable (package ProductSystemsExactRankReduction, Theorem 3.2; the proof there uses only the decidability of one quadratic equation).

## 1. The source

Z.-W. Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594v3 (preprint, 27 Nov 2026), §8, "The quadratic system", equations (8.10)–(8.25). We re-read the printed system on pp. 21–22. Sun's statement (used as a black box; his proof is not audited here): for a fixed program index a_* with index data z, u, y, h, q, K_0, κ, d_0 (Sun's (8.3): q = 2z, K_0 = q^h, κ = 32q^{4h+1}, h, u, d_0 > 0) and for x ∈ N, x ∈ W_{a_*} if and only if the 35 displayed equations have a solution in 47 **positive** integers. The input x and the index data enter only as coefficients. Choosing W_{a_*} c.e.-complete gives an undecidable family. The 47 unknowns:

B, C_1, D_1, c, D_0, ℓ, μ, α, Δ, λ, ε, S, T, R, L_B, Γ, J_1, c_2, Q_2, N, H_c, H_ℓ, N_2; A, φ, D, J_AC, F, G, H_J, I, i, j, o, X_c, Y_0, J_GH; V, k, D′, J′; w, r; K_p, L, η, s.

Affine abbreviations: b = x + ε, Q = 1 + L_B − λ, e = zλ + D_0, C = 2R + 1 + C_1 + φ, W_* = (1 + 2c_2)(d_0 + K_0u) + q(u + c_2); g = c − 1 − xB (linear in c, B since x is a constant).

## 2. Fifty products (re-checked against the printed system)

Additions and multiplication by constants are free (x and the index data are constants). [·] denotes one product of two affine forms.

(8.10) 1 [λ·B] = L_B. 2 [b·b], B = κ·(2). 3 [B·(2A − B)], Γ = (3) − 1. 4 [A·C_1] = J_1.
(8.11) 5 [C_1·B]; 6 [α·Γ]; D_1 = Q + J_1 − (5) + (6) is linear. 7 [D_1·D_1]; 8 [(J_1 − C_1)(J_1 + C_1)]; (7) = (8) + 1.
(8.12) 9 [Δ·(A − 1)]. 10 [c·c] = c_2.
(8.13) 11 [c_2·(D_0 + K_0ℓ)], since (1 + 2c_2)(D_0 + K_0ℓ) = D_0 + K_0ℓ + 2·(11). 12 [B·(ℓ + c_2 + W_* + μ)], since B(ℓ + c_2) + (W_* + μ)(B − q) = (12) − q(W_* + μ) and W_* is affine in c_2. The equation is linear in (11), (12).
(8.14)–(8.15) 13 [Q·Q] = Q_2. 14 [Q_2·Q_2] = N. 15 [Q·ℓ]. 16 [Q_2·(15)] = Q³ℓ = H_ℓ. 17 [c_2·D_0]. 18 [Q·(17)]. 19 [Q_2·(e + (18))]; then S = g + (15) + (19), which is (8.15) with H_c = Q³c_2 substituted. (On positive solutions QH_c = Nc_2 and QH_ℓ = Nℓ force H_c = Q³c_2, H_ℓ = Q³ℓ; conversely these values satisfy them. So the rewriting is equivalent and removes the unknown H_c.)
(8.16) 20 [ε·ℓ], since (b − 1)ℓ = (x − 1)ℓ + (20). 21 [(Q − 1 + (1 − q)λ)·(Q + Q_2)]. 22 [(B − 2)·(16)].
(8.17) 23 [N·N] = N_2. 24 [S·(N_2 − N)]. 25 [(T + 1)·(N_2 − 1)].
(8.18) 26 [A·C] = J_AC. 27 [D·D]. 28 [(J_AC − C)(J_AC + C)].
(8.19) 29 [2i·C] = X_c. 30 [D·X_c] = Y_0. 31 [F·F]. 32 [(Y_0 − X_c)(Y_0 + X_c)].
(8.20) 33 [F·(F − A)]. 34 [j·C].
(8.21) 35 [G·H_J] = J_GH. 36 [I·I]. 37 [(J_GH − H_J)(J_GH + H_J)]. 38 [o·F].
(8.22) 39 [R·(w + k)] = V. 40 [N_2·V] = A. 41 [(R + 1)·A] = J′. 42 [D′·D′]. 43 [(J′ − A)(J′ + A)].
(8.23) 44 [ε·w], since bw = xw + (44). 45 [r·(4A − 5)].
(8.24) 46 [A·(J_AC − D)] = K_p. 47 [L·L]. 48 [J_AC·(J_AC − 4K_p)]; η = (47) − (48).
(8.25) 49 [η·L]; (4L − 2η − 3)L = 4·(47) − 2·(49) − 3L. 50 [N_2·s].

Total **50**. Each Pell-type row X² = Y² − Z² + 1 has a quadratic part of rank 3 and so needs two products in any rewriting by products of affine forms in its own unknowns (a sum of m products has quadratic part of rank ≤ 2m); the five such rows use exactly ten.

## 3. Sign conditions

H_n has integer unknowns, so positivity must be paid for. A condition u ≥ 1 costs 3 products: u − 1 = a² + b² + c² + c (by Gauss–Legendre, 4m + 1 is a sum of three squares for every m ≥ 0, and parity forces one odd and two even squares; conversely the right side is ≥ 0). Lower bound 2 (package MultiplicativeComplexityThresholds, Lemma 0.5); whether 2 suffices is OPEN.

**Lemma 3.1 (sign chase; re-checked).** On an integer solution of (8.10)–(8.25) in which the 19 unknowns c, D_0, ℓ, μ, α, Δ, λ, ε, φ, F, i, j, o, k, w, r, L, η, s are positive, all 47 unknowns are positive after replacing D′ by |D′|.
*Proof (order of deduction).* b ≥ 1 and B = κb² ≥ κ > max(4b, q + 1, 2); L_B, Q = 1 + λ(B − 1) ≥ B, c_2, Q_2, N, N_2 > 0 and H_c = Q³c_2, H_ℓ = Q³ℓ > 0. The right side of (8.13) equals K_0 + W_*(B − q − 1) + μ(B − q) > 0, so (1 + 2c_2)(D_0 + K_0ℓ) + B(ℓ + c_2) < Q, in particular Bℓ < Q. S > 0: g ≥ −xB > −Q² and Q_2e ≥ Q². T > 0: (b − 1)ℓ < Bℓ/4 < Q/4, and Q − 1 + (1 − q)λ = λ(B − q) > 0. R > 0 from (8.17). V, A > 0 and A ≥ 2N_2 > Q ≥ B; J′ > A so D′² > 1. Γ = B(2A − B) − 1 > 0, C_1, J_1, D_1 = Q + C_1(A − B) + αΓ > 0. C, J_AC > 0 and D = bw + (A − 2)C + r(4A − 5) > 0. X_c, Y_0 > 0; F² = X_c²C²(A² − 1) + 1 ≥ A², so G ≥ A > 0; H_J, J_GH, I > 0. D² < J_AC², so K_p = A(J_AC − D) > 0. □

This gives the first count **107 = 50 + 3·19**.

**Savings (re-checked).**
(S1) λ is free. Without λ ≥ 1, (8.13) still gives Q > B(ℓ + c_2) ≥ 2B (it does not use λ), while Q = 1 + λ(B − 1); λ ≤ 0 would give Q ≤ 1. Saves 3.
(S2) i is free. i, X_c, Y_0 occur only in (8.19), where the substitution (i, X_c, Y_0) ↦ (−i, −X_c, −Y_0) preserves every equation. If i = 0 then X_c = Y_0 = 0, F² = 1, F = 1 (F ≥ 1 imposed), G = A + (1 − A) = 1, J_GH = H_J, I² = 1; but I = D + oF ≥ 2. Saves 3.
(S3) L, η, s ≥ 1 is equivalent, on solutions, to L ≥ 2 and (η − 1)(2L − 2 − η) ≥ 0. (⇒) 4L − 2η − 3 = N_2s/L > 0 and odd, so η ≤ 2L − 2, and η ≥ 1 then gives L ≥ 2. (⇐) If η < 1 or η > 2L − 2 the product is negative (L ≥ 2 makes 2L − 2 ≥ 2); so 1 ≤ η ≤ 2L − 2, 4L − 2η − 3 ≥ 1 and s ≥ 1. Cost: L ≥ 2 (3) plus the interval: one product η·η (the cross term ηL is product 49) and one sign condition (3), i.e. 7 instead of 9. Saves 2.

**Theorem 3.2. CONDITIONAL on Sun's theorem in arXiv:2609.01594v3, §8.** H_n is undecidable for every n ≥ **99** = 50 + 3·14 + 3 + 4 (14 plain conditions c, D_0, ℓ, μ, α, Δ, ε, φ, F, j, o, k, w, r; L ≥ 2; the interval).

So **3 ≤ m* ≤ 99** (upper bound conditional on the preprint).

## 4. Without the preprint

Qualitatively, H_n is undecidable for some explicit n by the Davis–Putnam–Robinson–Matiyasevich theorem and Skolem's reduction of any equation to a system of products and sums. The explicit published route in this repository is Jones's universal system (J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982)) through the degree-2 transcription of A. Mishchenko and A. Treier (J. Phys. Conf. Ser. 1050 (2018) 012054): 55 products plus 3 per positive unknown, giving n ≥ 241 with all 62 unknowns signed (MultiplicativeComplexityThresholds §1.4; QUOTED, the transcription and Jones's paper were not re-read here).

## 5. What would lower the bound

Of the 99 products, 49 pay for signs. Three levers, all OPEN: (i) a 2-product positivity gadget (impossible in the restricted straight-line model, ProductThresholdSignSavings Proposition B; open with auxiliary equations); (ii) re-proving Sun's reverse direction under "≠ 0" instead of "≥ 1" for some of the 14 unknowns (each would cost 1 instead of 3: u ≠ 0 iff u = (2a − 1)(3b − 1)); (iii) a universal system designed over Z. In the other direction, ProductSystemsExactRankReduction shows that at the threshold level the undecidability sits on a proper Zariski-closed set of instances at every shape.

## 6. Weakest step

The whole upper bound rests on Sun's preprint theorem (§8), used as a black box; its proof was not audited. The 50-product count and the savings are elementary and were re-checked line by line against the printed equations.
