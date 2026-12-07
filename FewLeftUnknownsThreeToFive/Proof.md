# Part I. r = 5 from inside the Sun–Xie architecture

Informal proofs, not independently audited. Source checked: Sun–Xie, Hexagon 2612.00568v1, full text extraction plus pdf pp. 13 and 43 for the garbled formulas. Notation as in FewLeftUnknownsPinning (left / right unknowns, PolyLin, Pell frame Cor. 3.3). Sun–Xie notation: Δ = A(a)² − 1, slow pair (R,H) = (T_s, D_s), fast trace T' = 1 + N(T0 − 1), N = 1 + 4(4A_* + 2)𝒰²(2v+1)², 𝒰 = 24QB∏M_ν, A_* = (H − H_*(a))B² − 16E²H^{2(κ−J)}, E = XΣV_iB_i − ξB.

**Headline.** BLIN_5 is not reached. The four natural merges fail, and they fail for one precise reason: a single fast trace can carry, in recoverable form, only one of the two free integers {residual E, sign parameter q}. Lemma N2 makes this a theorem for every trace law that is Möbius in E. Along the way: (d) is confirmed (the slow data are even in (Y,U), so Cor. 3.3 applies), and the fast Lucas pair can be put on a consecutive pair (X,d) whose base is a free quotient. That gives a root-free, certificate-free BLIN_6 and a sharper exchange rate: a variable-base Lucas pair costs 2 left unknowns, base included.

Dependence on Sun–Xie: every encoding below is CONDITIONAL on Sun–Xie Proposition 9.3 (its five-integer branch), and through it on Lemmas 9.4, 9.5, 9.7, 9.8, 9.9, Theorem 4.1 / Lemma 6.1–6.6 (window and compiler), Corollary 9.1 / Proposition 9.2 (two-scale sieve), and Proposition 8.1 → Lemma 8.1 (Cao–Huang arithmetic purity, quoted there). Lemma 3.1 / 9.1 / 9.2 (the polynomial certificate t) are **not** needed in BLIN.

---

## R1. Audit item (d): h enters only through (R,H), evenly. PROVED-informal (from the paper text)

**Claim.** In the five-integer construction of Prop. 9.3, every slow datum (all supports, ports, B, B_i, V_i, Z = ΣV_iB_i, 𝒰, A_*, H_*-test, the mixed-support inverses I_K, the guard ordinates of Lemma 9.8) is a polynomial in a and in the coordinates of (Y + U√Δ)^C = R + H√Δ or of (Y + U√Δ)^{C/2}. Here U = V(a)h, C ≡ 0 mod 4. Hence every slow datum is a form of even degree (C or C/2) in (Y,U), and h occurs only through U, subject to the sign-invariant divisibility V(a) | U.

*Evidence in the text.* Lemma 9.4 defines U = V(a)h, Y² = 1 + ΔU², (Y+U√Δ)^C = R + H√Δ with C even, and states that H, R are integer polynomials in a, h, Y. Lemma 9.8 is the only place that uses a different power: "Because 4 | C, the unit Z^{C/2} has integer-polynomial coordinates in the parameters and the existing slow root", where Z = Y + U√Δ. In Lemma 9.9, "Only raw supports occur in 𝒰". The fast side (X, W, E, ξ, v) never uses Y or U except through these. The coordinates of (Y+U√Δ)^k are homogeneous of degree k in (Y,U). For k = C and k = C/2, both even, they are invariant under (Y,U) ↦ (−Y,−U).

*Consequence.* Cor. 3.3 (Pell frame, A_0 = A(a) ≥ 3) applies to Variants 2 and 3 of Pinning §4. The gap flagged in Pinning §8 is closed. The count stays 6.

---

## R2. The fast pair on a consecutive Lucas pair: the base is free. PROVED-informal

**Lemma R2.1 (free trace).** Let X, d ∈ Z with X² + d² ≠ 1 and 2Xd | X² + d² − 1. Put T = (X² + d² − 1)/(2Xd) and w = TX − d. Then w² − (T² − 1)X² = 1. If |T| ≥ 2, then X = u_n(2T) for some n ∈ Z, w = ±v_n(2T)/2, and d ∈ {u_{n−1}(2T), u_{n+1}(2T)}. Conversely, for every T and n with u_n(2T)u_{n−1}(2T) ≠ 0, (X,d) = (u_n(2T), u_{n−1}(2T)) satisfies the hypothesis with this T.

*Proof.* w² − (T²−1)X² = T²X² − 2TXd + d² − T²X² + X² = X² − 2TXd + d² = 1. Then (4T² − 4)X² + 4 = (2w)², and Sun–Xie Lemma 2.1 (= Sun 2021, Lemma 4.3) gives X = u_n(2T). The Pell equation then forces w = ±v_n(2T)/2. Finally d = TX − w, and Tu_n − v_n/2 = u_{n−1}, Tu_n + v_n/2 = u_{n+1}. Conversely, Cassini for Lucas sequences with Q = 1 gives u_n² − 2Tu_nu_{n−1} + u_{n−1}² = u_n² − u_{n+1}u_{n−1} = 1. ∎

(This is Matiyasevich's x² − Axy + y² = 1, read in BLIN currency. The divisibility 2Xd | X² + d² − 1 is free in BLIN, so the base costs nothing. In HTP the base must be a polynomial in other unknowns.)

**Corollary R2.2 (root-free BLIN_6).** CONDITIONAL on Sun–Xie Prop. 9.3. Take the Pell frame (Y,U) with Δ = A(a)² − 1 and left unknowns X, d, E, v, six in all. Impose:
- V(a) | U;
- T' := (X² + d² − 1)/(2Xd), a quotient (right unknown τ with 2Xd·τ = X² + d² − 1);
- the polynomial equation F0·T' = F0 + N(F0T0(E) − F0), with T0 the programmed trace (4.11) as a rational function of (a,H,R,E) cleared by F0(a);
- B | XZ − E (this replaces ξ);
- every side test of Prop. 9.3, with W/F0 replaced by the quotient-polynomial w = T'X − d;
- Q | X − γ, X odd, N | X² + 1.

Then the instance has a solution iff a ∈ A. No certificate t and no root W are needed.

*Check of the degenerate case.* If Xd = 0, then X² + d² = 1. X odd excludes X = 0, and Q | X − γ with γ = 1 + Q/2, Q ≥ 8, excludes X = ±1. |T'| ≥ 2 holds because T' ≡ A mod B with B > A + 1 > 0. Evenness in (Y,U) is R1. All other quantities are polynomials in left unknowns or integral quotients of them, and integral quotients can be used polynomially in PolyLin through monomial chains D·ω_k = P·ω_{k−1}. Reverse and forward directions are those of Prop. 9.3 verbatim, since the fast data (X, w, T') coincide.

**Exchange rate (sharpens Pinning §6).** "Lucas pair, variable base": **2, and the base is a free quotient.** Pinning counted 2 with the base polynomial in other coordinates.

Side remark for r = 3: by Lemma 1.1, BLIN_3 ⊇ {∃T ∃n: PolyLin conditions on (T, u_n(2T), u_{n−1}(2T)), T read as a quotient}. This is a two-parameter (base and index) exponential family with free divisibility. It is consistent with Lemma 2.1. On a line X = c with |c| ≥ 2, the solutions of 2Xd | X² + d² − 1 are finite: d | c² − 1 ≠ 0. On X = ±1 they form the full class d ≡ 0 mod 2, which is periodic. Lines d = c behave the same way. I did not check general lines.

---

## R3. No-go lemmas for the merges. PROVED-informal

Throughout, the slow data are fixed integers, c(E) := 4(4A_*(E) + 2)𝒰² with A_*(E) = h0 − h1E², and h1 = 16H^{2(κ−J)} ≠ 0. Note c(E) ≠ 0 for every integer E, since 4A_* + 2 ≡ 2 mod 4. The sign gadget is N(E,q) = 1 + c(E)q² together with N | X² + 1, and X ≡ n mod N requires T' ≡ 1 mod N.

**Lemma N1 (the divisor test certifies exactly one sign).** Let M be an integer with M ≡ 1 mod 4. If M | r² + 1 for some integer r, then M > 0. Conversely, every M > 0 whose prime divisors are all ≡ 1 mod 4 passes for suitable r. Hence, for N = 1 + c(E)Q with Q any integer, the test N | X² + 1 certifies (4A_* + 2)Q ≥ 0 and nothing more. It gives A_* ≥ 0 only together with an independent certificate of Q ≥ 1.

*Proof.* If M < 0, then |M| ≡ 3 mod 4 has a prime factor p ≡ 3 mod 4, and p ∤ r² + 1. M = 0 is impossible because M is odd. The converse is CRT. With N ≡ 1 mod 8 (𝒰 is even): N > 0 ⟺ c(E)Q > −1 ⟺ (4A_* + 2)Q ≥ 0. ∎

*Use.* This kills merge (a) in the form "q becomes a quotient of the other left unknowns". Sun–Xie's q² supplies the positivity Q ≥ 1 for free because q is a left unknown. A quotient Q has no sign, and a second divisor test N_Q = 4Q − 3 | X² + 1 needs T' ≡ 1 mod N·N_Q. That makes the trace law quadratic in Q (a root again), or else forces N_Q to divide a fixed number (no freedom left for Lemma 8.1). LOG #5–6.

**Lemma N2 (one trace, one free integer: the Möbius no-go).** Let a, b, c', e ∈ Z[q] be polynomials whose coefficients may depend on the slow data but not on E, with bc' − ae ≢ 0, so that E is a rational function of (T', q). Consider the trace law T' = (a(q) + b(q)E)/(c'(q) + e(q)E). Then:
(i) for each integer E0, the set S(E0) = {q ∈ Z : T' ∈ Z and N(E0,q) | T' − 1} is finite unless 1 + c(E0)q² divides F_{E0}(q) := (a − c')(q) + (b − e)(q)E0 in Q[q];
(ii) the divisibility in (i) holds for at most D_0 values of E0, where D_0 depends only on the degrees of a, b, c', e.

So for all but D_0 residual values, only finitely many sign parameters q are compatible with the trace law. The freedom that Lemma 8.1 (Cao–Huang) needs is lost, and what remains is prime-factor control on finitely many explicit numbers.

*Proof.* (i) If T' ∈ Z and N | T' − 1, then N(q) | (T' − 1)(c' + eE0) = F_{E0}(q). Division by the non-monic 1 + c0q² (c0 = c(E0) ≠ 0) gives c0^k F_{E0} = (1 + c0q²)G + (α + βq) with G ∈ Z[q] and α, β ∈ Z. So N(q) | α + βq. For |q| large, |α + βq| < 1 + |c0|q², so if S(E0) is infinite then α + βq = 0 for infinitely many q, hence α = β = 0.
(ii) Put p = a − c' and r = b − e, and split p(q) = p_e(q²) + q·p_o(q²), and similarly r. Modulo q² + 1/c(E), divisibility means p_e(t) + E·r_e(t) = 0 and p_o(t) + E·r_o(t) = 0, with t = t(E) = −1/c(E). After clearing the denominator (4(4h0 + 2 − 4h1E²)𝒰²)^{deg}, each condition is a polynomial in E of degree ≤ D_0. If it vanishes at more than D_0 integers it vanishes identically. t(E) is even in E, so the even and odd parts vanish separately: p_e(t(E)) ≡ 0 and E·r_e(t(E)) ≡ 0. Since t(E) takes infinitely many values (h1 ≠ 0), p_e = r_e = 0 as polynomials, and likewise p_o = r_o = 0. Then a = c' and b = e, so bc' − ae = bc' − c'b = 0, a contradiction. ∎

*Scope and use.* This is the precise form of "the residual cannot be read off the trace while the trace also serves the sign gadget". Sun–Xie's own law T' = 1 + N(E,q)(T0(E) − 1) is cubic in E, so with q left, E is a root of a cubic. Lemma N2 shows that no degree-one-in-E replacement, with coefficients allowed to depend on q and the slow data, can keep the q-freedom. It covers merge (b) and merge (a) with E left. It does not cover laws of degree ≥ 2 in E. Those make E an integer root of a polynomial with left-unknown coefficients, which costs a coordinate by the same mechanism as Cor. 2.2. I did not prove a general lemma for that case; it is the residual gap.

**Lemma N3 (sign parameter cannot be fast).** Suppose N | T' − 1, |T'| ≥ 2, (X,d) = (u_n, u_{n−1})(2T'), and N = 1 + cQ with |c| ≥ 8 and Q = d²k for some integer k ≠ 0. Then |n − 1| ≤ 1. The same holds with X² in place of d².
*Proof.* |N| ≤ |T' − 1| ≤ |T'| + 1. If |n − 1| ≥ 2, then |d| ≥ |u_2(2T')| = 2|T'|, so |N| ≥ 8·4T'² − 1 > |T'| + 1. ∎ Since n lies in a class modulo P ≫ 1, the sign parameter cannot be taken from the fast pair. LOG #7.

**Merge (c)** (slow pair → Pell frame) is already Variant 3. The slow role then costs 2 with the anchor included. A free-base slow pair (R2.1) costs 2 + anchor 1, which is worse. No slack. **Sharing a coordinate** between the slow and fast pairs (d = U or d = H) forces n − 1 = 2 and T' = U/2, which kills the fast freedom. KILLED.

---

## R4. Sign merged into the slow frame: BLIN_5 conditional on a prime-factor hypothesis. CONDITIONAL

Replace q² by the slow halftrace R. By Lemma 9.4, R > 0 on every integral trajectory, so R ≥ 1 with no square and no extra coordinate. Left unknowns: Y, U (Pell frame), X, d (R2), E. That is five. Put N := 1 + 4(4A_* + 2)𝒰²R and keep T' = 1 + N(T0 − 1) as a polynomial equation in left unknowns (with T' the quotient of R2.1), together with N | X² + 1.
- *Reverse* (PROVED-informal, given Prop. 9.3): N ≡ 1 mod 8, so by N1 N > 0, so (4A_* + 2)R ≥ 0, so A_* ≥ 0 because R ≥ 1. From there Lemma 9.9's reverse argument runs unchanged.
- *Forward* needs **Hypothesis (H_R):** for every input a, source solution, chart and gauge, some admissible slow scale s, with its true row tuple and residual E0(s), makes N(s) = 1 + 4(4A_*(s) + 2)𝒰(s)²R(s) free of prime factors ≡ 3 mod 4 and coprime to the fast period P(s).

Status: BLIN_5 CONDITIONAL on Sun–Xie Prop. 9.3 + (H_R). (H_R) is a Landau-type statement about an explicit exponentially growing sequence. Heuristically it is true: sums of two squares have density ≍ (log x)^{−1/2}, and the admissible s have positive lower relative density, so the expected count diverges like Σ s^{−1/2}. It is unproved, and I see no route to a proof. It is the same obstruction as Pinning's killed "q = Y, U, X", made cleaner: positivity now comes from R, so N need only be a sum of two squares, not one with a square multiplier. Note that Cao–Huang is not used in this variant.

---

## Top finding

In BLIN the Sun–Xie budget is slow 2 (Pell frame, anchor included, evenness now verified) + fast 2 (consecutive pair, base free) + residual 1 + sign 1 = 6. The merge that 5 needs is exactly "residual and sign on one trace". It is blocked because the divisor test certifies only one sign (N1) and a Möbius trace law cannot carry both free integers (N2). The cheapest way past it is a prime-factor hypothesis on a slow sequence (R4), not a new lemma inside the architecture. A proof of r = 5 therefore has to change the sign gadget (a certificate of A_* ≥ 0 with zero free parameters) or abandon window + residual. Pure re-encoding of Sun–Xie cannot get there.


# Part II. Non-HTP sources, fixed-base exponential, free divisibility

Informal proofs, not independently audited. Notation as in [FewLeftUnknownsPinning/Proof.md](../FewLeftUnknownsPinning/Proof.md) (cited as "P"): BLIN_r, PolyLin_n, Lemma 2.1 (line periodicity), Cor 3.3 (Pell frame), §6 exchange table.
Pell shape of rank m: ∃(Y,U) with Y² − ΔU² = 1 (Δ fixed, non-square) ∃z ∈ Z^m: Σ(Y,U,z), Σ a PolyLin system (with even data it reduces to BLIN_{m+2}, P Cor 3.3). The r=3 target is m=1, the r=4 target is m=2.
Write ε for the fundamental norm-1 unit of Z[√Δ], L = Q(√Δ), σ the conjugation. The Pell points are ±ε^s, s ∈ Z, and T_s + D_s√Δ = ε^s.


---

## R1. Literature map: existential theories with exponentiation and divisibility (Prior art, with BLIN prices)

| structure / result | status in literature | route | BLIN price |
|---|---|---|---|
| (N,+,2^x) full FO (Semenov 1979/80; Cherlin–Point) | decidable | almost-periodic QE | no source of undecidability |
| ∃(Z,+,2^x,<,V_p) (Chistikov–Mansutti–Starchak, ICALP 2024) | NP-complete | QE | no source |
| ∃(N,+,\|) (Lipshitz 1978, Bel'tyukov 1976) | decidable | — | = P Lemma 1.2 fragment |
| ∃(N,1,+,\|,P_2), P_2(x) ⟺ x is a power of 2 | **OPEN** (Starchak thesis, §3.1: "it is not known whether the existential theory ... is decidable") | — | the unbounded-variable analogue of our Pell shapes; even this is open |
| ∃(N,1,+,\|,P_2,≤) | undecidable (Starchak thesis Ex. 3.1.4, via Kosovskii's fixed-power-growth theorem) | defines \|x\| ≤ 2\|y\|, then multiplication, then HTP | order + HTP: ≥ 6 |
| ∃(N,1,+,x^y-graph) | undecidable (Starchak Ex. 3.1.3) | squaring from 2^{a+2} = 2^a·4 style identities, then HTP | ≥ 6 |
| Diophantine problem of (N_{>0};+,x·2^y,≤,1) (Rybalov, JGCC 18:1 (2026), answering Myasnikov–Ushakov–Won Problem 10.3) | undecidable | m\|n ⟺ 2^m−1 \| 2^n−1; order; ⌊log₂⌋; squaring from x\|y ∧ x+1\|y + size window; then HTP over N | ≥ 6 (order is the costly gadget in BLIN, P §6) |
| ∃(O_K,+,\|), K real quadratic (Lipshitz TAMS 241); all O_K with infinite units (Lipshitz PAMS 64); O_{K,S} with infinite S-units (Martínez-Ranero 2611.05687) | undecidable | x≠0; multiplication on the unit group; squaring by comparing sizes under divisibility; then HTP over O_K | ≥ 6; P §5 K-Lip confirmed |
| exponential Diophantine equations in 3 unknowns (Matiyasevich 1979; history note H10histe.pdf, ref. [22]) | undecidable | universal exp-Diophantine equation with variable-base exponentials, digits/masking | ≥ 3 + per variable-base exponential (base + Pell pair = 3) + anchor ≥ 7 (estimate; primary not reread) |
| register-machine exp-Diophantine (Jones–Matiyasevich 1984), singlefold (Matiyasevich 1974) | undecidable | masking r ⪯ s via parity of binomial coefficients, base b = 2^c | needs variable-base exponentials (b+1)^s: as above |

Nothing in this literature gives an undecidable fragment of PolyLin_3, or of the Pell shape with m ≤ 3, without passing through HTP with ≥ 5 unknowns. The closest analogue of the r=4 question in the literature (∃(N,1,+,|,P_2)) is itself open, with arbitrarily many power-of-2 variables and no multiplication.

## R2. No-go (meta): "define multiplication, then MRDP" routes (KILLED as a family)

**Observation.** Every undecidability proof in R1 except the exponential-Diophantine ones goes: define x·y (or x²) existentially from the structure's primitives, then invoke HTP. In BLIN, products of left unknowns are free (P §6), so the gadgets that define multiplication save nothing. The BLIN instance produced then has at least as many left unknowns as the HTP instance it starts from has nonlinear unknowns. With the best known HTP count over Z (Sun–Xie, 5) this is ≥ 6 = the known bound.
Status: an accounting remark, not a theorem: it applies to the proofs as written. It kills Rybalov, Lipshitz (both papers), Martínez-Ranero, Kosovskii/Starchak Def-completeness and Robinson 1949 as sources for r ≤ 5.

## R3. Robinson-style root-free multiplication (task (b)): KILLED, price 0 gain

Robinson (1949) defines multiplication in (N,S,|) via lcm(x,x+1) = x²+x. That needs the **universal** minimality clause of lcm.
- For **left** unknowns, gcd and lcm are already free in BLIN: g = gcd(a,b) ⟺ g|a ∧ g|b ∧ ∃u,v (right): au+bv = g; and m = lcm(a,b) ⟺ m·g = ab. So the definition costs 0 extra unknowns, but it produces products that were already free.
- For **right** unknowns, the existential part ("m is a common multiple of w and w+1") gives m ∈ w(w+1)Z only if w is a coefficient, i.e. left. With w right, for fixed left values solvability is local (Heger), and by P Lemma 2.1 no global condition such as m = w² can be imposed.
- Count in BLIN currency: a monomial of degree d in distinct unknowns needs d−1 of them left (chain w_1 = x_ix_j with x_j right, etc.). A square x² needs x left. This is P Lemma 1.1's accounting and gives nothing new.

## R4. Lemma (orbit sections are periodic outside a logarithmic window). PROVED-informal

**Lemma II.1.** Let Σ(Y,U,z) be a PolyLin system with z ∈ Z^m. For z ∈ Z^m put S(z) = {s ∈ Z : Σ(T_s, D_s, z) solvable} (and likewise for the coset −ε^s). Then:
(i) for each z, S(z) differs by a finite set F(z) from a periodic set P(z);
(ii) there are a proper Zariski-closed V ⊂ A^m and C > 0 (computable from Σ) such that for z ∈ Z^m ∖ V, F(z) ⊆ [−C log(2+|z|), C log(2+|z|)], and moreover either S(z) ⊆ that window or F(z) lies in the rank-drop set Ex(z), which is also inside the window.

*Proof.* Via t = Y + √Δ U, the coordinate ring Q[Y,U]/(Y²−ΔU²−1) embeds into L[t,t^{-1}], and the orbit is t = ε^s. Over the field L(z), the ring R = L(z)[t^{±1}] is a PID, and its units are the monomials c·t^k.
Let A(z,t), b(z,t) be Σ's data and ρ the rank of A over L(z,t).
*Generic exclusions.* Every Bezout identity below is an identity in L[z][t^{±1}] after multiplying by a nonzero q(z) ∈ L[z]. V is the union of the zero sets of these q, of the leading and trailing coefficients (in t) of every Laurent polynomial used below, and of their conjugates. Outside V all specialisations keep their t-degrees and their unit or nonunit status.
*Rank drop.* Ex(z) = {s : all ρ-minors vanish at (z, ε^s)}. Some ρ-minor M(z,t) is a nonzero Laurent polynomial whose extreme coefficients are polynomials in z, nonzero off V. By Cauchy's root bound both |t| and |t^{-1}| are at most poly(|z|) at a root (an algebraic integer c(z) ≠ 0 of L has |c| ≥ 1/|σc| ≥ 1/poly(|z|)). So Ex(z) ⊆ window. The same argument applies when ρ = 0, and when b is not in the generic column space (then S(z) lies in the root set of a nonzero (ρ+1)-minor).
*Main case.* For s ∉ Ex(z), Heger's criterion (P Lemma A.1, as in P Lemma 2.1) says: for every prime ℓ, min_i v_ℓ(M_i(ε^s)) ≤ min_l v_ℓ(H_l(ε^s)), with M_i the ρ-minors and H_l the ρ-minors of [A|b] through b. These are rational integers. Test this at a prime λ of O_L above ℓ.
In R write M_i = G·M_i' and H_l = H·H_l' with (M_i') = (H_l') = (1), and G = C·G_1, H = C·H_1 with G_1, H_1 coprime. The Bezout identities ΣaM_i' = E(z), Σa'H_l' = E'(z), aG_1 + bH_1 = R(z), cleared to O_L[z][t^{±1}], bound min_i v_λ(M_i'), min_l v_λ(H_l') and min(v_λ(G_1), v_λ(H_1)) at (z, ε^s) by K_λ(z) := v_λ(dEE'Rq(z)), where d is a fixed denominator. Note ε^s is a unit, so it never contributes valuation. Hence the criterion forces v_λ(G_1(z,ε^s)) ≤ 3K_λ(z) for every λ, and for λ with K_λ(z) = 0 it reads exactly v_λ(G_1(z,ε^s)) = 0.
- *G_1 a nonunit of R* (at least two monomials, t-exponents a < b). Then F_s := N_{L/Q}(d G_1(z,ε^s)) is a nonzero rational integer for s ∉ (root set ⊆ window), with |F_s| ≤ Π_λ Nλ^{3K_λ} ≤ |N(dEE'Rq(z))|³ = poly(|z|). But F_s = G_1(z,ε^s)·G_1^σ(z,ε^{-s}) is a Laurent polynomial in ε^s with extreme exponents ±(b−a) ≠ 0. Its extreme coefficient is g_b(z)·σ(g_a(z)) (and conjugate), which is nonzero off V and of absolute value ≥ 1/poly(|z|). So |F_s| ≥ ε^{(b−a)|s|}/poly(|z|) − poly(|z|)·ε^{(b−a−1)|s|}, which exceeds poly(|z|) once |s| > C log(2+|z|). So S(z) ⊆ window.
- *G_1 a unit.* For λ with K_λ(z) = 0 the criterion holds automatically, and for the finitely many λ with K_λ(z) > 0 it depends on v_λ of finitely many fixed Laurent polynomials at ε^s, truncated at 3K_λ+1. That depends only on ε^s mod λ^{3K_λ+1}, which is periodic in s. So S(z) ∖ Ex(z) is periodic.
For (i) with z ∈ V take the same argument with z fixed (over L instead of L(z)): the window bound may fail there, but finiteness of the exceptional part does not. ∎

Remarks. (1) For m = 1, V is finite. (2) The same holds with s fixed and z on a line (P Lemma 2.1), where the finite part is |z| ≤ poly(ε^{|s|}). So for m = 1 every "exceptional" (non-periodic) point satisfies |s| ≲ log|z| and log|z| ≲ |s|: it lies in the **exponential band** log|z| ≍ |s|.

## R5. Theorem (index invisibility in the r = 3 Pell shape). PROVED-informal

**Theorem II.2.** Let Σ(Y,U,z) be PolyLin (m = 1). There are C and z_0 such that for |z| > z_0: if s ∈ S(z) and |s| > C log|z|, then s + p(z)Z ⊆ S(z) for some p(z) ≥ 1.
Consequently, no Pell-shape system with m = 1 defines (even up to finitely many z) the graph s = z, any graph s = f(z) with |f(z)|/log|z| → ∞, or any relation that pins s to a finite set containing elements beyond the log window. **The exponent of the orbit is visible to one free integer only (I) as a residue s mod p(z) (the "discrete-log channel": conditions ε^s ≡ g(z) mod f(z) in O_L), or (II) inside the band |s| ≤ C log|z| (z at least exponential in s, i.e. a "value channel").**
*Proof.* Lemma II.1 with m = 1 (V finite): such an s lies outside the window, hence outside F(z), hence in the periodic set P(z). ∎

Price. Reading the exponent s as an integer coordinate (needed by any exponential-Diophantine representation E(s, w, α^s) = 0) costs ≥ 2 left unknowns beyond the Pell pair (z itself and at least one auxiliary), so ≥ 4 in total. The classical MRDP index link (second Pell point (u,v) with y²|v; variable base b ≡ 1 mod 4y, b ≡ a mod u, with its Pell pair; k ≡ t mod 4y; 0 ≤ k ≤ y) costs 2 + 2 + 3 + 1 + order (≥ 1) = **9**.
KILLS the family "r = 3 via an exponential-Diophantine equation in the visible exponent". This sharpens P §7 (r = 3): all complexity must come from channel (I) or (II).

## R6. Structure of the r = 4 Pell shape (m = 2). PROVED-informal structure; r = 4 OPEN

**Proposition II.3.** Let Σ(Y,U,z_1,z_2) be PolyLin. Suppose an encoding pins the exponent to the first free integer (every solution has s = z_1, for infinitely many s). Then all but finitely many of these solutions have either
(a) |z_2| ≥ e^{c|s|} (the auxiliary integer is in the exponential band), or
(b) (z_1,z_2) on an exceptional curve. By Siegel's theorem, the components of V with infinitely many integer points are genus 0 with ≤ 2 places at infinity: either polynomially parametrised (then restricting Σ gives an m = 1 Pell shape, and R5 forbids the pin), or Pell-type conics over a real quadratic order (then (z_1,z_2) is a second fixed-discriminant unit orbit, and the encoding has two fixed-base exponentials and no free integer).
*Proof.* Off V, Lemma II.1(ii) forces |s| ≤ C log(2+|z_1|+|z_2|). With s = z_1 this gives |z_2| ≥ e^{c|s|} for large s. On V use Siegel (integral points on affine curves: infinitely many only for genus 0 with ≤ 2 places at infinity; two rational places or imaginary-quadratic places give finitely many). ∎

Reading. This matches the MRDP architecture: its index link uses a variable base b ≡ 1 mod 4y, which is in the band (b ≥ 4y ≈ ε^s). But in BLIN that base needs its own Pell pair (2 more left unknowns, and its Δ = b²−1 is not fixed, so it cannot serve as frame). So **at r = 4 a visible exponent is possible only through a band variable, and the only known band mechanism costs ≥ 3 more left unknowns than r = 4 has.** No proof that it is impossible: r = 4 OPEN. A genuinely new r = 4 encoding must use the discrete-log channel (I) or a band coupling not of MRDP type.

## R7. Register-machine / Fractran encodings (task (c)). KILLED as a route (no impossibility proof)

- Conway's generalized-Collatz undecidability needs piecewise-linear branching on residues. The Pell orbit is the iteration of **one** fixed linear map on Z² (matrix [[A_0,Δ],[1,A_0]]), with no branching. Branching would have to come from z_1, z_2, which are two integers fixed once and for all.
- Checking an unbounded run needs a bounded universal quantifier ∀j < s. Existential encodings (DPR, Jones–Matiyasevich) replace it with digit and masking arithmetic in a base b = 2^c, i.e. binomial coefficients (b+1)^s. Those are variable-base exponentials, each priced as in R1 (≥ 3 left unknowns each), and in the band by R6.
- The "divisor-lattice memory" of D_s (strong divisibility, D_d | D_s ⟺ d | s, primitive prime divisors) is only addressable by a second orbit value D_d (2 more left unknowns, R6(b)) or through channel (I).
Verdict: no encoding found at r ≤ 5. The JM architecture costs ≥ 7.

## R8. Exchange rates added to P §6

| gadget | BLIN cost | note |
|---|---|---|
| visible exponent of fixed-base orbit (z = s) | ≥ 2 beyond the Pell pair (R5); MRDP realisation 9 total | the auxiliary must be a band variable (R6) |
| exponent modulo a chosen modulus, fixed base | 0 beyond what channel (I) gives: s mod ord_{f(z)}(ε), not freely chosen | discrete-log channel |
| variable-base Pell triple (a, X, Y), exponent visible mod (a−1) via Y ≡ n mod (a−1) | 3, plus anchor 1 (Δ = a²−1 not fixed, so no Pell frame) = 4 | leaves one free integer at r = 5; OPEN whether useful |
| gcd/lcm of left unknowns (Robinson) | 0 | already free |
| order x ≤ y (needed by Rybalov, Kosovskii) | 1–2 (P §6 sign) | the decisive price of all R1 routes |
| multiplication-defining gadgets of R1 | save 0 | R2 |

## Summary

- **Top finding (PROVED-informal, R4–R6):** in the Pell shapes (fixed-Δ orbit plus m free integers, free divisibility), the exponent s couples to the free integers through exactly two channels: residues s mod p(z) (discrete-log) and an exponential band |s| ≲ log|z|. Off a proper Zariski-closed set the orbit sections are periodic outside a logarithmic window. Consequences:
  - r = 3 Pell shape: the exponent can never be read as an integer (Theorem II.2), so every r = 3 encoding through an exponential-Diophantine equation is dead.
  - r = 4 Pell shape: reading s forces the second integer into the band or onto a Siegel exceptional curve (Pell-type, giving two orbits and no free integer). This is exactly where MRDP's variable base lives, and in BLIN it costs 3 more left unknowns than are available.
- **Literature (R1):** no undecidable fragment of PolyLin_3 or PolyLin_4+Pell exists in the literature. Every known undecidability for (+, |, exponential) structures (Rybalov 2026, Lipshitz, Martínez-Ranero 2026, Kosovskii/Starchak) defines multiplication and runs through HTP, so it gives ≥ 6 (R2). The unbounded-variable analogue ∃(N,1,+,|,powers of 2) is itself OPEN (Starchak). Matiyasevich's 3-unknown exponential result needs variable-base exponentials (≥ 7, estimate).
- (b) Robinson: KILLED (gcd/lcm already free; universal minimality unavailable). (c) Fractran/register machines: KILLED as a route at r ≤ 5.
- r = 3, 4, 5 remain OPEN.


# Part III. BLIN_3 from the decidability side — gadgets, a stratification, a Hasse stratum, and a sharper barrier

Informal proofs, not audited. Notation as in [FewLeftUnknownsPinning/Proof.md](../FewLeftUnknownsPinning/Proof.md) and FewLeftUnknowns.md (Theorem A, Lemmas A.1–A.3). Throughout r = 3, x ∈ Z^3, x = gP with P primitive (a point of P²(Q)); "form" = homogeneous polynomial in Z[s,t,u].

**Top finding.** BLIN_3 contains the sums-of-three-cubes problem for every cube-free k (Theorem 3), and more generally primitive representation of ±m by any ternary form. The repository previously had three cubes only at BLIN_4 (via HTP(3), Theorem B) and in QBLIN variants. The new ingredient is a zero-cost congruence gadget (Lemma 2). Conversely the main open stratum of BLIN_3 obeys a Hasse principle whenever the "denominator form" D_1 is constant or a power of a linear form (Theorem 5). So the r = 3 frontier is exactly integral points on P² minus a curve of degree ≥ 3 (log Calabi–Yau and log general type surfaces), together with rational and integral points on curves.

---

## 1. Gadgets (all at zero extra left unknowns)

**Lemma 1 (degree is free once x is primitive).** Let F_1..F_K be ternary forms of degrees a_k ≥ 1 and c ∈ Z. The condition "x primitive and gcd_k F_k(x) | c" is a BLIN_3 instance. Conjunctions of such conditions sharing x are BLIN_3 instances.
- *Construction.* Row 0: x_1y_1 + x_2y_2 + x_3y_3 = 1, which forces gcd(x) = 1. For each k, introduce a base with right unknowns v^k_μ for the monomials μ of degree a_k − 1. Add the proportionality rows x_{i'}v^k_{x_iν} − x_iv^k_{x_{i'}ν} = 0 (Lemma 3.1 of Pinning). Then the row Σ_k Σ_i x_i F_{k,i}(v^k) = c, where F_k = Σ_i x_iF_{k,i}.
- *Proof.* As in Lemma 3.1 of Pinning, over Q we get v^k_μ = λ_k μ(x) with λ_k ∈ Q. The degree-(a_k−1) monomials of a primitive x have gcd 1, so λ_k ∈ Z. The row reads Σ λ_k F_k(x) = c. Conversely, take λ_k from a Bezout relation. ∎ PROVED-informal.
- Without row 0, x = gP gives λ_k = n_k/g^{a_k−1} and the row becomes g·Σ n_kF_k(P) = c. This is the unpinned version of Pinning Lemma 3.1.

**Lemma 2 (congruence gadget).** Fix a prime power ℓ^e and a primitive class Q_0 mod ℓ. The condition "P is not ≡ unit·Q_0 mod ℓ^e" is one BLIN_3 row, given row 0. Hence for any family of sets Σ_ℓ ⊂ P²(Z/ℓ^e_ℓ), one per prime, "P mod ℓ^e_ℓ ∈ Σ_ℓ for all ℓ" is BLIN_3.
- *Proof.* Extend a lift of Q_0 to a unimodular basis (Q_0,R_1,R_2) and let L_1, L_2 be the dual coordinate forms of R_1, R_2. For primitive P, P ≡ unit·Q_0 mod ℓ^e iff ℓ^e | L_1(P) and ℓ^e | L_2(P). The row (ℓ^e x_1, ℓ^e x_2, ℓ^e x_3, L_1(x), L_2(x))·y = ℓ^{e−1} is solvable iff gcd(ℓ^e, L_1(x), L_2(x)) | ℓ^{e−1}, using gcd(x) = 1. Take the conjunction over the finitely many excluded classes. ∎ PROVED-informal.
- *Why it matters.* A bare BLIN row only gives upper bounds on valuations: "gcd | constant", and a generic point passes. Excluding every residue class except the wanted ones turns these into lower bounds such as ℓ^e | G(P). Note: a non-product subset of P²(Z/Q) would need a disjunction, which this does not give.

## 2. Representation by forms

**Theorem 3 (primitive representation is BLIN_n).** For every n-ary form G of degree d ≥ 1 and m ≠ 0, "∃ primitive x ∈ Z^n with G(x) = ±m" ≤_m BLIN_n, uniformly in (G, m). The construction is the n-variable version of Lemmas 1–2.
- *Proof (n = 3; general n is identical).* Use row 0, the Lemma 1 row for "G(x) | m", and the Lemma 2 rows with Σ_ℓ = {P mod ℓ^{v_ℓ(m)} : ℓ^{v_ℓ(m)} | G(P)} for each ℓ | m. Since G is homogeneous, Σ_ℓ is a union of projective classes. A solution then has G(x) | m and m | G(x), so G(x) = ±m. The converse is clear. ∎ PROVED-informal.
- **Corollary 3.1 (three cubes at r = 3).** For cube-free k, every integer solution of x³+y³+z³ = k is primitive, and the form has odd degree, so ±k ⟺ k. Hence an algorithm for BLIN_3 would decide sums of three cubes for all cube-free k (e.g. k = 114, 390, 627, 633, 732, 921, 975, open on the last list I know; not rechecked for 2026). Honest caveat: Heath-Brown's conjecture predicts that the answer is the local one (k ≢ ±4 mod 9). This is a barrier, not a hardness proof.
- **Corollary 3.2.** BLIN_3 contains: integral points on the affine surfaces G(x,y,z) = ±m for any ternary form G (G of degree 3 gives log Calabi–Yau surfaces P²∖C; degree ≥ 4 gives log general type); norm-form equations of cubic orders (decidable, consistent); and, as before, integer points on affine plane curves (Pinning Cor. 3.4). BLIN_4 contains PrimRep for quaternary forms on top of HTP(3).
- Sanity check n = 2: these are Thue equations, decidable, as Theorem A requires.

## 3. Stratification of BLIN_3

Notation, for a BLIN_3 instance (after looping over g | content(c), c ≠ 0). ρ is the generic rank of M over Q(s,t,u). The m_k are the ρ-minors (forms of degree ρ), D = gcd m_k, m_k = Dm_k', Z_1 = V(m_k') ⊂ P² (finite), g'(P) = gcd m_k'(P). The h_l are the ρ-minors of [M|c] through c (degree ρ−1), H = gcd h_l, h_l = Hh_l', Z_e = V(h_l'), e(P) = gcd h_l'(P). C = gcd(D,H), D = CD_1, H = CH_1. J is the set of (ρ+1)-minors of [M|c] through c.

**Theorem 4 (stratification).** Exactly one of the following holds, and which one is computable.
- **Case I (J ≢ 0).** Every solution lies on the curve-or-points V(J).
- **Case II (J ≡ 0).** A point P with rank M(P) = ρ (iff D(P) ≠ 0 and P ∉ Z_1) is a solution iff
  (⋆) D_1(P)·g'(P) divides H_1(P)·e(P)  (if H ≡ 0: every such P is a solution).
  The remaining points lie on the curve V(D) or in the finite set Z_1, and on each component Γ of V(D) the restricted instance has lower generic rank.
- *Proof.* Heger (Lemma A.1) at P of rank ρ: the rank condition is J(P) = 0. The criterion is d_ρ(M(P)) | every h_l(P), and d_ρ(M(P)) = |D(P)|g'(P), gcd_l h_l(P) = H(P)e(P). Cancel C(P) ≠ 0. ∎ PROVED-informal (this is the ternary form of Theorem A's first half; the new feature is that g', e and gcd(D_1(P),H_1(P)) are unbounded, because ternary forms with no common factor still share finitely many projective zeros).

**Theorem 5 (Hasse principle on the main stratum).** In Case II let B be the finite computable set of primes made of the primes dividing the constants of D_1, the primes where V(m_k' mod ℓ) is not a finite set of size ≤ N_1 (N_1 a Bezout bound), and all ℓ ≤ N_1.
- (a) If D_1 is a constant d, a solution of (⋆) off V(D) ∪ Z_1 exists iff for each ℓ ∈ B there is P_ℓ ∈ P²(Q_ℓ) with g'(P_ℓ) ≠ 0 satisfying (⋆) ℓ-adically. This is decidable (Ax–Kochen–Ershov decidability of Th(Q_ℓ); quoted).
- (b) The same holds if D_1 = κL^e with L a linear form (B also contains the primes of κ).
- *Proof of (a).* Necessity is clear. Sufficiency: the ℓ-adic solution sets are open (v_ℓ(g') is locally constant where finite, and the right side of (⋆) is a finite union of sets {v ≥ j}). So it suffices to match P_ℓ modulo ℓ^{k_ℓ}. Take a primitive CRT lift P_B ∉ Z_1. Choose a rational plane Λ through P_B (a projective line) with Λ ∩ Z_1 = ∅ over Q̄ and Λ ⊄ V(D); all but finitely many choices work. Take a basis (P_B, Q) of the saturated lattice Λ ∩ Z³. On Λ the m_k' restrict to binary forms with no common zero, so by Lemma A.2 g'(sP_B+tQ) | E_Λ at primitive (s,t). At primes ℓ ∉ B with ℓ ∤ E_Λ: v_ℓ(g') = 0 and v_ℓ(d) = 0, so (⋆) holds at ℓ. At ℓ ∉ B with ℓ | E_Λ: Λ(F_ℓ) has ℓ+1 > N_1 points, so some (s,t) mod ℓ avoids V(m_k' mod ℓ). At ℓ ∈ B: s ≡ 1, t ≡ 0 mod ℓ^{k_ℓ}. These are finitely many congruences on (s,t); the class contains infinitely many primitive pairs, and finitely many roots of D|_Λ are avoided. ∎
- *Proof of (b).* From the local data choose d = ±Π_{ℓ∈B} ℓ^{v_ℓ(L(P_ℓ))} (perturb so that L(P_ℓ) ≠ 0). Work on the affine plane L(x) = d: primitivity there is a condition at primes dividing d only. Take an affine line P_0 + tR inside it, with P_0 a strong-approximation lift of the local data and the projective span of P_0, R missing Z_1. Lemma A.2 applies to (1,t), and the argument of (a) goes through. At good primes v_ℓ(L(P)) = 0 and v_ℓ(g') = 0. ∎
- PROVED-informal. **This is the correct 2-dimensional analogue of Lemma 2.1:** on lines the solution set is periodic; on P², in the deg D_1 = 0 stratum, it is everywhere-local.

**Proposition 5(c) (bounded denominator when W = ∅).** Let W = V(D_1) ∩ (V(H_1) ∪ Z_e) over Q̄. If W = ∅, every main-stratum solution has D_1(P) | N for a computable N ≠ 0.
- Proof: the forms D_1 and {H_1h_l'} have no common projective zero. The ternary Nullstellensatz then bounds the gcd of their values at primitive points (Lemma A.2, verbatim), and D_1(P) | H_1(P)e(P). ∎ PROVED-informal.
- So the case W = ∅ is exactly FormRep with congruences: integral points on P²∖V(D_1) with bounded denominators.
  - Decidable when every irreducible factor of D_1 is linear.
  - Decidable when D_1 is an irreducible conic and Z_1 = ∅. This needs representation by a ternary quadratic polynomial with congruence conditions (spinor-genus theory; quoted, not reproved) and Zariski density of integral orbits (Borel density) to avoid V(D).
  - Conic with Z_1 ≠ ∅: CONDITIONAL on strong approximation with Z_1-avoidance at all good primes on the affine quadric (expected; not proved).
  - Irreducible cubic D_1: contains Theorem 3, so three cubes. OPEN, with the barrier.
- When W ≠ ∅, D_1(P) may carry unbounded primes where P is ℓ-close to W. This is integral points on the blow-up of P² at W minus the strict transform of V(D_1). Example shape: abc | Φ(a,b,c), i.e. Markoff–Hurwitz-type. Not classified here: OPEN.

**Theorem 6 (curve strata; CONDITIONAL).** On a Q-irreducible stratum curve Γ (a component of V(J) in Case I, or of V(D) in Case II, possibly after recursion on the rank), the restricted instance reduces to finitely many problems of the following form. Find rational points of the normalization Γ̃ lying in prescribed ℓ-adic open sets for ℓ in a finite B_Γ, and integral outside B_Γ with respect to an effective divisor E^+. E^+ consists of the points where the left side of the Heger condition vanishes to higher order than the right side.
- Decidable for genus 0. Theorem A is the case Γ = P¹; the split and non-split G_m cases are the Thue and Pell cases of Lemma A.3.
- Genus 1: decidable for E^+ ≠ ∅ (Baker–Coates, effective S-integral points). For E^+ = ∅ it is CONDITIONAL on computability of Mordell–Weil groups (finite Sha).
- Genus ≥ 2: CONDITIONAL on effective Mordell, which effective abc implies (Elkies 1991, quoted).
- Status: reduction PROVED-sketch. The weakest step: at singular points of Γ, identifying "the ℓ-adic valuation comparison" with integrality on Γ̃ uses the local intersection multiplicities of the minors with the branches of Γ. I checked this only at smooth points and nodes.

**Corollary 7 (answer to target (c)).**
- (i) Assume effective Mordell (or effective abc) and computable Mordell–Weil groups. Then BLIN_3 is decidable on every instance whose main stratum is empty (Case I) or of type 5(a)/5(b), or W = ∅ with all factors of D_1 linear. Unconditionally decidable if moreover all stratum curves have genus 0.
- (ii) No implication "effective Mordell + effective Siegel + abc ⇒ BLIN_3 decidable" is available. By Theorem 3, BLIN_3 decides three cubes (cube-free k) and integral points on P² minus a plane curve of any degree ≥ 4 with bounded value. These are surface problems; curve-level effectivity does not touch them. So the precise conditional statement is: **BLIN_3 is decidable iff (curve effectivity) and (integral-point existence on P²∖C with bounded denominators and congruences, for every plane curve C, plus the blow-up variants with W ≠ ∅) are decidable.** The "only if" half is PROVED (Theorem 3 + Pinning Cor 3.4). The "if" half is PROVED for the parts covered by Theorems 5–6; the W ≠ ∅ main stratum is OPEN.

## 4. Killed and smaller results

- **KILLED: "plane analogue of Lemma 2.1: solution set = periodic ∪ finitely many curves".** G = x²+y²−z² with G(P) = ±1 is a BLIN_3 instance (Pinning Cor 3.2). Its primitive solutions, the integer points of the one-sheeted hyperboloid, are Zariski-dense in the surface and have density zero in Z³. Replacement: Theorem 5 (local-global on the deg D_1 = 0 stratum).
- **Proposition 8 (rank ≤ 1 is decidable, every r).** If all 2×2 minors of M(x) vanish identically, M = a·β(x)^T (a ∈ Z^p primitive) or M = α(x)·b^T (b primitive), by the classification of linear spaces of rank-≤1 matrices.
  - First case: solvable iff c = ta and e_1 | t, where e_1 is the first invariant factor of the lattice B Z^r, β(x) = Bx.
  - Second case: solvable iff Az = c has an integer solution, α(x) = Ax (take z = (b·y)x).
  - PROVED-informal.
- **OPEN: exact ≡_m with a named class.** Sandwich: LGD_3 ≤_m BLIN_3 ≤_m RGD_3 ≤_m PolyLin_3.
  - LGD_3 is "∃ primitive P: conjunction of gcd_k F_{jk}(P) | c_j" (Lemma 1).
  - RGD_3 is "∃ x: conjunction of gcd F(x) | gcd G(x), forms, deg F = deg G + 1"; it contains BLIN_3 by Heger over all k.
  - RGD → BLIN would need "n coprime to gcd F(P)" for a right-unknown scalar n, a product of right unknowns. Not found.
  - LGD_3 already contains every barrier in this report.
- **r = 4.** Same stratification over P³. The main stratum is integral points on log rational threefolds; BLIN_4 ⊇ HTP(3) (Theorem B) ⊇ three cubes for all k, plus PrimRep of quaternary forms. Nothing new on decidability.

## Prior art checked
- Repo: three cubes appears in Manuscript Thm D (QBLIN(I_4) on 5 pairs, QBLIN_5(I_1)), QuantitativeBilinear (Q-BLIN_9(I_8), "min(m,n) = 6"), and BilinearUsesAndIsotopes H_5. All are other variants or ≥ 4 left unknowns. Lemma 2 and Theorems 3, 5 are not in Pinning, FewLeftUnknowns, P7 or SunXieBilinearCrossovers.
- Literature quoted, not reread: Heger/Smith; Baker; Baker–Coates; Ax–Kochen–Ershov; Elkies (abc ⇒ effective Mordell); spinor-genus decidability for ternary quadratics; Borel density; Heath-Brown's three-cubes conjecture.


# Part IV. Variants, transfers, literature, complexity for 3 ≤ r ≤ 5

Informal proofs, not independently audited. Notation as in [FewLeftUnknownsPinning/Proof.md](../FewLeftUnknownsPinning/Proof.md) (cited as "Proof.md"). Primary sources used are local:

**Top finding (R5).** BLIN_1 is in P, and BLIN_2 is NP-hard. NP-hardness already holds for instances with a fixed Pell pin Y² − 3U² = 1 and rows of one fixed shape, and that fragment is NP-complete. So the complexity jump happens at r = 2, not at the open range, and for 3 ≤ r ≤ 5 it gives an unconditional NP-hardness bound for free. PROVED-informal.

---

## R1. Literature: few-unknown undecidability that BLIN can express

| source | statement (exact, from the text) | BLIN consequence (Theorem B / Lemma 1.1: HTP(n) ≤ BLIN_{n+1}) | status |
|---|---|---|---|
| Matiyasevich 1975, proof in Jones 1982 | HTP over N with 9 unknowns is undecidable | BLIN^N_10 (R2) | published |
| Sun 2017 / Sci. China 2021 (1704.03504) | 11 integer unknowns | BLIN_12 | published |
| Sun 2026 (2609.01594v3, 27 Nov 2026), Thm 1.1 / Cor 1.1 | 9 integer unknowns (f,g,h,k,l,x,y,z,m); 8 natural unknowns; universal pair (4,47) | BLIN_10; BLIN^N_9 | preprint, unchecked |
| Sun–Xie (Hexagon 2612.00568v1), Thm 1.1, Prop 9.3 | P_F(a,h,x,ξ,t)=0 with (h,x,ξ) ∈ Z³ and **t ∈ N**; Q_F(a,h,x,ξ,v,t)=0 over Z⁵ | frame + 5 = BLIN_6; mixed form: R3 | preprint, unchecked |
| Sun–Xie Prop 9.4 | the same P_F represents A on **N⁴** (and on (Z⁺)⁴) | BLIN^N_5 (R2) | preprint, unchecked |
| Lipshitz 1978a; Bel'tyukov 1976 | the positive-existential theory of (Z,0,1,+,\|) is decidable | Lemma 1.2 of Proof.md | published |
| Lipshitz 1978b (Trans. AMS 241) | existential (O_K,+,\|) is undecidable for real quadratic K | R4 | published (abstract and secondary sources only) |
| Lipshitz 1977 (PAMS 64); Martínez-Ranero 2611.05687 | multiplication is positive-existentially definable in (O_K,0,1,+,\|) iff the unit group is infinite (S-integers: MR 2026) | R4: no bounded variable count (MR uses the Evertse–Schlickewei–Schmidt bound for unit equations) | published / preprint |
| Lechner–Ouaknine–Worrell LICS 2015; Barros–Cadilhac–Pérez 2606.14167v4 | EPAD (existential Presburger arithmetic with divisibility, with order) is in NEXP, and is NEXP-hard, so NEXP-complete | complexity of the order-enriched Lipshitz fragment. The order-free fragment of Lemma 1.2 is not covered; its complexity is OPEN | preprint (BCP) |
| Hexagon catalogue (`works.tsv`, p*.json, 1119 works) | only 2612.00568 and 2612.00484 are on-topic. 2611.01263 (Z is Diophantine in every real quadratic field), 2612.00115 (Z is Diophantine over Q with 19 unknowns) and the Jaswal totally-real papers concern HTP over rings, not few unknowns over Z | none below 6 | scanned |

No source gives HTP over Z with ≤ 4 integer unknowns, a few-variable Lipshitz theorem, or any family reaching PolyLin_4. **Prior-art verdict:** there is nothing in the 2025–2026 literature I found that settles r = 3, 4 or 5.

---

## R2. Left unknowns over N (BLIN^N_r: x ∈ N^r, y ∈ Z^N)

**Theorem R2.**
(i) BLIN_r ≤ BLIN^N_{r+1}.
(ii) HTP_N(n) ≤ BLIN^N_{n+1}.
(iii) BLIN^N_1 and BLIN^N_2 are decidable.
Consequently BLIN^N_r is undecidable for r ≥ 10 unconditionally (Matiyasevich–Jones), for r ≥ 9 conditional on Sun 2026, and for **r ≥ 5 conditional on Sun–Xie Prop 9.4**. The open range for BLIN^N is r = 3, 4.

*Proof.* (i) One shift serves all coordinates: x_i ∈ Z iff ∃ s ∈ N with x_i' = x_i + s ∈ N. Put A_{r+1} = −Σ A_i. Then M(x) = Σ x_i' A_i + s A_{r+1} is linear in (x', s).
(ii) Use the construction of Theorem B. The anchor row x_0 w_1 = 1 with x_0 ∈ N forces x_0 = w_1 = 1, so no symmetry argument is needed. The chain rows give w_μ = μ(x).
(iii) Run the proof of Theorem A, restricted to g ≥ 1 and primitive (a,b) with a, b ≥ 0. In Lemma A.3:
- Thue case and definite case: finitely many points.
- Line case: the nonnegative part of the line is a segment or a ray in t′. A ray meets a nonempty periodic set infinitely often, so the question is decided over one period.
- Indefinite (Pell) case: along an orbit γ^k v, the signs of both coordinates are eventually constant as k → ±∞. The eigenvectors of γ are irrational, so no coordinate vanishes on the tail, and the threshold is computable. Test the finitely many early k, and the periodic tail.
- Degree-0 case: a residue class with gcd(a_0,b_0,Q) = 1 has infinitely many primitive points in the open first quadrant.
∎ PROVED-informal.

**Transfer back to Z (exchange rate).** Each natural left unknown costs at least one extra left unknown in BLIN over Z (Proof.md Cor 2.2), and at most 2 (Gauss: z = a² + b² + c² + c), or 1–2 via Sun–Xie Prop 8.1. The best route takes Sun–Xie's mixed form (only t natural) and pays for the sign of t with one Prop 8.1 unknown: 5 + 1 = **6**. So the gap between BLIN^N_5 and BLIN_6 is exactly one sign, and the transfer gives no gain. Recorded as an exchange rate.

---

## R3. One extra quadratic row

Let BLIN_r^{+Q} be BLIN_r plus one row y^T S y + Σ x_i(l_i·y) = c, with S a fixed integer symmetric matrix on the right unknowns and no x_i x_j terms.

**Theorem R3.** BLIN_5^{+Q} is undecidable, CONDITIONAL on Sun–Xie Theorem 1.1, form (1.1) only (three integer unknowns and one natural unknown). This uses only the published statement, not the internal structure.

*Proof.* Take P_A(a,h,x,ξ,t) with (h,x,ξ) ∈ Z³ and t ∈ N.
- Use the Theorem B encoding with left unknowns x_0, h, x, ξ, t and anchor x_0 w_1 = 1.
- Add the quadratic row y_1² + y_2² + y_3² + y_4² − t·w_1 = 0.
- The global flip (x,y) ↦ (−x,−y) preserves every row, including this one. So take x_0 = w_1 = 1. The row then says t ≥ 0, by Lagrange's four-square theorem.
∎ PROVED-informal (encoding), CONDITIONAL (undecidability).

**Two quadratic rows give 4.** Start from Proof.md §4 variant 3 (Pell frame (Y,U) + X, W + ξ + v). Make W a right unknown via the row W² = F_0² + (F_0T_0)² − F_0²X². Every other condition reduces modulo this row to P_0 + P_1W with P_0, P_1 polynomial in the left unknowns, so it stays bilinear. Replace v by a four-square row. That leaves (Y,U,X,ξ) = **4** left unknowns plus two quadratic rows. CONDITIONAL on Sun–Xie, and on the unaudited variant-3 structure: in particular, W must never occur inside a divisor. **Merging the two rows into one** (W² = g together with A = Σ y_i²) needs an archimedean bound on W, which local and linear conditions cannot supply. OPEN.

**Exchange rate.** A quadratic row is worth exactly one left unknown in every variant: 5 + 1 = 6 on transfer back, so there is no gain. It cannot be simulated at cost 0. On a line z = k, the row Σ y_i² = k defines the set k ≥ 0, which is not PolyLin_1 (Proof.md Cor 2.2). PROVED-informal.

---

## R4. Left unknowns in Z[i] or Z[√d] (real quadratic O_K)

**Lemma R4.**
(i) BLIN_r(O_K) ≤ BLIN_{2r}(Z) by writing out coordinates.
(ii) If one of the left unknowns is an anchor (x_0 w = 1), it may be kept in Z, which gives BLIN_{2r−1}(Z).
(iii) HTP(O_K, n) ≤ BLIN_{n+1}(O_K), by the construction of SunXieBilinearCrossovers "over a ring".
PROVED-informal.

**Contrast with Lemma 1.2.** For real quadratic K, the Lipshitz fragment of BLIN over O_K (every right unknown in one row) is already undecidable, by Lipshitz 1978b. Over Z the same fragment is decidable. This is a structural difference.

**Why it gives nothing for r ≤ 5 (KILLED).**
- Reaching BLIN_5(Z) through (ii) needs an undecidable BLIN over O_K with a Z-anchor and two O_K left unknowns.
- That class is a sub-case of PolyLin_4(Z), the open r = 5 reformulation of Proof.md §7. It contains HTP(O_K,2), and HTP(O_K,2) is contained in HTP(Z,4), which is beyond Sun–Xie.
- The known definitions of multiplication from (+,|) over O_K (Lipshitz 1977; Martínez-Ranero 2026, which uses the ESS bound on unit equations) use unboundedly many variables.
- Imaginary quadratic K: the Lipshitz fragment is decidable (Lipshitz 1978a), and each Gaussian left unknown costs 2. No gain.

---

## R5. Fixed B

The Sun–Xie polynomial is universal (fixed for all a), so the seed rows x_0 y_{k,0} = a^k move all dependence on a into the right-hand side. This gives a fixed B: Z^6 × Z^N → Z^p with non-recursive image (already in SunXieBilinearCrossovers). The same construction with Prop 9.4 gives a fixed B on **N^5 × Z^N**. So fixing B costs 0 left unknowns at every threshold reached through a universal HTP family. CONDITIONAL on Sun–Xie. Unconditional: fixed B on Z^12 (via Sun 2017) and on N^10 (via Matiyasevich–Jones), with c(a) a polynomial vector. Cor B.1's 13 is the variant with a single varying right-hand entry, which costs one extra left unknown x_a; this is a change of format, not an improvement.

---

## R6. Complexity: BLIN_1 ∈ P, BLIN_2 NP-hard (TOP FINDING)

**Proposition R6.1.** BLIN_1 ∈ P.
*Proof.* If x A_1 y = c, then A_1(xy) = c. So BLIN_1 holds iff c ∈ A_1Z^N, which is decidable in polynomial time via Hermite or Smith normal form. ∎ PROVED.

**Theorem R6.2.** BLIN_2 is NP-hard under polynomial-time many-one reductions. Hardness holds already on instances with left unknowns (Y,U), consisting of
- the two pin rows U p − Y q = 0 and Y p − 3U q = 1, and
- rows of the shape (T_a U − U_a Y) s + M Y t − 3M U t′ = D,
where ε^a = T_a + U_a√3 and ε = 2 + √3. This fragment is NP-complete.

*Proof.*

**Step 1 (pin).** If Y = 0, the second row gives −3Uq = 1, which is impossible. So Y ≠ 0, and the rows force (p,q) = (Y,U)/G, where G = Y² − 3U². Then G divides g = gcd(Y,U), while g² divides G. Hence g = 1 and G = ±1. G = −1 is impossible, because −1 is not a square mod 3. So Y² − 3U² = 1, and (Y,U) = ±ε^k for some k ∈ Z, since 2 + √3 is fundamental (its U-coordinate is 1, the minimum). Conversely, p = Y and q = U satisfy the pin rows.

**Step 2 (one row = one gcd condition).** G = 1 gives gcd(Y,3U) = 1, so {Y t − 3U t′} = Z, and the term M Y t − 3M U t′ ranges over MZ. Also T_aU − U_aY is the U-coordinate of ±ε^{k−a}, which is ±U_{k−a}, where U_n = u_n(4) is the Lucas sequence u_0 = 0, u_1 = 1, u_{n+1} = 4u_n − u_{n−1}. So the row is solvable iff D ∈ U_{k−a}Z + MZ, that is, iff gcd(U_{k−a}, M) divides D. This condition is invariant under the global sign ±.

**Step 3 (tools).**
- Strong divisibility: gcd(U_m, U_n) = |U_{gcd(m,n)}|, since P = 4 and Q = 1 are coprime. With U_0 = 0, the case m = 0 is included.
- Carmichael (1913): for real Lucas sequences, U_n has a primitive prime divisor for every n ∉ {1, 2, 6}. The exception n = 12 occurs only for (P,Q) = (±1,−1), not here.

**Step 4 (reduction from 3SAT, after Stockmeyer–Meyer's simultaneous incongruences).** Take variables v_1..v_n with distinct primes q_j ≥ 5, the first n such primes, so q_j = O(n log n).
- *Variable gadget.* For each j and each r = 2..q_j − 1, add a row with a = r, M = U_{q_j}, D = 1. Since q_j is prime, gcd(U_{k−r}, U_{q_j}) is U_1 = 1 or U_{q_j} > 1. So the row holds iff q_j ∤ k − r. Together the rows force k mod q_j ∈ {0,1}.
- *Clause gadget.* Let clause C have variables a, b, c with falsifying assignment (e_a,e_b,e_c). Let b_C = q_aq_bq_c, and let F_C be the CRT residue of (e_a,e_b,e_c). Add the row with a = F_C, M = U_{b_C} and D = lcm(U_{b_C/q_a}, U_{b_C/q_b}, U_{b_C/q_c}). Put g = gcd(k − F_C, b_C).
  - If g ≠ b_C, then g divides some b_C/q, so U_g divides D.
  - If g = b_C, then U_{b_C} has a primitive prime divisor, which divides no U_{b_C/q} and hence not D. So U_{b_C} ∤ D.
  - Hence the row holds iff k ≢ F_C mod b_C, that is, iff the assignment k mod q_j satisfies C.
- *Correctness.* By CRT, satisfying assignments correspond to integers k satisfying all rows.

**Step 5 (size).** b_C ≤ q_n³ = O(n³ log³ n), and U_b has O(b) bits, so every constant has polynomially many bits and is computable in polynomial time. There are O(n² log n) variable rows and one row per clause.

**Step 6 (membership in NP, for the fragment).** The period of ε modulo M_i is at most |(Z[√3]/M_i)^*| < M_i². So a witness k below the product of the M_i² has polynomially many bits. Each row is checked by computing U_{k−a} mod M by fast exponentiation and testing gcd(·, M) | D.
∎ PROVED-informal.

**Consequences.**
- For every r ≥ 2, BLIN_r is NP-hard. In particular, BLIN_3, BLIN_4 and BLIN_5 are NP-hard, unconditionally.
- For BLIN_2, which is decidable by Theorem A, there is a sharp jump: r = 1 is in P, r = 2 is NP-hard.
- Whether BLIN_2 ∈ NP is OPEN: the Thue branch of Theorem A has only Baker-type bounds.
- Bounded entries: the large constants can be built in binary from rows with coefficients in {±Y, ±2Y, ±U, ±3U} (doubling rows Y z_{j+1} − 2Y z_j = 0, using Y ≠ 0). So BLIN_2 with entries bounded by 3 is still NP-hard (sketch).
- K2 checks: consistent with Theorem A (decidable) and with Lemma 2.1. Every condition is local in k, and the hardness comes only from CRT interaction across moduli. This needs the exponential orbit; it is impossible on a line, where all sets are periodic with one period.

**Prior art.** The template is the Stockmeyer–Meyer NP-completeness of simultaneous incongruences (Garey–Johnson AN2) and Manders–Adleman (1978). The gadget that turns a composite-modulus incongruence into a gcd-divisibility, via strong divisibility and primitive divisors, is not in the repository files of the K0 list. The BLIN-specific statement does not appear in FewLeftUnknowns.md, Proof.md or P7. Literature search was limited to the queries logged.

**What this does not give.** Hardness above NP for r = 3..5, for example PSPACE- or NEXP-hardness, which BCP-style succinct encodings might give once a free integer is added (Pell + z = 3 left unknowns). Not attempted to completion. OPEN.

---

## Summary table

| result | status |
|---|---|
| R6.2 BLIN_2 NP-hard; Pell-pinned fragment NP-complete; BLIN_1 ∈ P | PROVED-informal |
| R2 BLIN^N: decidable for r ≤ 2; undecidable for r ≥ 5 (cond. Sun–Xie Prop 9.4), r ≥ 9 (cond. Sun 2026), r ≥ 10 (unconditional); BLIN_r ≤ BLIN^N_{r+1}; transfer back costs one sign → 6 | PROVED-informal / CONDITIONAL |
| R3 BLIN_5 plus one quadratic (four-square) row undecidable | CONDITIONAL on Sun–Xie Thm 1.1(1.1) |
| R3 BLIN_4 plus two quadratic rows undecidable | CONDITIONAL on Sun–Xie + unaudited variant 3 |
| R3 merging the two quadratic rows | OPEN |
| R4 O_K left unknowns: BLIN_r(O_K) ≤ BLIN_{2r−1}(Z) with a Z-anchor; Lipshitz fragment undecidable over real quadratic O_K, unlike over Z | PROVED-informal; route KILLED for r ≤ 5 |
| R5 fixed B costs 0: Z^6 (cond.), N^5 (cond.), Z^12 and N^10 (unconditional) | PROVED-informal / CONDITIONAL |
| R1 literature: nothing below Sun–Xie; EPAD with order is NEXP-complete (BCP 2026); order-free Lipshitz-fragment complexity OPEN | Prior art |


