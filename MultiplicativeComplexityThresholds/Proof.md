# How few products, quadrics and 4-cells make integer solvability undecidable

Informal written proofs, self-checked, not independently audited. No computation is used in any proof; every count below is a hand count shown in full.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / KILLED / QUOTED (source; whether re-read).

**Correction and update.** Theorem 4(d) below lists the residual family (★) as OPEN and §2 ends with reasons why standard methods "do not apply". That assessment was wrong: (★) is decidable by an elementary size argument once the second product W = PQ − γT − δ is restored (folder `TwoProductSystemsDecidable`). Hence H_2 is decidable and the gap in §5 is 3 ≤ m*(H) ≤ 107. The upper bounds and exchange rates are unaffected.

## 0. Definitions

- **H_n.** Input: a linear system over Z together with n constraints l(z)·l'(z) = l''(z), the l's integer affine forms in the unknowns z (any number of unknowns). Question: is there an integer solution? (Folder BilinearUsesAndIsotopes, Part 1.)
- **Q_k.** Input: k integer polynomials of degree at most 2 in any number of unknowns. Question: common integer zero?
- **C_c.** Input: a finite pair (X, A), dim X ≤ 4, with c relative 4-cells, and a map A → S². Question: does it extend over X?
- **Multiplicative complexity** of a system: the least number of product constraints l·l' = l'' (affine arguments, additions and multiplications by constants free) needed to express it.
- For a threshold problem P_m, write m*(P) for the least m with P_m undecidable.

Elementary facts used throughout (PROVED-informal):

**Lemma 0.1 (linear equations are free in Q_k).** A system of k quadratic equations plus any integer linear system is equivalent to k quadratic equations. *Proof.* Parametrise the integer solutions of the linear system as z = z_0 + G y (Hermite normal form; if there are none, output 0 = 1) and substitute: degrees do not rise. □

**Lemma 0.2.** H_n ≤ Q_n (many-one). *Proof.* Each product constraint is one quadratic equation; Lemma 0.1 removes the linear system. □

**Lemma 0.3 (inlining).** In a quadratic system, an equation y = F(z) (F of degree ≤ 2) can be deleted, substituting F for y, whenever y occurs only in the linear part of every other equation. □

**Lemma 0.4 (rank bound, straight-line model).** The quadratic part of a sum of n products of affine forms has rank at most 2n over Q. So a quadratic constraint whose quadratic part has rank r costs at least ⌈r/2⌉ products, and at least 2 if r = 2 and the form is anisotropic over Q, *when it is written as an affine combination of products of affine forms in its own variables*. The lemma says nothing about encodings that use auxiliary unknowns; "locally optimal" below is meant in this restricted sense only. □

**Lemma 0.5 (positivity costs 3, and at least 2).**
(a) u ≥ 0 iff u = a² + b² + c² + c for some integers a, b, c: three products (a·a, b·b, c·(c+1)).
(b) The set N ⊂ Z is not definable with one product.

*Proof.* (a) If u ≥ 0 then 4u + 1 ≡ 1 (mod 4) is not of the form 4^i(8j+7), so it is a sum of three squares (Gauss–Legendre, QUOTED, classical). Squares are 0 or 1 mod 4, so exactly one of the three is odd: 4u + 1 = (2c+1)² + (2a)² + (2b)², i.e. u = a² + b² + c² + c. The converse is clear since c² + c ≥ 0.
(b) Suppose N = {x : ∃ z, linear system, one product constraint}. Apply the reduction of BilinearUsesAndIsotopes Lemma 1.6 to the instance with x adjoined as an unknown. In every case x is, on the solution set, either (i) a nonconstant affine function of coordinates ranging over a residue class or a lattice coset, which takes negative values; or (ii) constant or confined to finitely many points; or (iii) of the form x = α pq + βp + β'q + β_0 (α ≠ 0) with p, q independent and free in a lattice coset, which takes arbitrarily negative values (p → +∞, q → −∞); or (iv) a one-variable quadratic polynomial in p over a residue class, whose values have density zero. None of these is N. □

So the cost τ_+ of a positivity constraint satisfies 2 ≤ τ_+ ≤ 3; the exact value is OPEN.

**Lemma 0.6 (nonvanishing costs 1).** u ≠ 0 iff u = (2a − 1)(3b − 1) for some integers a, b. *Proof.* Neither factor vanishes. Conversely write u = 2^k m, m odd; exactly one of 2^k, −2^k is ≡ 2 (mod 3); call it 3b − 1, and put 2a − 1 = u/(3b − 1) = ±m. □

## 1. Upper bounds for H_n and Q_k

### 1.1 The source systems

**(S) A preprint quadratic system.** Z.-W. Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594v3, Section 8, equations (8.10)–(8.25). Read from the text. For a fixed program index a_* the index data z, u, y, h, q, K_0, κ, d_0 are fixed integers, and for x ∈ N: x ∈ W_{a_*} iff the 35 displayed equations have a solution in 47 positive integers. Index data and the input x enter only as coefficients. Choosing a_* with W_{a_*} c.e.-complete gives undecidable families. **QUOTED** (statement and equations re-read; the proof of the theorem was not audited).

The system, transcribed (b = x + ε, Q = 1 + L_B − λ, e = zλ + D_0, C = 2R + 1 + C_1 + φ, W_* = (1 + 2c_2)(d_0 + K_0u) + q(u + c_2) are affine abbreviations, g = c − 1 − xB):

- (8.10) L_B = λB, B = κb², Γ = 2AB − B² − 1, J_1 = AC_1;
- (8.11) D_1 = Q + J_1 − C_1B + αΓ, D_1² = J_1² − C_1² + 1;
- (8.12) C_1 = h + Δ(A − 1), c_2 = c²;
- (8.13) Q − (1 + 2c_2)(D_0 + K_0ℓ) − B(ℓ + c_2) = K_0 − W_* + (W_* + μ)(B − q);
- (8.14) Q_2 = Q², N = Q_2², QH_c = Nc_2, QH_ℓ = Nℓ;
- (8.15) S = g + Qℓ + Q_2e + H_cD_0;
- (8.16) T = Q − 1 − (b − 1)ℓ + (Q − 1 + (1 − q)λ)(Q + Q_2) + (B − 2)H_ℓ;
- (8.17) N_2 = N², R = S(N_2 − N) + (T + 1)(N_2 − 1);
- (8.18) J_AC = AC, D² = J_AC² − C² + 1;
- (8.19) X_c = 2iC, Y_0 = DX_c, F² = Y_0² − X_c² + 1;
- (8.20) G = A + F(F − A), H_J = 2R + 1 + jC;
- (8.21) J_GH = GH_J, I² = J_GH² − H_J² + 1, I = D + oF;
- (8.22) V = R(w + k), A = N_2V, J' = (R + 1)A, D'² = J'² − A² + 1;
- (8.23) D = bw + J_AC − 2C + r(4A − 5);
- (8.24) K_p = A(J_AC − D), η = L² − J_AC² + 4J_AC K_p;
- (8.25) (4L − 2η − 3)L = N_2 s.

Equation count: 4 + 2 + 2 + 1 + 4 + 1 + 1 + 2 = 17 source, 2 + 3 + 2 + 3 = 10 Lucas, 4 + 1 + 2 + 1 = 8 size/extraction; 35 in all.

**(J) A published quadratic system.** A. Mishchenko and A. Treier, *Universal input of knapsack problem for groups*, J. Phys. Conf. Ser. 1050 (2018) 012054, §4, equations (8)–(57): a degree-2 form of Jones's universal system (J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic 47 (1982)). Fifty equations in positive integer unknowns, with x, and three index constants as parameters. **QUOTED** (equations re-read from the printed page; correctness of the transformation from Jones's system not audited; Jones's paper was not obtained).

### 1.2 Sign reduction for (S)

**Lemma 1.1.** Every integer solution of (S) in which the 19 unknowns

 c, D_0, ℓ, μ, α, Δ, λ, ε, φ, F, i, j, o, k, w, r, L, η, s

are positive becomes a solution in positive integers after replacing D' by |D'|. **PROVED-informal**, using only the equations and the index-data facts in Sun's (8.3) (q = 2z, K_0 = q^h, κ = 32q^{4h+1}, h, u, d_0 > 0).

*Proof.* In order:
1. b = x + ε ≥ 1, B = κb² ≥ κ > max(4b, q + 1, 2); L_B = λB > 0; Q = 1 + λ(B − 1) ≥ B; c_2 = c² > 0; Q_2, N = Q⁴, N_2 > 0; H_c = Q³c_2 > 0 and H_ℓ = Q³ℓ > 0 from (8.14).
2. (8.13): the right side equals K_0 + W_*(B − q − 1) + μ(B − q) > 0 (W_* > 0). Hence (1 + 2c_2)(D_0 + K_0ℓ) + B(ℓ + c_2) < Q, in particular Bℓ < Q.
3. S > 0: g ≥ −xB > −Q² because x < b < B ≤ Q, while Q_2e ≥ Q² since e ≥ 1; the other terms of (8.15) are positive.
4. T > 0: (b − 1)ℓ < Bℓ/4 < Q/4, so Q − 1 − (b − 1)ℓ > 0; the other terms of (8.16) are positive since B > q and B > 2.
5. R > 0 from (8.17), as N_2 > N > 1.
6. V = R(w + k) > 0, A = N_2V > 0, and A ≥ 2N_2 > Q ≥ B, so A > B ≥ 3. J' = (R + 1)A > A, so D'² = J'² − A² + 1 > 1: take D' = |D'|.
7. Γ = B(2A − B) − 1 ≥ BA − 1 > 0. C_1 = h + Δ(A − 1) > 0, J_1 = AC_1 > 0, D_1 = Q + C_1(A − B) + αΓ > 0.
8. C > 0, J_AC > 0, and D = bw + (A − 2)C + r(4A − 5) > 0 by (8.23).
9. X_c = 2iC > 0, Y_0 = DX_c > 0. From (8.18), D² − 1 = C²(A² − 1), so F² = X_c²C²(A² − 1) + 1 ≥ A², hence F ≥ A and G = A + F(F − A) ≥ A > 0. H_J > 0, J_GH > 0, I = D + oF > 0.
10. D² = J_AC² − C² + 1 < J_AC², so 0 < D < J_AC and K_p = A(J_AC − D) > 0.
All 47 unknowns are now positive. □

(The same list of 19 appears in folder BilinearArithmeticAndTopology, SparseQuadraticSystems.md; the derivation above is independent of it.)

### 1.3 Product count for (S): 50 products

Additions and constant multiples are free; x and the index data are constants. A product of two affine forms is written [·]. Sharing is used where indicated.

Source block (25):
1 [λ·B] = L_B. 2 [b·b], B = κ·(that). 3 [B·(2A − B)] = Γ + 1. 4 [A·C_1] = J_1. 5 [C_1·B]. 6 [α·Γ]; (8.11a) is linear in these. 7 [D_1·D_1]. 8 [(J_1 − C_1)·(J_1 + C_1)]; (8.11b) is 7 = 8 + 1. 9 [Δ·(A − 1)]. 10 [c·c] = c_2. 11 [c_2·(D_0 + K_0ℓ)]. 12 [B·(ℓ + c_2 + W_* + μ)]; (8.13) is linear in 11, 12 because W_* is affine in c_2 and (1 + 2c_2)(D_0 + K_0ℓ) = D_0 + K_0ℓ + 2·(11). 13 [Q·Q] = Q_2. 14 [Q_2·Q_2] = N. 15 [Q·ℓ] =: u_1. 16 [Q_2·u_1] = Q³ℓ (this is H_ℓ). 17 [c_2·D_0] =: m_1. 18 [Q·m_1] =: m_2. 19 [Q_2·(e + m_2)]; then S = g + u_1 + (19), which is (8.15) with H_c = Q³c_2 eliminated. 20 [ε·ℓ]; (b − 1)ℓ = (x − 1)ℓ + (20). 21 [(Q − 1 + (1 − q)λ)·(Q + Q_2)]. 22 [(B − 2)·(16)]; T is linear in 20, 21, 22. 23 [N·N] = N_2. 24 [S·(N_2 − N)]. 25 [(T + 1)·(N_2 − 1)].

Replacing the four products of (8.14c,d) and the three of (8.15) by items 15–19 and 22 is an equivalent rewriting: in any solution of the original, H_c = Q³c_2 and H_ℓ = Q³ℓ (Q > 0), and conversely the new variables determine H_c, H_ℓ.

Lucas block (13): 26 [A·C]. 27 [D·D]. 28 [(J_AC − C)(J_AC + C)]. 29 [2i·C]. 30 [D·X_c]. 31 [F·F]. 32 [(Y_0 − X_c)(Y_0 + X_c)]. 33 [F·(F − A)]. 34 [j·C]. 35 [G·H_J]. 36 [I·I]. 37 [(J_GH − H_J)(J_GH + H_J)]. 38 [o·F].

Size and extraction block (12): 39 [R·(w + k)]. 40 [N_2·V]. 41 [(R + 1)·A]. 42 [D'·D']. 43 [(J' − A)(J' + A)]. 44 [ε·w] (bw = xw + εw). 45 [r·(4A − 5)]. 46 [A·(J_AC − D)]. 47 [L·L]. 48 [J_AC·(J_AC − 4K_p)]; η = (47) − (48). 49 [η·L]; (4L − 2η − 3)L = 4·(47) − 2·(49) − 3L. 50 [N_2·s].

Total 25 + 13 + 12 = 50. By Lemma 0.4 the five Pell-type rows X² = Y² − Z² + 1 each need 2 products (rank 3), so those ten are locally optimal.

### 1.4 Product count for (J): 55 products

Equations (8)–(26) define nineteen auxiliary variables, each by one product: 19. Then: (27) B = const·Γ_1²: 1. (28): C_1(Γ_23 − B), αΓ_3: 2. (29): (Γ_4 − C_1)(Γ_4 + C_1), D_1²: 2. (30): 1. (31): (Γ_26 − ε)B = xB by (57), linear: 0. (32): Γ_26ℓ = xℓ + εℓ and BΓ_6: 2. (33), (34): 1 each. (35): ℓΓ_24, e(Γ_8 + 4zΓ_22), Γ_9(−2zΓ_22 + Γ_20 + Γ_21): 3. (36): (Γ_26 − 1)ℓ reuses εℓ; (Γ_9 − 2λz)(Γ_24 + Γ_8), (B − 2)Γ_21: 2. (37): 1. (38): 2. (39): 1. (40): 2. (41): 1. (42) h(P − 1): 1. (43), (44), (45): 1 each. (46): εw, Γ_23(Γ_25 + 4γ): 2. (47)–(52): 1 each (six). (53): I², H(H − Γ_10): 2. (54)–(57): linear.

Running total: 19, 20, 22, 24, 25, 25, 27, 28, 29, 32, 34, 35, 37, 38, 40, 41, 42, 43, 44, 45, 47, 48, 49, 50, 51, 52, 53, 55. Total **55**. The published system has 62 positive unknowns after the stated eliminations (as counted in SparseQuadraticSystems.md, which also argues that 18 positivity conditions suffice; that sign argument is QUOTED, not re-derived here).

### 1.5 Theorems

**Theorem 1 (products).**
(a) H_n is undecidable for every n ≥ **107** = 50 + 3·19. **CONDITIONAL on (S)** (Sun's Theorem 1.2, preprint); the count and Lemma 1.1 are PROVED-informal.
(b) From the published system (J): n ≥ 55 + 3·62 = **241**, CONDITIONAL only on the correctness of (J); and n ≥ 55 + 3·18 = **109** if one also accepts the 18-condition sign reduction of SparseQuadraticSystems.md (QUOTED).
These replace the crude bound 7888 of BilinearUsesAndIsotopes Theorem 1.7(b).

*Proof of (a).* Fix a_* with W_{a_*} c.e.-complete. For input x, take the 50 products of §1.3, the linear rows, and for each of the 19 unknowns of Lemma 1.1 the constraint u − 1 = a² + b² + c² + c (Lemma 0.5(a), 3 products). A solution of this H_107 instance gives a positive solution of (S) by Lemma 1.1; a positive solution of (S) gives one of the instance. □

**Theorem 2 (quadrics).**
(a) Q_k is undecidable for every k ≥ **54** = 35 + 19 (each positivity condition u − 1 = a² + b² + c² + c is one quadratic equation; x is a coefficient). **CONDITIONAL on (S).** With the input confined to one right-hand side of a fixed system, 55.
(b) From (J): k ≥ 50 + 62 = **112** (CONDITIONAL on (J)), or 50 + 18 = 68 with the quoted sign reduction.

Q_k is cheaper than H_n because one quadratic equation may carry several products.

**Proposition 3 (no general merging in degree 2).** There is no algorithm that turns two arbitrary quadratic equations into one quadratic equation with the same solvability (with extra unknowns allowed). **PROVED-informal.** *Proof.* Iterating it would reduce every Q_k to Q_1, which is decidable (Siegel; Grunewald–Segal, QUOTED, not re-read), while Q_k is undecidable for some k (DPRM and Skolem's reduction to quadratic systems). □

So below 54 one needs a different universal construction, not a merging device. Two weaker merges were tested and **KILLED** as general tools: (i) a single quadric enforcing u ≥ 1 and v ≥ 1 — if the auxiliary part is definite, the integer projection is, up to congruences and finitely many exceptions, the region where a quadratic polynomial in (u, v) is nonnegative, and such a region is bounded by a conic; the region bounded by a hyperbola has two components, both containing integer points in every residue class, so it is never the quadrant (heuristic, not a full proof for indefinite or degenerate auxiliary parts); (ii) substituting u = 1 + a² + b² + c² + d² for a positive unknown is degree-preserving only if u occurs linearly everywhere, and none of the 19 unknowns of Lemma 1.1 does.

## 2. The decidable side of H_2

By BilinearUsesAndIsotopes Lemma 1.6, an instance of H_2 is a finite disjunction of problems in s ≤ 4 free integer coordinates, with exact rank e ≤ 2.

**Theorem 4 (map of H_2).**
(a) e ≤ 1: decidable (congruences, or one quadratic equation: Siegel / Grunewald–Segal, QUOTED).
(b) e = 2 and the linear parts of the four arguments, restricted to the solution lattice of the linear system, have rank ≤ 3: decidable. This covers the shapes l_1l_2 = l_3, l_1l_4 = l_5 (common factor), and l_1² = l_3, l_4l_5 = l_6 (one square), and any linear dependence among the four arguments. *Reason:* s ≤ 3, so the solution set is the intersection of two quadrics in A³: a curve whose components have genus ≤ 1 (or a plane piece where both vanish, handled linearly). Integral points on curves of genus 0 and 1 are decidable (genus 0 classical; genus 1 Baker–Coates; QUOTED, not re-read). PROVED-informal given these.
(c) e = 2, s = 4. Then p, q, r, t are independent coordinates in a lattice coset and the instance reads pq = l_1(p, q, r, t), rt = l_2(p, q, r, t), l_i rational affine. **Decidable if l_1 involves at most one of r, t, or l_2 involves at most one of p, q.** PROVED-informal (proof below).
(d) Residual: l_1 involves both r and t, and l_2 involves both p and q. Every such instance is equivalent to the cubic surface problem

 (★) PQT = γT² + δT + uP + vQ + d, γuv ≠ 0, (P, Q, T) ≡ (P_0, Q_0, T_0) (mod m),

and, for T = τ ≠ 0, to: **E(τ) := γτ³ + δτ² + dτ + uv has a factorisation XY with X ≡ −v and Y ≡ −u (mod τ)** (plus the congruences mod m on (X + v)/τ, (Y + u)/τ, τ). **OPEN.**

*Proof of (c).* If l_1 involves neither r nor t: (p − β)(q − α) = const. A nonzero constant gives finitely many (p, q), each leaving an H_1 instance in (r, t). Zero gives a line p = β or q = α, on which the second equation is linear in a free coordinate or an H_1 instance; all with congruences. If l_1 involves r but not t, write l_1 = ar + αp + βq + δ_1, a ≠ 0; then r = (pq − αp − βq − δ_1)/a (a congruence on (p, q)), and substituting into rt = l_2 gives a cubic in (p, q, t) with monomials pqt, pt, qt, pq and linear terms (no t² term, since l_1 has no t). Shifting p, q, t by rationals removes pt, qt, pq (use (p − c_1)(q − c_2)(t − c_3) = pqt − c_3pq − c_2pt − c_1qt + …), leaving, after clearing denominators,

 PQT = λ_1P + λ_2Q + λ_3T + λ_0 on a lattice coset.

*Size argument.* Let |T| be the largest of |P|, |Q|, |T| (the other cases are symmetric). If T = 0 all vanish. Otherwise |PQ| ≤ K + |λ_0| with K = |λ_1| + |λ_2| + |λ_3|. So P = 0, or Q = 0, or (P, Q) lies in a finite explicit set. On each piece the equation is linear in the remaining variable(s): decidable with the congruences. The case "l_2 involves at most one of p, q" is symmetric. □

*Proof of the normal form (d).* Shift p, q, r, t by rationals to remove the p, q terms from l_1 and the r, t terms from l_2: PQ = aR + γT + δ', RT = λ_pP + λ_qQ + λ_0', all four coefficients nonzero. Put R' = aR + γT + δ' (invertible change since a ≠ 0). Then R = (R' − γT − δ')/a and the second equation becomes R'T = γT² + δ'T + aλ_pP + aλ_qQ + aλ_0', with R' = PQ. This is (★) after clearing denominators, with u = aλ_p, v = aλ_q. For τ ≠ 0, put X = τP − v, Y = τQ − u: XY = τ(τPQ − uP − vQ) + uv = τ(γτ² + δτ + d) + uv = E(τ); conversely X ≡ −v, Y ≡ −u (mod τ) give integers P, Q satisfying (★). τ = 0 is the line uP + vQ + d = 0. □

**Remarks on (d).**
- Without congruences every instance of (★) is solvable (T = 1 gives (P − v)(Q − u) = γ + δ + d + uv), and P = 0 solves it when |v| = 1. The difficulty lives entirely in the congruence conditions inherited from Lemma 1.6, which can exclude T = ±1 and P, Q ∈ {0, ±1}.
- The problem "pq = r + 1, rt = p + q + 1" sometimes proposed as a test case is decidable by (c): l_1 = r + 1 involves only r (indeed T = 0, Q = −P − 1 solves it).
- A smallest member of the residual shape is γ = u = v = 1, δ = 0:

 F_n: PQT = T² + P + Q + n with P ≡ Q ≡ T ≡ 2 (mod 5)

 (the congruence excludes 0 and ±1 for all three unknowns). We do not know an algorithm deciding F_n uniformly in n, nor a proof that all locally solvable n are solvable. We have not ruled out that elementary parametric families settle this particular family; it is offered as a test case, not as a theorem.

**Why the standard methods do not apply to (★).**
1. *Single quadric* (Siegel, Grunewald–Segal): two equations, not one.
2. *Curves* (Siegel, Baker–Coates): the solution set is a surface.
3. *Bounded real points* (the compactness argument of BilinearUsesAndIsotopes Theorem 1.8(b); obstruction at infinity, Jahnel–Schindler Theorem 2.6): the slice T = τ is a hyperbola with real points going to infinity, so no compactness or obstruction at infinity.
4. *Vieta descent* (Markoff-type surfaces): (★) is linear in P and in Q; only T enters quadratically, so the group generated by Vieta involutions is Z/2 and gives no finite fundamental domain.
5. *Fibrations*: fixing T = τ gives the hyperbola XY = E(τ), finite unless E(τ) = 0; fixing P = π ≠ 0 gives (πT − v) | γv² + δvπ + uπ³ + dπ² after multiplying by π², finite unless that vanishes. The finitely many exceptional fibres are checkable lines; the generic fibres are finite. No fibration has infinitely many points on a generic fibre, so no section argument.
6. *Local-global*: the projective closure of the quadric-pair form is a del Pezzo surface of degree 4, the boundary is a hyperplane section (a cycle of four lines), so U is an affine log K3 surface. For such surfaces the integral Hasse principle fails in general and the Brauer–Manin obstruction is not the only one (Harpaz; Jahnel–Schindler; cited in Lyczak's introduction, re-read). Computing local conditions and the Brauer group does not decide solvability.
7. *Divisors in residue classes*: for each τ the condition is finite, and since |τ| is about |E(τ)/γ|^{1/3} it sits at the boundary of Lenstra's theorem on divisors in residue classes (at most a bounded number of divisors in a class modulo s ≥ n^{1/3}; QUOTED, not re-read). The obstacle is the unbounded quantifier over τ, not the per-τ search.

## 3. Topological translation

**Theorem 5 (4-cells for S²).** C_c ≡_m Q_c for every c. Hence m*(C) = m*(Q), and
 2 ≤ m*(C) ≤ 54 (CONDITIONAL on (S)); ≤ 112 (CONDITIONAL on (J)); ≤ 68 (with the quoted sign reduction).
C_1 is decidable; C_2 contains H_2, whose residual is (★).

*Proof.* Q_c ≤ C_c: homogenise each q_j(1, x) with x_0, let S_j be the integral symmetric matrix of 2q_j, and attach one 4-cell per equation to ∨_{i=0}^N S²_i along Σ_i (S_j)_{ii} η_i + Σ_{i<k} (S_j)_{ik} [ι_i, ι_k]; extension of the identity of S²_0 is equivalent to a class z with z_0 = 1 and z^T S_j z = 0 for all j (folder LocalExtensionUniversality, §3; QUOTED from the repository, re-read). No gate expansion is needed: any integral quadratic equation is one cell. C_c ≤ Q_c: after the linear extension problem over the 3-skeleton, the obstruction lies in H⁴(X, A; Z) = Z^c/L and is a quadratic function o(v) of the free coordinates v of the torsor of primary extensions (finitely many torsion choices); o(v) ∈ L is the system o(v) = Mt, which is c quadratic equations in (v, t) (folder ManinThresholdCompanions, OneTopCell.md, item 4 and Step 2; folder ManifoldExtensionCutoffs, proof of Theorem 4; QUOTED, re-read). □

*Cross-check with the gate encoding* (folder EntireFunctionsHilbertTenth, §3). There every Add and every Mul gate is one equation and one 4-cell, z_0 = ±1, and each equation piece is a connected sum of copies of ±(S² × S²). That encoding pays one cell per addition, which the quadric count does not: an equation piece may carry any integral quadratic form (repeat terms for coefficients, use the z_0-sphere for linear and constant terms), so the same construction realises any k-equation quadratic system with k pieces. The counts agree: cells = quadratic equations, and additions are free.

**Theorem 6 (top cells for CP²).** Extension into CP² over pairs of dimension 6 with s relative 6-cells is equivalent to systems of s integer equations of degree ≤ 3 (OneTopCell.md, Step 2 with s cells; QUOTED). It is undecidable for s ≥ **40**, CONDITIONAL on (S). For s = 1 it is the classical open problem of single cubic equations.

*Count.* Start from the 54 equations of Theorem 2(a). In a cubic system a positivity condition u = 1 + a² + b² + c² + d² can be substituted for u whenever every monomial containing u has at most one further variable factor and u never occurs squared. This holds for 13 of the 19 unknowns: μ, α, Δ, i, j, o, k, w, r, s, D_0, ℓ, η (each occurs only in monomials u·(one variable) or linearly; no two of them occur in one monomial). It fails for c, λ, ε, F, L, φ (each occurs squared, directly or through Q, b or C). Also K_p = A(J_AC − D) can be inlined into (8.24b), giving the cubic term 4J_AC·A·(J_AC − D). So 54 − 13 − 1 = 40. **PROVED-informal given (S).**

## 4. Exchange rates

Products (H) and quadratic equations (Q) per gadget. "Free" means 0.

| gadget | products | quadrics | status |
|---|---|---|---|
| linear equation, constant multiple | 0 | 0 (Lemma 0.1) | PROVED |
| z = xy, z = x² | 1 | 1 (0 if z only used linearly, Lemma 0.3) | PROVED |
| x^k, k fixed | length of an addition chain for k | same | PROVED |
| quadratic constraint, quadratic part of rank r | ⌈r/2⌉ to r (≥ 2 if rank 2 anisotropic) | 1 | PROVED |
| u ≠ 0 | 1 (Lemma 0.6) | 1 | PROVED |
| u ≥ 0 (or u ≥ v) | 3 (Lemma 0.5); lower bound 2 | 1 | PROVED; exact cost OPEN |
| a divides b; a ≡ b mod c (variable modulus) | 1 | 1 | PROVED |
| u is a square | 1 | 1 | PROVED |
| Pell X² − (A² − 1)Y² = 1, A variable | 3 (J = AY, X·X, (J − Y)(J + Y)) | 2 | PROVED, locally optimal |
| Pell X² − dY² = 1, d variable | 3 (Y·Y, d·Y², X·X) | 2 | PROVED |
| Pell X² − dY² = 1, d constant nonsquare | 2 | 1 | PROVED, optimal by Lemma 0.4 |
| Sun's digit-coding block (8.10)–(8.17) with its 8 positivity conditions | 25 + 24 = 49 | 17 + 8 = 25 | from §1.3 |
| Sun's Lucas block (8.18)–(8.21) with its 5 positivity conditions | 13 + 15 = 28 | 10 + 5 = 15 | from §1.3 |
| Sun's size, power and extraction block (8.22)–(8.25) with its 6 | 12 + 18 = 30 | 8 + 6 = 14 | from §1.3 |
| whole universal system (S) | 107 | 54 | CONDITIONAL on (S) |

The block split of the 19 positivity conditions: c, D_0, ℓ, μ, α, Δ, λ, ε (8); φ, F, i, j, o (5); k, w, r, L, η, s (6). The cost of a stand-alone exponential relation or binomial coefficient was not taken from a source and is not tabulated.

## 5. What remains

- The gap 2 ≤ m*(H) ≤ 107, 2 ≤ m*(Q) = m*(C) ≤ 54. Nothing between H_1 and the universal system is known to be undecidable; H_5 and H_7 contain sums of three cubes and integer points on plane quartics (BilinearUsesAndIsotopes, Theorem 1.7(c)).
- The residual (★) of H_2 (OPEN).
- The exact cost τ_+ ∈ {2, 3} of a positivity condition. τ_+ = 2 would lower Theorem 1(a) to 88.
- A universal construction tuned for few products: in (S), 57 of the 107 products are positivity; a universal system over Z needing fewer sign conditions would help most.

## 6. Sources

- Z.-W. Sun, arXiv:2609.01594v3, §8 (equations re-read; proof not audited).
- A. Mishchenko, A. Treier, J. Phys. Conf. Ser. 1050 (2018) 012054, §4 (equations re-read).
- J. P. Jones, J. Symbolic Logic 47 (1982) (not obtained; cited through the previous item).
- J. Jahnel, D. Schindler, *On integral points on degree four del Pezzo surfaces*, Israel J. Math. 222 (2017), arXiv:1602.03118 (abstract, §1, Theorem 2.6 re-read).
- J. Lyczak, *Order 5 Brauer–Manin obstructions to the integral Hasse principle on log K3 surfaces*, arXiv:2005.14013 (introduction re-read; it reports that the Brauer–Manin obstruction is not the only one for log K3 surfaces, citing Harpaz and Jahnel–Schindler).
- Siegel; Grunewald–Segal (Math. Proc. Camb. Phil. Soc. 89 (1981)); Baker–Coates; Lenstra (*Divisors in residue classes*, Math. Comp. 42 (1984)); Gauss–Legendre three-square theorem: QUOTED, not re-read.
- Repository folders: BilinearUsesAndIsotopes, BilinearArithmeticAndTopology, EntireFunctionsHilbertTenth, LocalExtensionUniversality, ManinThresholdCompanions, ManifoldExtensionCutoffs.
