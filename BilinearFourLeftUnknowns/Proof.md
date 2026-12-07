Labels: A.x refers to [BilinearThreeLeftUnknowns](../BilinearThreeLeftUnknowns/Proof.md) Part A; Parts I–IV, Lemma II.1, Theorem II.2, Prop II.3 ("TF", "III") to [FewLeftUnknownsThreeToFive](../FewLeftUnknownsThreeToFive/Proof.md); Lemmas 1.1, 2.1, Cor. 3.3, §7 ("P") to [FewLeftUnknownsPinning](../FewLeftUnknownsPinning/Proof.md); Theorems A, B to [FewLeftUnknowns](../ManinThresholdCompanions/FewLeftUnknowns.md).

# Part L. Variable-base Lucas pair + one free integer inside BLIN_4

Notation as in FewLeftUnknownsPinning, FewLeftUnknownsThreeToFive and BilinearThreeLeftUnknowns Part A. Lucas pair (X,d) = (u_n(2T), u_{n−1}(2T)), |T| ≥ 2, α = α_T = T + √(T²−1), L_T = Q(√(T²−1)), α^n = Xα − d. Fixed-Δ data: ε = A_0 + √Δ, Δ = A_0² − 1, ε^k = T_k + U_k√Δ, U_k = D_k = u_k(2A_0). Informal proofs, not audited.

**Top finding.** With one free integer z, the index of the variable-base Lucas pair is visible only (I) modulo a polynomial Q(T,z), or (II) inside the band |n| ≤ C(1 + log(2+|z|)/log|T|) (Theorem L.5). So no quantity of size |T|^{o(|n|)} can equal n, and in particular **z = n cannot be pinned for unbounded n** (Cor. L.6). This kills every version of the Matiyasevich comparison "(2T−2) | X − z plus a bound" inside the 4-unknown budget: the bound is not just expensive, its endpoint is impossible. A free integer polynomially bounded by the base adds nothing to index visibility (window stays constant). r.e.-completeness of L4 by other means (band or channel I) is OPEN.

---

## R1. Budget (Prop L.0'). PROVED-informal

**Proposition L.0'.** Let L4 := ∃(X,d,z) ∈ Z³: 2Xd | X²+d²−1 ∧ Σ(T,X,d,z), where T = N/D, N = X²+d²−1, D = 2Xd, and Σ is any PolyLin system polynomial in (T,X,d,z). Then L4 ≤ BLIN_4, using left unknowns X, d, z and the anchor. Equivalently L4 = ∃T (|T| ≥ 2), n, z: Σ(T, u_n(2T), u_{n−1}(2T), z), by Lemma R2.1.
- *T may enter polynomially, including as a coefficient of right unknowns.* A row Σ_j a_j(T,X,d,z)u_j = b(T,X,d,z) is equivalent (D ≠ 0) to Σ_j D^e a_j u_j = D^e b with e ≥ the T-degree, which is polynomial in (X,d,z). Example: (2T−2) | X − z becomes (2N − 2D)u = D(X − z).
- *The anchor cannot be removed by a constant-coefficient pin.* This is the A.0 argument with z as the extra variable. A pin G(X,d,z) = ±1 either makes z algebraic over (X,d), or confines (X,d) to a curve F(X,d) = 0, where F is not a power of the Lucas form; by Step 0 of A.1 that bounds n.
- **L4' (side family).** Pell frame (Y,U), Y² − ΔU² = 1, plus a variable-base Lucas pair (X,d) with data even in (Y,U). Cor. 3.3 with m = 2 puts it in BLIN_4 with **no anchor**. L4' is a subfamily of the r = 4 Pell shape of P §7, taking (z_1,z_2) = (X,d).
- **Double exponential inside L4.** Impose T² − Δz² = 1 (polynomial after clearing D). Then T = T_s, z = U_s, α_T = T_s + U_s√Δ = ε^s exactly. So u_n(2T_s) = (ε^{sn} − ε^{−sn})/(ε^s − ε^{−s}), i.e. **X·z = D_{sn}**. The fixed-base orbit then sits at the product index sn, but z is used up and no free integer remains. By R2 (T is nonconstant along the conic) n is invisible mod a polynomial in T_s with a constant window.

**Exchange rates (new).**

| gadget | cost |
|---|---|
| second Lucas value at the same base T, with companion w (z² + w² − 2Tzw = 1 after clearing D) | +1, so Lucas + same-base Lucas + anchor = 5 |
| free integer z with \|z\| ≤ \|T\|^{O(1)} on solutions | worth 0 for the index (R2: the window stays constant) |
| base on a fixed-Δ conic (double exponential D_{sn}) | 0, but it consumes z |

---

## R2. Theorem L.5 (index visibility with one free integer). PROVED-informal

**Theorem L.5.** Let Σ(T,X,d,z) be PolyLin and S = {(T,n,z) : |T| ≥ 2, Σ(T,u_n(2T),u_{n−1}(2T),z) solvable}. One can compute C, T_0, a nonzero V ∈ Z[T,z] and a nonzero Q ∈ Z[T,z] such that, for |T| > T_0 and V(T,z) ≠ 0, with
  W(T,z) := C·(1 + log(2+|z|)/log|T|),
either S_{T,z} ⊆ [−W, W], or for |n| > W:
  (T,n,z) ∈ S ⟺ (u_n(2T), u_{n−1}(2T)) mod Q(T,z) ∈ R_{T,z}.
So outside the window, S_{T,z} is a union of classes mod p(T,z) := ord(α_T in (Z[α_T]/Q(T,z))^×) ≤ Q(T,z)².
Remaining strata:
- (i) |T| ≤ T_0. Finitely many fixed bases, each a fixed-Δ Pell shape with m = 1: Lemma II.1 and Theorem II.2 apply, with window C log(2+|z|).
- (ii) V(T,z) = 0. By Siegel, the components with infinitely many integer points are genus 0 with at most 2 places at infinity:
  - (a) T constant on the component: a fixed base, as in (i).
  - (b) T nonconstant and polynomially parametrised, (T,z) = (f(t), g(t)).
  - (c) T nonconstant and Pell-type, with T and z Laurent polynomials in η^s for a fixed real-quadratic unit η.
  In (b) and (c), log|z| = O(log|T|), and the A.1 argument over Q(t)(α), resp. Q(η^s)(α), gives a constant window and a polynomial modulus.

*Proof.* Run A.1 over the field Q(α, z), with α and z independent transcendentals, T = (α+α⁻¹)/2, β = α^n. All data lie in Q(α,z)[β^{±1}], a PID with units cβ^k. Specialise (α,z) ↦ (α_T, z_0).
- *Exceptional curve.* Let q(α,z) range over the finitely many elements whose nonvanishing the proof uses: Bezout multipliers E, E', R, the denominator d, and the leading and trailing β-coefficients of every Laurent polynomial below. Put V := Π_q q(α,z)q(α⁻¹,z) ∈ Q[T,z], after clearing. Off V, every specialisation keeps its β-span and its unit or nonunit status.
- *Size of coefficients off V.* A coefficient p(α_T,z) has |p| ≤ c(|T|+|z|)^e. Its norm p(α_T,z)p(α_T⁻¹,z) is a nonzero rational number with bounded denominator. So |p(α_T,z)| ≥ c'(|T|+|z|)^{−e}.
- *Step 0 (dominance).* Let P = Σ_{j0..j1} p_jβ^j. The extreme term dominates once |α_T|^{|n|} ≥ c(|T|+|z|)^{2e+1}. Since |α_T| ≥ |T|, this holds once |n| ≥ W(T,z) for a suitable C. That bounds rank drops, roots of minors and polynomial equations by W.
- *G_1 a nonunit* (β-exponents a < b). Heger forces v_λ(G_1) ≤ 3K_λ, with K_λ = v_λ(dEE'Rq(α_T,z)). Hence |F_n| = |N(dG_1(α_T,α_T^n,z))| ≤ |N(d)|·|Q_0(T,z)|³ with Q_0 := N(dEE'Rq) ∈ Z[T,z]. On the other side, F_n is a Laurent polynomial in β of span ±(b−a), whose extreme coefficient is ≥ (|T|+|z|)^{−e} off V. So |F_n| ≥ |α_T|^{(b−a)|n|}(|T|+|z|)^{−e'}, and therefore |n| ≤ W(T,z).
- *G_1 a unit.* Only the primes λ | Q_0(T,z) matter. Membership depends on α_T^n mod λ^{3K_λ+1+v_λ(d)}, which divides Q := dQ_0⁴. Use α^n = Xα − d.
- *Strata.* (i) is Lemma II.1 with m = 1 at the fixed unit α_T. In (ii)(b), with t as the transcendental, |α_T| ≥ c|t|^{deg f} and every norm is poly(t) ≤ |α_T|^{O(1)}, so the Step 0 and nonunit bounds give |n| ≤ C. In (ii)(c), |T| ≍ η^{c|s|} (T is integral and conjugation-symmetric, so it grows in both directions) and |z| ≤ η^{c'|s|} = |T|^{O(1)}, giving the same bound. ∎

**K2 checks.**
- z absent, or |z| ≤ |T|^{O(1)}: constant window, which is A.1.
- T fixed: Theorem II.2.
- n fixed: a PolyLin_2 system in (T,z), on which Lemma 2.1 holds along lines.
- (2T−2) | X − z ⟺ z ≡ n mod (2T−2): the unit case, with Q = 2T−2 and the period a multiple of 2T−2. Consistent.
- Band: z = X gives |z| ≈ |T|^{n}, so n ≤ W(T,z). Consistent.

---

## R3. Corollary L.6 (the index is never an integer coordinate). PROVED-informal

**Corollary L.6.** Suppose an L4 instance has infinitely many solutions on which some quantity w equals n, where w is z, a polynomial in (T,X,d,z), or a free quotient R(T,X,d,z). Then all but finitely many of these solutions lie in the band
  log(2+|z|) ≥ (|n|/C − 1)·log|T|   (|T| > T_0, off V),
or in a fixed-base stratum with log(2+|z|) ≥ |n|/C. In particular:
- (a) **z = n is impossible for unbounded n.** More generally, so is z = f(n) whenever log|f(n)| = o(|n|).
- (b) No L4 instance defines n up to finitely many values per (T,z) with n beyond W(T,z).

*Proof.*
- *Periodic branch.* If |n| > W, then (T, n+kp, z) ∈ S for all k. The pin gives R(α_T, α_T^{n+kp}, z) = n + kp. For fixed (T,z) the left side is a Laurent polynomial in α_T^{kp}: it is either constant or exponential in k, while the right side is linear in k. Contradiction.
- *Window branch.* Here |n| ≤ W(T,z), which is the stated band inequality.
- *z = n.* The band would need log(2+|n|) ≥ (|n|/C − 1) log|T|, so |n| is bounded. In strata (i) and (ii)(a) Theorem II.2 gives |n| ≤ C log|n|. In (ii)(b) and (ii)(c) the window is constant. ∎

---

## R4. Task (a): exact prices of the bound mechanisms

The Matiyasevich comparison gives z ≡ n mod (2T−2) for free (unit channel). It turns into z = n only with both |z| < 2T−2 and 0 ≤ n < 2T−2 (up to sign conventions). By L.6 the endpoint z = n is impossible in L4, so **no mechanism expressible in L4 can supply those bounds**, whatever it costs. Itemised:

| mechanism | what it gives | verdict |
|---|---|---|
| sign / order (z ≥ 0, 2T−2−z > 0, n bound) | needs nonnegativity; not PolyLin_1 (Cor. 2.2); Lemma N1 certifies one sign only with a root r and a free cofactor Q | ≥ 1 left unknown each; two bounds, so ≥ 6 total. Outside L4. |
| divisibility by a nowhere-zero value, e.g. X \| z²+1, z \| P(T) with P ≠ 0 | FREE: \|X\| ≤ z²+1, \|z\| ≤ \|P(T)\| | Only polynomial relative bounds. They reproduce the window W(T,z) and never give n < T, which would need a quantity of size \|T\|^{T}, i.e. a second exponential. |
| the Lucas pair's own growth, \|X\| ≥ (2\|T\|−1)^{\|n\|−1} | the band itself | gives n ≤ W, nothing sharper |
| gcd tricks, gcd(u_n,u_m) = u_{gcd(n,m)} | needs a second same-base Lucas value | +1, so 5 (R1 table) |
| z inside a Lucas coordinate (z = d, or z as a same-base Lucas value) | z = d gives nothing new; a same-base value needs its companion | +1, so 5 |
| z as the Pell companion of T (T² − Δz² = 1) | double exponential X·z = D_{sn} | uses z up; constant window (R2 (ii)(c)) |
| centered residue: z ≡ n mod (2T−2) with \|z\| < \|T\|−1 | consistent with L.5 (period a multiple of 2T−2) | Carries only n mod (2T−2), which is channel I and available without z. Useless. Whether the cone \|z\| < \|T\| is PolyLin-definable in L4 is OPEN (it passes the line and polynomial-curve tests of Lemma 2.1). |

Status: the itemised costs are PROVED-informal, except the cone question, which is OPEN. The endpoint impossibility is PROVED-informal (L.6).

---

## R5. A cross-exponential index gadget in L4' (Davis-style index link). Gadget PROVED-informal; route KILLED

**Lemma L.8.** In L4', with (Y,U) = (T_k, U_k), k ≥ 1, T_k > 2:
- (a) The free-base conditions T_k | (T − A_0) give X = u_n(2T) ≡ D_n mod T_k.
- (b) D_n ≡ D_k mod T_k ⟺ n ≡ k mod 4k.
- (c) Even-data version: T_k | ΔX²+1 ⟺ T_k | T_n².
All of these cost 0 extra unknowns. Use Y² | E² ⟺ Y | E to make the data even.

*Proof.*
- Mod T_k we have ε^k ≡ U_k√Δ, so ε^{2k} ≡ ΔU_k² = T_k² − 1 ≡ −1 and ε^{4k} ≡ 1.
- D_{k+j} = T_kD_j + U_kT_j ≡ U_kT_j, and gcd(U_k,T_k) = 1. So the condition in (b) is T_j ≡ 1 mod T_k.
- For |j| < k: 1 ≤ T_j ≤ T_{k−1} ≤ T_k/2, so T_j ≡ 1 only for j = 0.
- For k ≤ j ≤ 3k: T_j ≡ −T_{j−2k}, which is never ≡ 1 by the same size bound (T_{±k} ≡ 0).
- (c) follows from ΔD_n² + 1 = T_n² and (a). ∎

*Why the index link still fails.* (b) gives n = k(1+4ℓ). Fixing ℓ = 0 needs the bound n < 5k. But T_k | T − A_0 forces |T| ≥ T_k − A_0 ≈ ε^k (or T = A_0). Then L.5, with (Y,U) in the role of z, gives a window C(1 + k log ε/log|T|) = O(1). So n beyond a constant is periodic and cannot be bounded. Davis's link avoids this because k and t are integer coordinates and k ≤ y is a sign condition. In BLIN that needs a free k, the sign, and a second orbit point: the 9 of Prop II.3. KILLED at 4.

---

## R6. Task (b)/(c): does the band define exponentiation? OPEN, with a sharp partial no-go

- Band solutions determine n implicitly, as n = round(log|X|/log α_T), but by L.6 no coordinate, polynomial or quotient equals n. So L4 does **not** define the exponentiation graph {(a,b,c) : c = a^b} with b an integer coordinate. Every MRDP / Matiyasevich–Robinson / Jones–Matiyasevich route needs that graph. KILLED as a family: these routes need an integer exponent.
- The index operations the system can perform are those induced by Laurent polynomials in β:
  - n ↦ kn + c for fixed k and c (polynomial in X, d, T);
  - residues mod ord(α_T mod Q(T,z)), where z is free in the modulus.
  Addition of two variable indices needs a second same-base exponential (+1, so BLIN_5). Heuristic remark, not a theorem: the index structure is Presburger-like with variable moduli.
- **Reduction.** L4 is decidable iff the following is decidable: decide ∃(T,n,z) in the band, or with membership given by unit-channel congruences mod Q(T,z). The strata (i) and (ii) reduce to II.1/II.2-type problems with a log or constant window. The band part is the free divisibility arithmetic between z and X ≈ |T|^n, with T small relative to both. No known undecidable problem has this shape. The closest literature analogue, ∃(N,1,+,|,P_2), is OPEN (Starchak, quoted in Part II R1).
- **Answer to (c).** No r.e.-complete family found in this budget. The sharp no-go: **Lucas + one free integer cannot read its index as an integer** (L.6), so it cannot host any encoding that uses the exponent as an integer coordinate. That covers every encoding in the literature known to me. Undecidability of L4 would need a mechanism living entirely in channel I with a free modulus, or in the band.

## Prior art
- Internal: L.5 is A.1 (BilinearThreeLeftUnknowns Part A) with one parameter added. Its window interpolates between A.1 (constant) and Theorem II.2 (C log|z|). L.6 extends A.2(a) and Prop II.3 to the variable-base setting. Lemma L.8 is the Pell-mod-Pell periodicity used in Davis 1973, re-priced. The Davis link structure is quoted from Part II R5, not reread; no external primary source was used, so none was downloaded.
- Siegel's theorem on integral points is used as in Prop II.3.


# Part P. BLIN_4 Pell shape (m = 2): the discrete-log channel, the band, and their (non-)interaction

Notation as in TF Part II (FewLeftUnknownsThreeToFive/Proof.md) and P (FewLeftUnknownsPinning/Proof.md). Pell shape of rank 2: ∃s ∈ Z ∃z = (z_1,z_2) ∈ Z²: Σ(T_s, D_s, z), with Σ a PolyLin system; this reduces to BLIN_4 with even data (P Cor 3.3). ε is the fundamental norm-1 unit, L = Q(√Δ), t = ε^s. For N ∈ Z_{≥1}, o(N) := order of ε in (O_L/N)^×; for a prime ideal power λ^e, o(λ^e) likewise. Informal proofs, not audited. Externally I use only CRT, Schur's theorem (a nonconstant integer polynomial has infinitely many prime divisors among its values) and Hensel-type counting. No primary source was downloaded because none was used.

**Top finding.** Off the exceptional set V, every rank-2 Pell-shape system is of exactly one of two pure types (P.6):
- **(A) pure band:** no periodic part at any z.
- **(B) pure discrete-log:** every non-periodic solution lies on an exponential-algebraic locus M(z, ε^s) = 0.

So channel (I) and the band (II) are never combined at Zariski-generic points.

In type (B):
- The exponent s enters only through ε^s mod B(z)^4.
- Solvability is a CRT problem over the orders of ε modulo prime-power factors of a fixed polynomial value (P.1–P.3).
- No gadget can make ε^s track ε^{P(z)} modulo a nonconstant polynomial d(z) through polynomial congruences (P.5).

Consequence for pins s = z_1 (refines Prop II.3): in type (B) a pin requires z_2 to be a non-rational algebraic function of (z_1, T_s, D_s), i.e. a root certificate (P.7). BLIN_4 itself remains OPEN.

---

## P.1 Theorem (explicit period). PROVED-informal

Let Σ(Y,U,z) be PolyLin, with z ∈ Z². Let V, C, q, E, E', R and d be as in the proof of Lemma II.1. Put B(z) := N_{L/Q}(d·E·E'·R·q(z)) ∈ Z[z], which is nonzero off V. Then for z ∉ V there is a computable subset R(z) ⊆ (O_L/B(z)^4) such that, for |s| > C log(2+|z|),
  s ∈ S(z) ⟺ ε^s mod B(z)^4 ∈ R(z).
Hence S(z) beyond the window is a union of classes mod o(B(z)^4). Here o(N) divides lcm over p^a ∥ N of p^{a−1}(p²−1), with the usual modification at p | 2Δ, so o(B(z)^4) ≤ |B(z)|^8.

*Proof.* In the unit branch of II.1, the criterion at λ depends only on ε^s mod λ^{3K_λ+1}, and it is automatic where K_λ = 0. Since K_λ = v_λ(dEE'Rq(z)) ≤ v_λ(B(z)), we get λ^{3K_λ+1} | B(z)^4 whenever K_λ ≥ 1. Take R(z) to be the CRT product of the local residue sets. In the nonunit branch S(z) lies in the window, so take R(z) = ∅. For the window bound on Ex(z), see II.1. ∎

Status: PROVED-informal (II.1 with the modulus made explicit). Prior art: II.1 has periodicity without an explicit modulus. The explicit modulus is needed for P.2–P.5.

## P.2 Proposition (elimination of s: order-lattice CSP). PROVED

For z ∉ V in the unit branch (P.6(B)), write B(z)^4 = Π λ^{e_λ} and A_λ(z) := {a mod o(λ^{e_λ}) : ε^a ∈ R_λ(z)}. Then ∃s ∉ window with s ∈ S(z)
⟺ R(z) ∩ ⟨ε mod B(z)^4⟩ ≠ ∅
⟺ there are a_λ ∈ A_λ(z) with a_λ ≡ a_μ mod gcd(o(λ^{e_λ}), o(μ^{e_μ})) for all pairs λ, μ.

*Proof.* The first equivalence holds because every class mod o(B^4) contains s beyond any window. The second is the generalized CRT: the system s ≡ a_λ mod m_λ is solvable iff it is pairwise compatible. ∎

Reading: once s is eliminated, the global content of channel (I) is exactly the gcd structure of the orders o(λ^e) of ε at the prime-power factors of one polynomial value B(z)^4, together with the discrete logs of the local target sets. The free integers z enter only through which primes divide B(z), with what exponents, and through the local residue sets R_λ(z), which are polynomial in z.

## P.3 Proposition (multiplicative fragment). PROVED

Suppose the s-dependent conditions are only f_i(z) | ε^s − 1 (i.e. f_i | T_s − 1 and f_i | D_s) and gcd-divisibilities gcd(g_j(z), T_s − 1, D_s) | h_j(z). Put L(z) := lcm_i o(f_i(z)). Then
  ∃s [conditions] ⟺ for all j and all prime powers q^a with q^a | g_j(z) and q^a ∤ h_j(z): q^a ∤ ε^{L(z)} − 1, i.e. o(q^a) ∤ L(z).

*Proof.* The positive conditions say exactly L | s. The negative conditions are anti-monotone along multiples of L: if gcd(g, ε^L − 1) ∤ h, the same holds for every multiple of L. So s = L is optimal, and gcd(g_j, ε^L − 1) | h_j unpacks prime by prime. ∎

Status: PROVED. **Kill (question (a), first two ideas).** "f(z) | T_s − 1 forces ord_{f(z)}(ε) | s" and "combine several moduli by CRT" yield exactly the universal-over-prime-powers order non-divisibilities above, and nothing else. The orders are compared only with each other, never with a polynomial in z. A reading of z through ord_{f(z)}(ε) (Artin type) would need a comparison o(f(z)) | P(z), which is the evaluation f(z) | ε^{P(z)} − 1. This fragment cannot state it.

## P.4 Remark (Frobenius is not a loophole)

For a prime p ∤ 2Δ, ε^p ≡ ε^{(Δ/p)} mod p. So ε^{P(z)} mod d(z) is polynomial when d(z) is prime, but it cannot be forced: for composite d it is the Lucas–Frobenius pseudoprime condition. P.5 shows that no polynomial target works on a whole arithmetic progression.

## P.5 Theorem (no polynomial exponent tracking). PROVED-informal

Let ε be a non-torsion unit of O_L. Let d, P ∈ Z[k] be nonconstant and F(k,t) ∈ Z[k][t] nonzero, and assume the gcd c(k) of F's t-coefficients is coprime to d in Q[k]. Then there is no infinite arithmetic progression A = k_1 + MZ with
  F(k, ε^{P(k)}) ≡ 0 mod d(k)·O_L for all k ∈ A.
The same holds for z ∈ Z² restricted to any line on which d and P are nonconstant.

*Proof.* Suppose such an A exists. If deg_t F = 0, then d(k) | c(k) on A, which is impossible because the resultant Res(c,d) ≠ 0 bounds gcd(c(k),d(k)) while |d(k)| → ∞. So let D := deg_t F ≥ 1. By Schur's theorem, infinitely many primes p divide some d(k_0) with k_0 ∈ A. Discard the finitely many p | 2ΔMa·Res(c,d), where a is the leading coefficient of P.

Fix such a p and k_0, a prime 𝔭 | p of O_L, and κ = O_L/𝔭 ⊆ F_{p²}. Every k = k_0 + pMj lies in A and has p | d(k), so F(k, ε^{P(k)}) ≡ 0 mod 𝔭. Now F(k,·) ≡ F(k_0,·) mod p, and F(k_0,·) mod 𝔭 is a nonzero polynomial of degree ≤ D (since p ∤ c(k_0)). So ε^{P(k_0+pMj)} mod 𝔭 lies in a set of at most D elements for every j. With o := o_𝔭(ε), which divides p² − 1 and hence is prime to p, the map j ↦ h(j) := P(k_0+pMj) mod o has image of size ≤ D.

*Bounding o.* Let q^β ∥ o, so q ≠ p.
- h'(j) = pM·P'(k_0+pMj). As j varies, k_0+pMj covers a residue class mod q^m for every m, so some j_0 has μ := v_q(h'(j_0)) ≤ μ_1, where μ_1 depends only on P, M and q, not on p or k_0.
- With γ = ⌊β/2⌋ > μ, h(j_0 + q^γ i) ≡ h(j_0) + q^γ h'(j_0) i mod q^{2γ}. This takes ≥ q^{γ−μ} values mod q^β, so β ≤ 2(μ_1 + 1 + log_q D).
- If q > deg(P)·D and q ∤ aM, then h mod q is nonconstant of degree deg P, so its image has ≥ q/deg P > D values. Hence such q do not divide o.

So o ≤ C(P, M, D), uniformly in p. But 𝔭 | ε^o − 1 ≠ 0 gives p ≤ |N(ε^o − 1)| ≤ (ε^o + 1)², so o → ∞ along the infinitely many admissible p. Contradiction. ∎

**Corollary / Kill (question (a), Lucas–Zsigmondy idea).** Emulating "f(z) | D_{g(z)}", or any condition on ε^{g(z)} mod f(z), through channel (I) needs a gadget that forces s ≡ g(z) mod o(f(z)) at the primes of f(z). If that gadget is a polynomial congruence at those primes, valid on a progression, P.5 forbids it: take F = the gadget's congruence, d = f and P = g along a line.
Scope: P.5 kills gadgets in which the tracking is enforced locally at the primes of d. Tracking enforced indirectly through CRT compatibility with other primes of B(z) (P.2) is not covered. That gap is exactly problem Q-eval below.

## P.6 Theorem (band / discrete-log dichotomy). PROVED-informal

Let Σ be a rank-2 Pell-shape system, and let ρ, G_1, Ex(z), V, C be as in Lemma II.1, all objects over L(z)[t^{±1}]. Exactly one of the following holds.
- **(A) Band type.** G_1 is a nonunit, or b is not in the generic column space. Then S(z) ⊆ [−C log(2+|z|), C log(2+|z|)] for every z ∉ V: there is no periodic part anywhere.
- **(B) Discrete-log type.** G_1 is a unit. Then for every z ∉ V,
  S(z) = {s ∉ Ex(z) : ε^s mod B(z)^4 ∈ R(z)} ∪ (S(z) ∩ Ex(z)),
  with Ex(z) = {s : every ρ-minor M_i(z, ε^s) = 0}.

*Proof.* G_1 is a single element of the PID L(z)[t^{±1}], fixed by Σ, so its unit or nonunit status does not depend on z. Its specialisations keep that status off V by the construction of V. Then (A) is the nonunit and column-space branch of II.1, and (B) is the unit branch together with P.1. ∎

**Corollary (answer to question (b) at generic points).** Channel (I) and the band cannot be combined at Zariski-generic points. In type (A) no discrete-log condition is ever active. In type (B) every non-periodic solution lies on the exponential-algebraic locus E_Σ = {(z,s) : M_i(z, T_s, D_s) = 0 ∀i}, i.e. on integer points of a proper algebraic subvariety of A² × {Y² − ΔU² = 1}. Any joint use must therefore pass through an exponential-polynomial equation, or through V.

## P.7 Corollary (pins s = z_1, refining Prop II.3). PROVED-informal

Suppose Σ pins s = z_1 on infinitely many solutions. Then all but finitely many of these solutions satisfy one of:
- (a) they lie over V: the curve branch of II.3(b);
- (b) Σ is of type (A), so the pin is produced by the nonunit bound N(G_1(z, ε^s)) | B(z)^3 and |z_2| ≥ e^{c|s|};
- (c) Σ is of type (B), and the solutions lie on a component E' of E_Σ on which z_2 is algebraic of degree ≥ 2, and not rational, over Q(z_1, Y, U), i.e. z_2 is a root certificate.

*Proof.* In type (B), a pinned point z cannot have a nonempty periodic part, since that would give infinitely many s for the same z_1. So s ∈ Ex(z), i.e. (z,s) ∈ E_Σ. Take a component E' of E_Σ.
- If z_2 does not occur in E''s equations, they force N(z_1, ε^s) = 0 with z_1 = s. Dominance (Σ_j n_j(s) ε^{js} has a dominant term for large |s|) allows only finitely many s.
- If z_2 = φ(z_1,Y,U) on E' with φ rational, substitute φ and impose integrality of φ as a divisibility. This gives an m = 1 Pell shape in z_1, and Theorem II.2 makes S(z_1) periodic beyond C log|z_1|. That contradicts the pin, since s = z_1 lies far outside the log window. The extra s′ give genuine solutions with z_2 = φ(z_1, ε^{s′}) integral and z_1 ≠ s′.
- What remains is (c). ∎

Reading: at r = 4, an index-reading encoding needs either the nonunit band mechanism or a root coordinate z_2 with z_2^k + … = F(z_1, T_s, D_s). Cor 2.2 prices that root at one left unknown, and here it is z_2 itself. MRDP's band variable is of the root kind (variable base with its own Pell pair), and that costs 3 more.

Status: PROVED-informal. Branches (b) and (c) OPEN (no construction, no kill).

## P.8 Open problems (exact reformulations of question (c))

- **Q-eval.** Is there a rank-2 Pell-shape system whose type-(B) generic part defines {(z_1,z_2) : f(z_2) | ε^{z_1} − 1} for some nonconstant f, on a Zariski-dense set? This relation is consistent with Lemma 2.1, Lemma II.1, Theorem A.1 and Theorem A:
  - it is periodic in z_1 for fixed z_2;
  - it is finite in z_2 for fixed z_1.
  So none of them kills it. If it exists, BLIN_4 ⊇ "two free integers + polynomial ops + the predicate m | ε^n − 1". By P.5 it cannot come from a local polynomial gadget.
- **DLOG_2 (the residual decision problem for type (B)).** Given B, R as in P.1–P.2 plus PolyLin conditions on z, decide ∃z ∈ Z²: R(z) ∩ ⟨ε mod B(z)^4⟩ ≠ ∅.
  - It contains PolyLin_2, hence existence of integer points on affine plane curves.
  - It contains the fixed-unit analogue of Part A's channel II (BilinearThreeLeftUnknowns).
- **Barrier.** BLIN_4 ⊇ HTP_Z(3) (TF Part III). So a decidability proof of the "local + band" relations requested in (c) would decide HTP_Z(3). That is a named open problem, so the no-go side cannot be completed with present tools. What can be completed is family-wise kills: P.3, P.5, P.6 and P.7 are those kills.

## Prior art

- Internal (all read): P Lemma 2.1, Cor 3.3, §7; TF Lemma II.1, Thm II.2, Prop II.3, R8; BilinearThreeLeftUnknowns Thm A.1 and channel II.
  - P.1 makes II.1's modulus explicit.
  - P.2 and P.3 are elementary consequences.
  - P.5, P.6 and P.7 are not in these files.
- Literature, quoted only: generalized CRT; Schur 1912 (prime divisors of polynomial values); Frobenius congruence in quadratic fields.
- P.5 resembles results on orders of units modulo polynomial values, and Hensel image counting is standard. I found no statement of P.5 in this form, but did not run a literature search on it. Not claimed as new beyond this repository.


# Part S. BLIN_4 from the decidability / structure side

Informal proofs, not audited. Notation is that of FewLeftUnknownsThreeToFive Part III §3 (cited "III"), transported to P³ (and to P^{r−1} where the argument is r-free). For an instance (after the loop over g | content(c), c ≠ 0): ρ = generic rank of M(x) = Σ x_iA_i; m_k = D·m_k' the ρ-minors; Z_1 = V(m_k') ⊂ P^{r−1}, now of codimension ≥ 2 (for r = 4: a curve plus points, not a finite set); g'(P) = gcd m_k'(P); h_l = H·h_l', Z_e = V(h_l'), e(P) = gcd h_l'(P); C = gcd(D,H), D = CD_1, H = CH_1; J = (ρ+1)-minors of [M|c] through c; W = V(D_1) ∩ (V(H_1) ∪ Z_e).

**Top finding.** The decidable part of BLIN_r is dimension-free, and HTP never enters through the main stratum.
- (i) Theorem S.1. III Theorem 5 holds in every r: on the main stratum, if D_1 is a constant or κ·L^e, solvability is equivalent to ℓ-adic solvability at a finite computable set of primes. This is decidable.
- (ii) Theorem S.3. For r = 4 with W = ∅ and D_1 a quadric, the main stratum is decidable. Every degree-≤2 case either reduces to finitely many BLIN_3 plane instances or is decided outright. The rank-4 case is a Hasse principle, via Cao–Huang's arithmetic purity of strong approximation for affine quadrics in ≥ 4 variables (quoted).
- (iii) Observation S.0. Theorem B (HTP(n) ≤ BLIN_{n+1}) always produces Case I instances, J = ±x_0^{a}·F(x_0,z) ≢ 0. So HTP(3) sits on a non-planar surface stratum of BLIN_4, not in the main stratum.
- Consequence (no-go for encodings, every r). An undecidability proof for BLIN_r must produce one of the following:
  - a Case I hypersurface (a genuine polynomial equation);
  - a main stratum whose denominator D_1 has ≥ 2 non-proportional linear factors or degree ≥ 3;
  - a main stratum with a quadric D_1 and W ≠ ∅;
  - a quadric D_1 of rank ≤ 3 in the cases flagged below.

  A single pin x_0w = 1 together with divisibilities and no equation can never be r.e.-hard.

---

## R0. Observation S.0 (where Theorem B lands). PROVED

Theorem B instance (FewLeftUnknowns): right unknowns w_μ, deg μ ≤ δ−1 (n_w of them); rows x_0w_1 = 1, chain rows x_0w_μ − x_iw_{μ'} = 0, and the final row.
- Rows 1–2 form a lower-triangular n_w×n_w block with diagonal x_0. So ρ = n_w, and D contains x_0^{n_w}.
- Expanding det[M|c] along c = e_1 and solving the chain over Q(x) (w_μ = μ(x)w_1/x_0^{deg μ}) gives J = ±x_0^{n_w−δ}·F(x_0,x_1..x_n), where F is the homogenisation of the HTP polynomial.
- So J ≢ 0 (Case I), and every solution lies on V(F) (x_0 = 0 is excluded by row 1). For n = 3 and δ ≥ 2 this is a non-planar surface in P³. ∎
- Same check for III Theorem 3 (PrimRep G(x) = ±m). Generic P solves the rows over Q, so J ≡ 0 (Case II), and the Lemma 1 row contributes G to D_1. PrimRep therefore lives in the main stratum with deg D_1 = deg G.

## R1. Theorem S.1 (Hasse principle on the main stratum, every r ≥ 2). PROVED-informal

Case II (J ≡ 0). Let B be the finite computable set of primes consisting of:
- the primes of κ and of d (below);
- all ℓ ≤ N_1, where N_1 is a computable bound with the following property: for ℓ > N_1 and every P̄ ∈ P^{r−1}(F_ℓ), not every F_ℓ-line through P̄ lies in Z_1 mod ℓ;
- the primes where Z_1 mod ℓ has dimension > r−3. There are finitely many, by generic flatness of the closure of Z_1 in P^{r−1}_Z.

- (a) If D_1 = d is constant, then a main-stratum solution exists iff for every ℓ ∈ B there is a primitive P_ℓ ∈ Z_ℓ^r with g'(P_ℓ) ≠ 0 satisfying (⋆) D_1g' | H_1e ℓ-adically.
- (b) The same holds if D_1 = κL^e with L a primitive linear form.
- Both conditions are decidable: Th(Q_ℓ) is decidable (Ax–Kochen–Ershov; quoted as in III).

*Proof of (a).* Necessity is clear.

*Local data.* The ℓ-adic solution set S_ℓ is open and stable under unit scaling. It is open because v_ℓ(g') is locally constant where g' ≠ 0, and {v_ℓ(H_1e) ≥ j} is clopen. Choose k_ℓ with P_ℓ + ℓ^{k_ℓ}Z_ℓ^r ⊆ S_ℓ.

*Base point.* By CRT, pick a primitive P_0 ∈ Z^r with P_0 ≡ P_ℓ mod ℓ^{k_ℓ} (ℓ ∈ B), D(P_0) ≠ 0 and P_0 ∉ Z_1. This is possible because primitive vectors in a congruence class are Zariski dense. Put G_0 = g'(P_0) ≠ 0 and T = {ℓ ∉ B : ℓ | G_0}, a finite set.

*Direction.* Fix a basis (P_0, e_2..e_r) of Z^r and take R = Σ b_ie_i with gcd(b) = 1, so that span(P_0,R) is saturated. Require:
- (1) Λ := P(span(P_0,R)) misses Z_1 over Q̄. Lines through P_0 ∉ Z_1 that meet a set of dimension ≤ r−3 form a family of dimension ≤ r−3 in the P^{r−2} of directions, so this is a nonempty Zariski-open condition on b.
- (2) Λ ⊄ V(D). Also Zariski open.
- (3) For each ℓ ∈ T, Λ mod ℓ ⊄ Z_1 mod ℓ. This is possible since ℓ ∉ B: some F_ℓ-line through P̄_0 is not contained in Z_1 mod ℓ. Prescribe b mod ℓ accordingly.

These conditions combine: congruence classes intersected with a Zariski-open set and gcd(b) = 1 still contain points.

*On Λ.* The binary forms f_k(s,t) = m_k'(sP_0+tR) have no common zero in P¹(Q̄). By Lemma A.2, gcd_k f_k(s,t) | E_Λ for primitive (s,t), and the value depends only on (s,t) mod Q_{E_Λ}. Impose congruences on (s,t):
- ℓ ∈ B: s ≡ 1, t ≡ 0 mod ℓ^{k_ℓ}. Then P ≡ sP_0 ∈ S_ℓ.
- ℓ | E_Λ, ℓ ∉ B ∪ T: (s,t) ≡ (1,0) mod ℓ. Then P ≡ P_0 ∉ Z_1 mod ℓ, so v_ℓ(g'(P)) = 0.
- ℓ ∈ T: choose (s,t) mod ℓ with sP_0+tR ∉ Z_1 mod ℓ. Possible by (3) and ℓ > N_1: a nonzero binary form of degree ≤ ρ has ≤ ρ roots.

*Conclusion.* The admissible class contains infinitely many primitive (s,t); drop the finitely many roots of D|_Λ. Then P = sP_0+tR is primitive (saturated basis) and has rank ρ.
- (⋆) holds at ℓ ∈ B by openness.
- At ℓ ∉ B, v_ℓ(d) = 0 and v_ℓ(g'(P)) = 0, so the left side of (⋆) is an ℓ-adic unit. ∎

*Proof of (b).* From the local data put d = Π_{ℓ∈B} ℓ^{v_ℓ(L(P_ℓ))}, perturbing so that L(P_ℓ) ≠ 0, and replace P_ℓ by u_ℓP_ℓ with L(u_ℓP_ℓ) = d (u_ℓ a unit). Work in the affine lattice {L = d} ∩ Z^r with P_0 + tR, L(R) = 0.
- Primitivity: gcd(P) | L(P) = d, so it is a condition at B-primes only, and t ≡ 0 mod ℓ^{k_ℓ} keeps it.
- Directions R ∈ ker L: the lines through P_0 that meet Z_1 form a family of dimension ≤ r−3 inside P(ker L) ≅ P^{r−2}. The mod-ℓ choice for ℓ ∈ T is made the same way.
- Replace Lemma A.2 by the one-variable resultant: f_k(t) = m_k'(P_0+tR) have no common root, so gcd_k f_k(t) | R_Λ ∈ Z∖0, periodically in t.
- At ℓ ∉ B: v_ℓ(D_1(P)) = v_ℓ(κd^e) = 0. The rest is as in (a). ∎

*Remarks.*
- (a) is also the special case U = A^r ∖ cone(Z_1) of arithmetic purity of strong approximation for affine space (Wei; Cao–Xu Prop 3.6; Ekedahl's infinite CRT), quoted in Cao–Huang 1906.06967 §1.1. The line proof above is self-contained.
- Status relative to III. For r = 3 this is III Theorem 5. The new points are that the proof is dimension-free and that the containment Λ mod ℓ ⊂ Z_1 mod ℓ is handled at primes dividing g'(P_0). For r = 3 this containment cannot happen (Z_1 mod ℓ is finite); from r = 4 on it can.
- K2. Restricted to lines, this is Lemma 2.1 periodicity. It contains no exponential channel, so it is consistent with Lemma II.1 and Theorem A.1. Theorem A is the case r = 2. Theorem B instances are Case I (R0), so there is no clash with undecidability for r ≥ 12.

## R2. Lemma S.2 (bounded denominators; linear factors give planes). PROVED-informal

- (i) If W = ∅ then D_1(P) | N for a computable N ≠ 0 at every main-stratum point. This is III Prop 5(c) with no change: the forms D_1 and {H_1h_l'} have no common zero in P^{r−1}(Q̄), so N·x_i^K lies in their ideal, and D_1(P) | H_1(P)e(P).
- (ii) r = 4, W = ∅, D_1 = κL_1^aL_2^b with L_1, L_2 independent. Every main-stratum point lies on one of the finitely many planes Π_{d_1:d_2} = {d_2L_1 = d_1L_2}, with d_1d_2 | N. The restriction of the instance to a rational plane is a BLIN_3 instance (basis of the saturated rank-3 lattice), computable. So this stratum ≤_m finitely many BLIN_3 instances. Two cases for a plane:
  - Π contains no curve component of Z_1. Then the plane instance has D_{1,Π} | κ'L^{a+b} (L_2|_Π ∝ L_1|_Π, and extra common factors of h'|_Π only help). Its main stratum is decided by III Thm 5(b). Its remaining points are curve strata in Π (III Thm 6).
  - Π contains a curve component of Z_1 (finitely many such planes). Then g'|_Π acquires a common factor, D_{1,Π} rises in degree, and only the general BLIN_3 problem remains.
- (iii) Three or four independent linear factors with W = ∅ give lines or points: BLIN_2 (Theorem A) or finite checks. Decidable.

## R3. Theorem S.3 (quadric denominator, r = 4, W = ∅). PROVED-informal modulo quoted theorems

Case II, W = ∅, D_1 = κQ with Q a Q-irreducible quadratic form in 4 variables. By S.2(i), Q(P) = δ with δ in a finite computable set. Fix δ, put X_δ = {Q = δ} ⊂ A⁴, Y_δ = X_δ ∩ cone(Z_1), and let B contain the primes of 2κδ·disc and of N.

- **Rank 4, indefinite: decidable, by a Hasse principle.** A solution with Q(P) = δ exists iff X_δ(R) ≠ ∅ and, for every ℓ ∈ B, there is P_ℓ ∈ X_δ(Z_ℓ) with g'(P_ℓ) ≠ 0 satisfying (⋆)_ℓ.
  - *Proof.* Y_δ has codimension 2 in X_δ, since Z_1 is a curve or points. Let U = X_δ ∖ Ȳ_δ (Ȳ_δ the closure over Z, enlarged by V(D) mod one auxiliary prime ℓ_0 to force D(P) ≠ 0). U(Z_ℓ) ≠ ∅ for ℓ ∉ B after enlarging B finitely: X_δ mod ℓ is smooth with ~ℓ³ points, Y_δ mod ℓ has O(ℓ), then Hensel.
  - Cao–Huang [1906.06967, Thm 1.6(ii)]: for n ≥ 4 and q isotropic at ∞, every open subset of {q = a_0} with complement of codimension ≥ 2 satisfies strong approximation off ∞. Hence X_δ(Q) meets the adelic open set Π_{ℓ∈B} S_ℓ × Π_{ℓ∉B} U(Z_ℓ).
  - Such a point is integral, primitive (ℓ | P ⇒ ℓ² | δ), lies in S_ℓ at B, and has v_ℓ(g') = 0 at ℓ ∉ B. So (⋆) holds everywhere. ∎
  - This covers Q-anisotropic Q, which has no rational lines or unipotents. For Q-isotropic Q a self-contained proof via the lines P_0 + tv ⊂ X_δ (Q(v) = 0, B(P_0,v) = 0) works when P_0^⊥ is Q-isotropic; it fails on the two-sheeted hyperboloid, which is why the quoted theorem is used.
- **Rank 4, definite.** X_δ(Z) is finite: enumerate. Decidable.
- **Rank 3** (Q = q'(L_1,L_2,L_3), radical K of rank 1). In adapted coordinates X_δ = S_δ × A¹, with S_δ : q'(x_1,x_2,x_3) = δ.
  - Definite q': finitely many s, so finitely many fibre lines, so BLIN_2 on their 2-dimensional spans (Theorem A). Decidable.
  - Indefinite q': split Y_δ into vertical lines {s_j}×A¹ and components that are quasi-finite over S_δ. By spreading out, quasi-finiteness persists mod ℓ for ℓ ∉ B.
    - Pick s ∈ S_δ(Z), local at B, off the curve π(Y_δ) (a Zariski-open condition, imposed at an auxiliary good prime), and with s ≢ s_j mod 𝔩 for all ℓ ∉ B. This is APSA with Brauer–Manin obstruction for S_δ ∖ {s_j}: Cao–Huang Rem. 1.8(1). Br(S_δ ∖ {s_j}) = Br(S_δ) by purity, and the BM set is computable (Colliot-Thélène–Xu 2009, quoted).
    - The fibre {s}×Z then misses Y_δ over Q̄; the resultant bounds the gcd, and t is chosen mod ℓ | R_s as in S.1.
    - Decidable. Status PROVED-sketch: the BM computability is quoted, not reproved.
- **Rank 2** (Q = q(L_1,L_2), q an irreducible binary form). Write π = (L_1,L_2), K = ker π of rank 2. P lies on the affine plane A_{a,b} = {π = (a,b)} with q(a,b) = δ, and the planes Π_{a:b} ⊃ P(K) form a pencil.
  - q definite: finitely many (a,b), so S.2(ii) applies (BLIN_3 on finitely many planes).
  - q indefinite (disc a nonsquare): decide, by the binary-quadratic algorithm with congruences (Lemma A.3), whether q(a,b) = δ has a solution in each admissible class mod Π_{ℓ∈B} ℓ^{k_ℓ}π(Z_ℓ⁴). A nonempty class is infinite (a unit orbit), and its members are projectively distinct.
    - Only finitely many Π_{a:b} contain a curve component of Z_1, so pick (a,b) off them. Then A_{a,b} ∩ cone(Z_1) is finite.
    - Run the line argument of S.1(b) inside A_{a,b} with directions R ∈ K, including the mod-ℓ choice at ℓ | g'(P_0).
    - Decidable. Not a Hasse principle: the a² − 34b² = −1 example of FewLeftUnknowns applies to the (a,b) step.
- Rank 1 is κ'L², covered by S.1(b).

*Summary for (b).* With W = ∅ and deg D_1 ≤ 2, the BLIN_4 main stratum is decidable outright, except S.2(ii) and rank-2-definite. Those reduce to finitely many BLIN_3 plane instances, which are 5(b)-type unless the plane carries a curve of Z_1. The rank-4 Hasse argument is r-free: it applies to any quadric D_1 of rank ≥ 4 in any BLIN_r.

**OPEN (degree 2 with W ≠ ∅).**
- D_1 = κL_1L_2: the proof of S.1(b) needs d_1/d_2 to be an S-unit approximating the ℓ-adic ratios L_1(P_ℓ)/L_2(P_ℓ) at all ℓ ∈ B simultaneously. S-units are not dense in Π_{ℓ∈B} Q_ℓ^×, so the method stops. No counterexample to the Hasse principle constructed. Shape: x_1x_2·g' | Φ(x), Markoff–Hurwitz type.
- D_1 = κQ: Q(P) unbounded, "Q(P) | H_1(P)e(P)". OPEN.

## R4. Barrier map for r = 4. Reductions PROVED; the open-ness claims are literature status

Every item below ≤_m BLIN_4, so an algorithm for BLIN_4 decides each.
1. **HTP_Z(3)** (Theorem B). Lives in Case I on the surface V(F) (R0). This is the honest barrier. Decidability of HTP_Z in 3 (indeed in 2) unknowns is open. The known undecidability thresholds are Sun's 11, a 9-unknown preprint, and Sun–Xie 2612.00568 (HTP_Z(5), preprint; per LOG-W4). HTP_Z(3) contains:
   - sums of three cubes for every k, not only cube-free (k = 114 etc., open to my knowledge);
   - integral points on every affine cubic, quartic, … surface (log CY / log general type);
   - Sun's conjecture "∃³ over squares undecidable" (Part H).
2. **PolyLin_3** (Pinning L1.1, PolyLin_n ≤ BLIN_{n+1}). Three free integers with polynomial equations, divisibilities and gcd-divisibilities ⊇ HTP_Z(3).
3. **PrimRep of quaternary forms** (III Thm 3, n = 4). It lives in the main stratum with D_1 = G. Examples:
   - primitive sums of four cubes x³+y³+z³+w³ = m. Demjanenko settles m ≢ ±4 mod 9; m ≡ ±4 mod 9 is open in general (quoted). Expected-true, so a barrier to proof, not hardness;
   - integral points on quaternary cubic/quartic threefolds G = m.
   
   Quadratic G is decidable (S.3), as it should be.
4. **Integral points on affine 3-folds** of the form G(x) = m and on blow-up variants (W ≠ ∅: x_1x_2x_3x_4 | Φ type).
5. **BLIN_3 itself**, hence curve strata (effective Mordell and Siegel) and three cubes for cube-free k.

**Honest barrier statement.** Deciding BLIN_4 decides HTP_Z(3) and PolyLin_3. A proof that BLIN_4 is decidable would therefore settle the existence of integer points on all affine surfaces, including the three-cubes problem for every k, and on all affine plane curves (effective Siegel). With present tools only the undecidability direction is open-ended.

## R5. BLIN_4 versus BLIN_3. PROVED-informal (the decomposition), barrier statements PROVED

- (d1) BLIN_3 ≤_m BLIN_4 (A_4 = 0). Sandwich: BLIN_3 ≤_m PolyLin_3 ≤_m BLIN_4 ≤_m PolyLin_4 (Pinning L1.1 twice).
- (d2) **Plane strata are exactly BLIN_3.** For any rational plane Π ⊂ P³, restricting a BLIN_4 instance to Π is a BLIN_3 instance (basis of the saturated lattice of Π), computable. Conversely every BLIN_3 instance arises this way.
- (d3) **Curve strata add nothing.** III Thm 6 reduces a curve stratum to rational points of the normalisation with local conditions and integrality along E⁺. That reduction is intrinsic to the curve (normalisation and local intersection multiplicities with the minors), so a curve in P³ gives the same class of problems as curves in P² (every curve is birational over Q to a plane curve). Same status as III Thm 6: genus 0 decidable, genus 1 decidable if E⁺ ≠ ∅, otherwise conditional.
- (d4) **Decomposition.** For an instance I, the following are computable from I:
  - Case I: the components of V(J). Case II: the main stratum, the components of V(D), and Z_1.
  - Recursion on rank inside V(D) and Z_1, as in III Thm 4.

  Hence
  BLIN_4 ≤_T BLIN_3 ⊕ CURVE ⊕ MAIN_4^{res} ⊕ SURF_4,
  where:
  - MAIN_4^{res} is the main-stratum problem with D_1 outside S.1/S.3 (deg D_1 ≥ 3; or ≥ 2 non-proportional linear factors with W ≠ ∅; or a quadric with W ≠ ∅);
  - SURF_4 is the Heger problem on a Q-irreducible non-planar surface S ⊂ P³: find primitive P ∈ S(Z) with rank M(P) = ρ_S and the divisibility, the restricted analogue of (⋆).
  
  Lower bounds: HTP_Z(3) ≤_m SURF_4 (R0) and PrimRep_4 ≤_m MAIN_4^{res}. So both new summands are at least as hard as known open problems, and neither is known to reduce to BLIN_3.
- (d5) **Consequence.** BLIN_4 ≤_T BLIN_3 would need SURF_4 ≤_T BLIN_3, in particular HTP_Z(3) ≤_T BLIN_3. The only known upper bound for BLIN_3 is PolyLin_3, which contains HTP_Z(3), so this is not excluded. No reduction of HTP_Z(3) or PrimRep_4 to BLIN_3 is known. Status of "BLIN_4 ≡_T BLIN_3": OPEN.
- (d6) **Why no linearisation of surface strata.** Homogeneous bilinear rows cannot link different degrees: a proportionality chain v^{(e)} = λ_eμ(x) gives an independent λ_e for each degree, and a linking row would need a constant coefficient. So forcing x onto a non-planar hypersurface requires a pin x_0 = ±1, which costs one left unknown (Theorem B). Pulling a surface stratum back along a parametrisation P² ⇢ S runs into the unbounded gcd of φ(Q) near base points. Not killed, not achieved.
  - Side lemma, PROVED: columns of forms of a common degree d_k ≥ 1 per column are free on primitive x (Pinning L3.1 per column, λ_k replaces y_k).

## Killed / smaller
- KILLED as stated: "lines avoiding Z_1 everywhere" in the naive form of III Thm 5's proof for r ≥ 4. Λ mod ℓ ⊂ Z_1 mod ℓ can happen at primes dividing g'(P_0). The repair (choose the direction mod ℓ for ℓ ∈ T) is in S.1.
- Self-contained line proof of S.3 rank 4 (isotropic case): works only when δ^⊥ is Q-isotropic. Fails on the two-sheeted hyperboloid (signature (3,1), δ < 0: no real lines). Replaced by Cao–Huang.

## Prior art
- Cao–Huang, arXiv:2003.07287 (geometric sieve for affine quadrics, n ≥ 3) and Cao–Huang–Zhang, arXiv:2509.23320. Local; read the abstracts only. They give the quantitative version and are not needed here.
- Quoted, not reread: Heger/Smith; Lemma A.2/A.3; Ax–Kochen–Ershov; Colliot-Thélène–Xu (Compositio 2009) for the BM set of ternary affine quadrics; Ekedahl's infinite CRT; Wei and Cao–Xu (APSA for A^n); Demjanenko (four cubes); Sun (11 unknowns).
- Repo: III Part III Thm 4–6 (r = 3). Its line "r = 4: nothing new on decidability" is superseded by S.1 and S.3.


# Part H. Where BLIN_4 sits relative to HTP with few unknowns; literature; conditional results

Informal proofs, not audited. Notation as in [FewLeftUnknownsPinning/Proof.md](../FewLeftUnknownsPinning/Proof.md) ("P") and [FewLeftUnknownsThreeToFive/Proof.md](../FewLeftUnknownsThreeToFive/Proof.md) ("T"). HTP_Z(n) / HTP_N(n): solvability of one polynomial equation in n unknowns over Z / N. PolyLin_n = "HTP_Z with n nonlinear unknowns plus any number of unknowns that occur linearly (systems)". The name I use for it is LinHTP_Z(n).

Primary sources: Sun–Xie (Hexagon 2612.00568); Sun, arXiv 1704.03504 (Sci. China 2021) and 2609.01594; Matiyasevich–Robinson 1974 (arXiv 0802.1052, English translation); Gasarch, arXiv 2104.07220.

---

## H.0 Top finding: BLIN_3 with order on the right unknowns is undecidable, unconditionally

**Theorem H.4.** Define BLIN_r^{ord} as BLIN_r with, in addition, finitely many linear inequalities G y ≥ g on the right unknowns. G and g are integer matrices that are **constant** (they do not depend on x). Then:
- (i) BLIN_3^{ord} is undecidable.
- (ii) BLIN_3 is also undecidable once a fixed number m of rows of the form x_0·(l·y) = s_1² + s_2² + s_3² + s_4² are added. Here l is a constant vector and the s_j are right unknowns. This is exactly the quadratic-row shape of T Part IV R3, and m depends only on a fixed universal r.e. set.

Both statements are unconditional. (i) rests on Matiyasevich–Robinson 1974, and (ii) on that plus Lagrange's four-square theorem.

*Source.* Matiyasevich–Robinson, "Two universal 3-quantifier representations of r.e. sets" (1974; arXiv 0802.1052), Theorem 1, formula (1). Every r.e. R ⊆ N can be written as

  a ∈ R ⟺ ∃b ∃c ∧_{ν=1}^{n} ∃d_ν [P_ν(a,b,c) < D_ν(a,b,c)·d_ν < Q_ν(a,b,c)],

with b, c, d_ν ∈ N and n, P_ν, D_ν, Q_ν fixed for R. I checked from the text that each d_ν is quantified separately: see "& ∃d" in (1), and the proof of Theorem 1 via (18), (19) and F5, F6.

*Construction (for fixed a).*
- Left unknowns: x_0, x_1 = b, x_2 = c.
- Right unknowns: w_μ for the monomials μ in (x_1, x_2) up to the maximum degree (w_0 is the unit), and, for each ν, v_{ν,μ} for μ of degree ≤ deg D_ν, with v_{ν,0} =: d_ν.
- Rows:
  - x_0 w_0 = 1.
  - For μ ≠ 0, pick i with μ_i ≥ 1 and add x_0 w_μ − x_i w_{μ−e_i} = 0.
  - Similarly x_0 v_{ν,μ} − x_i v_{ν,μ−e_i} = 0.
  - Then x_0 = ±1, w_μ = x_0^{|μ|+1} μ(b,c), and v_{ν,μ} = x_0^{|μ|} μ(b,c)·d_ν.
- Inequalities, all with constant coefficients:
  - w_0 ≥ 1 (so x_0 = 1);
  - w_{e_1} ≥ 0 and w_{e_2} ≥ 0 (so b, c ∈ N);
  - d_ν ≥ 0;
  - P_ν(w) + 1 ≤ Σ_μ D_{ν,μ} v_{ν,μ} ≤ Q_ν(w) − 1, where P_ν(w) is P_ν(a,·,·) with each monomial μ replaced by w_μ.
- Solutions correspond exactly to MR witnesses (b, c, d). Take R non-recursive.

For (ii), replace each inequality L(y) ≥ g by x_0(L(y) − g·w_0) = Σ_j s_j². The global flip (x, y) ↦ (−x, −y), with s fixed, preserves every row, so we may take x_0 = 1. ∎

Status: **PROVED-informal** (this is an encoding of a published theorem). K2:
- Lemma 2.1, Lemma II.1, Theorem A.1 and Theorem A all concern equality systems, where solvability is local (Heger). Order is archimedean, so there is no conflict.
- BLIN_2^{ord} is not claimed. The MR form needs two free naturals plus constants, and form pinning (P Lemma 3.1) would use up one of the two variables. BLIN_2^{ord}: OPEN.

Prior art:
- The repository has no BLIN variant with order on the right unknowns (grep of FewLeftUnknowns*, ThreeToFive Part IV).
- T Part IV R3 has BLIN_5 plus 1 four-square row, CONDITIONAL on Sun–Xie, and BLIN_4 plus 2 rows, conditional and resting on an unaudited variant.
- (ii) improves both to **BLIN_3 + O(1) rows, unconditional**. The price is more rows: m is about 3n + 2, a fixed constant for a universal R.

**Reading.**
- With **two** free integers, an anchor and free divisibility, undecidability needs nothing beyond the ability to say "the interval (P, Q) contains a multiple of D" (MR). That is a single archimedean comparison per atom.
- The whole BLIN_3/BLIN_4 question is therefore whether those interval atoms can be simulated **locally**. Only the divisibility atoms of MR are local: F3 in (18) is exactly K^{κ+1} | b. In BLIN every inequality must be paid for by global coordinates (P Cor 2.2, sign at ≥ 1 left unknown).
- The precise reformulation: BLIN_4 is undecidable if the n archimedean atoms of an MR representation can be certified with **one** extra left unknown. That would give anchor + b + c + 1 = 4.
- KILLED sub-route: a divisor test N | r² + 1 (T Lemma N1) cannot certify the sign of a quantity linear in right unknowns. N would contain a right unknown inside a divisor, which makes the quotient times the right unknown a product of right unknowns.

---

## H.1 BLIN_4 ≤ HTP_Z(k): the smallest k

**Theorem H.1.**
- (a) BLIN_4 ≤_m HTP_Z(5), CONDITIONAL on Sun–Xie (Hexagon 2612.00568, Thm 1.1 / Cor 1.1).
- (b) BLIN_4 ≤_m HTP_Z(9), CONDITIONAL on Sun 2609.01594.
- (c) BLIN_4 ≤_m HTP_Z(11), unconditional (Sun, Sci. China Math. 2021).

*Proof.* BLIN_4 is r.e. Each cited theorem gives a universal Diophantine representation, so HTP_Z(k) is m-complete for r.e. sets. ∎ This holds trivially for every r.e. problem.

**x-preserving version (a Diophantine definition of the solution set).** For a BLIN_4 instance I let S_I = {x ∈ Z^4 : ∃y M(x)y = c}. Let j be the least number such that S_I = {x : ∃w ∈ Z^j F_I(x,w) = 0} with F_I computable from I.
- **Lower bound j ≥ 1.** The set {(x_1,x_2) : x_1 | x_2} (anchor x_0 = 1, which is BLIN_3 ⊆ BLIN_4) is not the zero set of a polynomial. Such a polynomial would vanish on (a, ka) for all a, k, hence vanish identically.
- **Upper bound j ≤ 5**, CONDITIONAL on Sun–Xie (≤ 11 unconditionally).
  - f(z) = z(2z + 1) maps Z → N injectively: f(z) = f(w) gives (z − w)(2(z + w) + 1) = 0.
  - Composing with the Cantor pairing gives an integer-valued polynomial π: Z^4 → N that is injective.
  - Apply the universal representation to U = {⟨I, π(x)⟩ : x ∈ S_I} and clear denominators.
  - So BLIN_4 ≤_m HTP_Z(9) **preserving x** (conditional).
- **Elementary elimination (no MRDP) is not uniform.**
  - Smith's form of Heger's criterion says A(z)u = b(z) is solvable iff d_k(A) = d_k([A|b]) for every k. Requiring every k removes any need for "≠ 0".
  - So the condition is a conjunction of ideal memberships h ∈ (m_1, ..., m_K)Z, one per pair (k, minor through b).
  - Lemma H.1.1 below prices each membership at 3 unknowns, independently of K. The number of memberships is unbounded, though.
  - Sun–Xie's own multi-divisibility merger (Cor 3.1, eq. (3.2)) needs the divisors to be pairwise coprime outside a finite prime set. It does not merge arbitrary divisibilities.
  - Status: no uniform elementary j is known. OPEN, and I believe it is the wrong question: every uniform bound comes from universality.

**Lemma H.1.1 (binomial-basis gcd).** Let m_1 ≠ 0 and m_2, ..., m_K be integers, and put F(s) = Σ_{i≥2} m_i·C(s, i−2). Then some s ∈ Z has gcd(m_1, F(s)) = gcd(m_1, ..., m_K). Hence, with D = (K−2)! and G = D·F ∈ Z[m][s]:

  gcd(m_1..m_K) | h ⟺ ∨_i ∃ s, v, q: D h − v·G_i(s) = q·D m_i,

where G_i is built in the same way with m_i in the role of m_1. This is one polynomial equation in s, v, q (take the product over i).

*Proof.*
- Dividing by g = gcd(m_1, ..., m_K) reduces to the case g = 1.
- Fix p | m_1. Not all m_i (i ≥ 2) are ≡ 0 mod p. The finite differences give m_{j+2} = Δ^j F(0), so some s_p ∈ {0, ..., K−2} has p ∤ F(s_p).
- By Lucas' theorem, C(s, j) mod p depends only on s mod p^e once p^e > K. CRT over the primes dividing m_1 gives one s that works for all of them.
- (⇐) h ∈ (m_i, F(s)) ⊆ (m_1, ..., m_K).
- (⇒) Choose i with m_i ≠ 0 and s as above. ∎ PROVED-informal.

**Is k = 4 possible?** BLIN_4 ≤_m HTP_Z(4) holds if HTP_Z(4) is m-complete, or if BLIN_4 is decidable. Both are open. So determining the least k is at least as hard as settling HTP_Z(4) or BLIN_4. OPEN.

## H.2 HTP_Z(k') ≤ BLIN_4: the largest k'

**Proposition H.2.** The following reduce to BLIN_4:
- HTP_Z(3), and more generally LinHTP_Z(3) = PolyLin_3 (P Lemma 1.1; known);
- PrimRep_4 (T Part III);
- **Pell-conic HTP_Z(4):** ∃(Y, U, z_1, z_2) ∈ Z^4 with Y² − (A_0² − 1)U² = 1 and P(Y, U, z_1, z_2) = 0, together with any polynomial divisibilities and gcd-divisibilities, for A_0 ≥ 2.

*Proof of the last.* Replace P by P(Y,U,z)·P(−Y,−U,z). The conic is invariant under (Y,U) ↦ (−Y,−U), so solvability is unchanged, and the new datum is even in (Y,U). Apply P Cor 3.3. ∎ PROVED-informal. The evenness hypothesis of Cor 3.3 is free for single equations. For divisibility data, evenize each atom in the same way.

**Full HTP_Z(4) ≤ BLIN_4:** OPEN. Homogenising needs a fifth coordinate or a pin, and the pin uses up a variable.

**Exact position (sandwich).**
- HTP_Z(3) ≤ LinHTP_Z(3) ≤ BLIN_4 ≤ LinHTP_Z(4) ≤_x HTP_Z(9) (≤_x means x-preserving; the last step is conditional).
- BLIN_4 ≡ "∃ primitive x ∈ Z^4: homogeneous PolyLin conditions", the projective form from T Part III. Whether BLIN_4 ≡ LinHTP_Z(3) is OPEN: the step BLIN_4 ≤ PolyLin_3 would need a fourth homogeneous coordinate to occur linearly.
- Name of the middle class: positive-existential (Z; +, ·, |) with 3 variables is contained in LinHTP_Z(3). LinHTP_Z(3) also has gcd-divisibilities, which by H.1.1 cost 2 extra nonlinear variables (s, v) in the (+, ·, |) language.

## H.3 Conditional undecidability of BLIN_4

**Theorem H.3.** BLIN_4 is undecidable if any of the following holds:
- (i) **Sun's Conjecture 1.1** (Sun 1704.03504, p. 7; Sci. China Math. 2021): "∃³ over the squares is undecidable", i.e. no algorithm decides whether P(x², y², z²) = 0 has integer solutions;
- (ii) HTP_Z(3) is undecidable;
- (iii) LinHTP_Z(3) (= PolyLin_3) is undecidable;
- (iv) Pell-conic HTP_Z(4) (H.2) is undecidable;
- (v) the n interval atoms of a Matiyasevich–Robinson representation (H.0) can be certified with one extra left unknown.

*Proof.* (i) ⇒ (ii), since P(x², y², z²) is a polynomial in three unknowns. Then (ii) ⇒ (iii) ⇒ BLIN_4 by P Lemma 1.1. (iv) follows from H.2, and (v) from H.0. ∎ PROVED-informal.

- **(i) is the only explicit, named, published hypothesis I found.** It is a decidability conjecture, not a classical number-theoretic one.
- I found no route from Schinzel H, Bunyakovsky or Artin to BLIN_4.
- (H_R) of T Part I concerns an exponential sequence. Hypothesis H (polynomials) does not imply it, and (H_R) gives r = 5, not r = 4.
- Status of Schinzel / Artin ⇒ BLIN_4: no implication found (OPEN / no route).

Contrapositive (barrier): if BLIN_4 is decidable, then all of the following are decidable:
- HTP_Z(3), hence sums of three cubes for every k;
- HTP_Z(2) (integer points on all plane curves, beyond effective Siegel);
- Sun's ∃³ over the squares;
- primitive representation by quaternary forms.

## H.4 Literature (b)

| result | source | status |
|---|---|---|
| HTP_N(9) undecidable | Matiyasevich 1975, proof in Jones 1982 | published |
| HTP_Z(11) | Sun, Sci. China Math. 2021 (1704.03504) | published |
| HTP_Z(9), HTP_N(8) | Sun 2609.01594 | preprint |
| **HTP_N(4), HTP_Z(5)** | Sun–Xie, Hexagon 2612.00568 (abstract and Thm 1.1 read) | preprint, 65 pp, unaudited |
| Mixed prefixes: ∃^5 with bounded ∀ undecidable over Z, and others | Sun 2021 (via Gasarch §7.1) | published |
| ∃∃∀ with ∀ bounded undecidable over N | Matiyasevich 1972 (via Gasarch) | published |
| **∃b∃c ∧∃d [P < Dd < Q] universal** (2 nonlinear unknowns + interval atoms) | Matiyasevich–Robinson 1974 (read) | published |
| Decidable: HZ(d,1), HZ(1,n), HZ(2,n) for all n (degree 2, Siegel 1972 / Grunewald–Segal), HN likewise | Gasarch Thm 4.2 | published |
| HZ(3,2) open. Decidable for absolutely irreducible cubics in 2 unknowns (Baker–Coates; Poulakis) | Gasarch §4.3 | published |
| HTP in 2 unknowns, 3 unknowns, and over Z with 4 unknowns: **decidability open**; no decidability result for 3 unknowns beyond degree 2 and special shapes | Gasarch; Matiyasevich surveys | — |
| Sums of three cubes: decidability unknown | Gasarch §5.2 | — |
| HTP_N restricted to cubic equations undecidable (degree, not unknowns) | Rosko 2510.00759 (v6) | preprint, unverified |
| Existential theories with divisibility: ∃(Z,+,\|) decidable (Lipshitz; Bel'tyukov); EPAD with order NEXP-complete (LOW 2015; BCP 2606.14167); ∃(N,1,+,\|,P_2) open (Starchak); Rybalov 2026; Lipshitz over O_K; Martínez-Ranero 2611.05687 | T Part II R1, Part IV R1 (not redone) | — |
| Hexagon catalogue (1119 works) | only 2612.00568 concerns few unknowns. 2612.00279 (D = NP for binary languages, via Jones–Matiyasevich masking) and the HTP-over-fields papers (2612.00115, 2611.01263, totally real) are off target | scanned |

No source gives an undecidable fragment of LinHTP_Z(3) or LinHTP_Z(4) without order. No source proves any HTP_Z(3) or HTP_Z(4) fragment decidable beyond degree 2.

## Summary
- **H.4 / H.0 (top):** BLIN_3 with constant-coefficient order on the right unknowns, or with O(1) four-square rows, is undecidable, unconditionally (from MR 1974). PROVED-informal. The open BLIN_3/BLIN_4 problem is exactly the local (Heger) shadow of MR's interval atoms.
- H.1: k = 5 (conditional) / 11 (unconditional) via universality. In the x-preserving version, 1 ≤ j ≤ 5 (conditional). Gcd-divisibility costs 3 unknowns, independently of K (Lemma H.1.1). The least k is tied to open problems.
- H.2: k' ≥ 3. Pell-conic HTP_Z(4) ⊆ BLIN_4 by evenization. Full HTP_Z(4) is OPEN.
- H.3: BLIN_4 is undecidable, CONDITIONAL on Sun's Conjecture 1.1 (2017). No route from Schinzel, Bunyakovsky or Artin.


