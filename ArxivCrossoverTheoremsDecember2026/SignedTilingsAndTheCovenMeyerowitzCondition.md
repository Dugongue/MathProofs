# Signed tilings: decidability in every dimension and the Coven–Meyerowitz condition

## Headline

**Positivity, not the number of tiles, is what makes translational tiling undecidable.** If the translation multiplicities may be arbitrary integers (signed tilings), then for any number k of tiles in any Z^d it is decidable whether a periodic signed tiling exists (Theorem 2). For 0/1 multiplicities, Yang–Shen (arXiv 2612.28486) prove that two tiles in Z² are already co-RE-complete. In Z the picture is exact. A finite set A has a bounded signed complement **if and only if it satisfies the Coven–Meyerowitz condition (T1)**. For k tiles the same holds with A replaced by the gcd of the mask polynomials (Theorem 1). Hence genuine tiling = signed tiling + (T2), so (T2) is exactly the positivity obstruction. The limiting probability that a random m-set is a signed tile exists, is a positive rational for **every** m, and factors over the primes dividing m. For m = 6 it is 47/847, compared with 937/52514 for genuine tiles (Theorem 4).

Honest ranking: this is a clean classification with a short self-contained proof in dimension one and a sharp conceptual separation in dimension two. It does not settle a long-standing named conjecture. I would place it around **#30–#40** of the top 50, not in the top 20. The strongest single item is Theorem 1 together with Corollary 1.2.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Z, k tiles A_1,…,A_k. A bounded integer solution of Σ 1_{A_i} * a_i = 1 exists ⟺ a periodic one exists ⟺ G = gcd(A_1(x),…,A_k(x)) satisfies (T1). For k = 1 the signed complement is σ_N/P (explicit), and its least period is N_A = lcm(S_A) | every period | PROVED |
| 1.1 | Cyclic version: A signed-tiles Z_M ⟺ (T1) and N_A ∣ M. Signed tiling is decided within the time bound of Hu–Li–Wang–Wang–Wu–Zhu (arXiv 2612.27859, Thm 1.1) | PROVED |
| 1.2 | A tiles Z ⟺ A signed-tiles Z and A satisfies (T2). For |A| a prime power, signed tiling ⟺ tiling. {0,1,3,4,6,7} signed-tiles (period 18, explicit) but does not tile | PROVED (uses the necessity of (T2) for all m, as cited in 2612.27859) |
| 2 | Z^d, any k, any finitely supported integer kernels f_i, periodic integer g. Existence of periodic integer a_i with Σ f_i * a_i = g is decidable, with an explicit criterion (∗_k) built from the torsion closure of V(f̃_1,…,f̃_k). For g ≡ 1: a signed periodic tiling exists ⟺ M(1) = Z·(|F_1|,…,|F_k|) | PROVED (extends the repository note IntegerTilingDecidability, Theorem A, from k = 1 to all k; full proof below) |
| 3 | Classification table, by sign constraint × number of tiles × dimension. With 0/1 or nonnegative multiplicities, Z² is decidable for one tile and co-RE-complete from two. With signed periodic multiplicities, every case is decidable. The separating parameter is positivity | PROVED as an assembly of 1, 2 and cited theorems. Bounded-signed entries with k ≥ 2, d ≥ 2: OPEN |
| 4 | For every m ≥ 2, δ^±_m := lim_W P(random m-subset of [W] has a bounded signed complement) exists. It equals ∏_{p∣m} π_p(m), with each π_p(m) a positive rational given by a finite formula. π_p(p^e) = δ_{p^e} of 2612.28014. δ^±_6 = 47/847, and P(tiles ∣ signed tile) → 937/2914 for m = 6 | PROVED |
| 5 | No contradiction between the repository note's decidability theorem and Yang–Shen. The two concern different solution classes (signed vs 0/1), and Theorem 2 shows that the number of tiles is not the boundary in the signed class | PROVED (remark) |

---

### Notation used throughout

For a finite multiset A ⊂ Z with min A = 0, the mask is A(x) = Σ_{a∈A} x^a. Φ_d is the d-th cyclotomic polynomial and σ_N(x) = 1 + x + … + x^{N−1}. Following Coven–Meyerowitz (Tiling the integers with translates of one finite set, J. Algebra 212 (1999)), for any F ∈ Z[x] with F(1) > 0 put

- S_F = {q = p^j prime power, j ≥ 1 : Φ_q ∣ F};
- **(T1)** F(1) = ∏_{q∈S_F} Φ_q(1) (that is, F(1) = ∏_{q∈S_F} p_q);
- **(T2)** Φ_{q_1⋯q_r} ∣ F whenever q_1,…,q_r ∈ S_F are powers of distinct primes.

N_A = lcm(S_A), with lcm(∅) = 1.

A **signed complement** (signed tiling) of tiles A_1,…,A_k ⊂ Z^d is a tuple of integer-valued functions a_i: Z^d → Z with Σ_i 1_{A_i} * a_i = 1, where (f*a)(x) = Σ_u f(u) a(x−u). It is *bounded* or *periodic* if all a_i are. An N-periodic a: Z → Z is identified with the polynomial Σ_{0≤n<N} a(n)xⁿ. Then 1_A * a = 1 with period N ⟺ A(x)a(x) ≡ σ_N(x) mod (x^N − 1).

Two standard facts are used.

- (F1) Φ_{p^j}(1) = p, and Φ_d(1) = 1 for d > 1 not a prime power, so N = ∏_{q∣N, q>1 prime power} Φ_q(1).
- (F2) If distinct monic irreducibles Φ_{d_1},…,Φ_{d_r} divide F ∈ Z[x], then ∏Φ_{d_i}(1) divides F(1) (Gauss's lemma: F = ∏Φ_{d_i}·H with H ∈ Z[x]).

---

## 1. Signed tilings of Z

**Theorem 1.** Let A_1,…,A_k ⊂ Z be finite and nonempty, normalised to min A_i = 0. Let G ∈ Z[x] be the monic gcd of A_1(x),…,A_k(x) in Z[x]. The following are equivalent.

1. There are bounded a_i: Z → Z with Σ_i 1_{A_i} * a_i = 1.
2. There are periodic a_i: Z → Z with Σ_i 1_{A_i} * a_i = 1.
3. G satisfies (T1).

For k = 1 (so G = A) these are also equivalent to the following.

4. With N = N_A and P = ∏_{d∣N, d>1, Φ_d∣A} Φ_d, the polynomial B = σ_N/P lies in Z[x] and A·B ≡ σ_N mod (x^N − 1).

Moreover, N_A divides the period of every periodic signed complement of A.

*Remarks.* G is monic because each A_i is monic. G(1) > 0 because A_i has nonnegative coefficients and no positive real root, so neither has G. Unbounded integer solutions always exist for k = 1: solve a(n) = 1 − Σ_{t∈A, t>0} a(n−t) forwards and backwards from a(n) = 0 on a window. So boundedness is essential.

**Proof.**

*(1 ⇒ 2).* A bounded solution takes values in a finite set Σ. Let D = max_i max A_i. The configuration x(n) = (a_1(n),…,a_k(n)) ∈ Σ^k is valid iff every window x(n−D..n) satisfies one fixed local rule. Since Σ^k is finite, two windows of length D coincide: x(u−D+1..u) = x(v−D+1..v) with u < v. Repeat the block x(u+1..v) periodically. Every window of length D+1 of the result already occurs in x(u−D+1..v), so the periodic sequence is valid.

*(2 ⇒ 3).* Let the a_i have common period N and write h_i = A_i/G ∈ Z[x]. Then G·C ≡ σ_N mod (x^N−1), where C = Σ h_i a_i. Hence G·C = σ_N + (x^N−1)E. For each prime power q > 1 dividing N, Φ_q divides σ_N and x^N − 1, so Φ_q ∣ G or Φ_q ∣ C. Put X = ∏_{q∈S_G, q∣N} Φ_q(1) and Y = ∏_{q∣N, q∉S_G} Φ_q(1). By (F2), X ∣ G(1) and Y ∣ C(1). Evaluating at 1 and using (F1) gives G(1)C(1) = N = XY. So (G(1)/X)(C(1)/Y) = 1, and since G(1) > 0, G(1) = X. By (F2) again, X ≤ ∏_{q∈S_G} Φ_q(1), and this product divides G(1) = X. Hence G(1) = ∏_{q∈S_G}Φ_q(1), which is (T1). Equality also forces every q ∈ S_G to divide N. For k = 1 this gives N_A ∣ N, the final claim.

*(3 ⇒ 4 for k = 1, and the general construction).* Let N_0 = lcm(S_G) and P = ∏_{d∣N_0, d>1, Φ_d∣G} Φ_d. Then P divides σ_{N_0} = ∏_{d∣N_0, d>1}Φ_d, so B := σ_{N_0}/P ∈ Z[x]. By (F1), P(1) = ∏_{q∈S_G}Φ_q(1), which equals G(1) by (T1). We claim G·B ≡ σ_{N_0} mod (x^{N_0} − 1). Since x^{N_0} − 1 is separable, it suffices to compare values at every ξ ∈ μ_{N_0}.
- At ξ = 1: G(1)B(1) = G(1)·N_0/P(1) = N_0 = σ_{N_0}(1).
- At ξ ≠ 1 of order d: σ_{N_0}(ξ) = 0. B(ξ) = 0 unless Φ_d ∣ P, and in that case Φ_d ∣ G, so G(ξ) = 0.

For k = 1 this is item 4, and B is an N_A-periodic signed complement.

*(3 ⇒ 2, general k).* Let I = (h_1,…,h_k) ⊂ Z[x]. The h_i have no common complex root, since their gcd over Q is 1, so I ∩ Z = cZ with c ≥ 1. For L ≥ 1 put E_L = B(x)·σ_L(x^{N_0}). Suppose some L satisfies

(†) E_L ∈ I + (x^{N_0L} − 1)Z[x].

Then E_L ≡ Σ h_i a_i mod (x^{N_0L} − 1), so Σ A_i a_i = G Σ h_i a_i ≡ G B σ_L(x^{N_0}). Since GB = σ_{N_0} + (x^{N_0}−1)E′, this is ≡ σ_{N_0}σ_L(x^{N_0}) = σ_{N_0L}. So the a_i give an N_0L-periodic signed complement.

To prove (†), write Ω = Z[x]/(x^{N_0L} − 1), a free Z-module of finite rank, and Ī for the image of I. A vector lies in a submodule of Z^n iff it lies in its Z_p-span for every prime p (Smith normal form). So it suffices to show E_L ∈ ĪZ_p for every p.
- For p ∤ c, c ∈ I is a unit in Z_p, so ĪZ_p is everything.
- For p ∣ c, write N_0L = p^s m′ with p ∤ m′. Then Z_p[x]/(x^{p^s m′} − 1) ≅ ∏_η R_η with R_η = O_η[X]/((1+X)^{p^s} − 1). Here η runs over Frobenius-orbit representatives of μ_{m′}, O_η = Z_p[η], and x ↦ η(1+X). Each R_η is local with maximal ideal 𝔪 = (p, X) and is a quotient of O_η[[X]].

*Claim:* the ideal I_η ⊂ O_η[[X]] generated by h_i(η(1+X)) is either the unit ideal or 𝔪-primary. O_η[[X]] is a 2-dimensional regular local UFD, and its height-one primes are (p) and (π) with π a distinguished irreducible polynomial.
- I_η ⊄ (p): otherwise every h̄_i(η̄(1+X)) = 0 in F[[X]]. The substitution is injective on F[x], so p would divide every h_i. Then pG would divide every A_i, contradicting the definition of G.
- I_η ⊄ (π): π has a root z with |z| < 1 in C_p, and then η(1+z) would be a common root of the h_i. That is impossible because Σu_ih_i = 1 in Q[x].

So I_η ⊇ 𝔪^{r_η}. I_η is proper only if η̄ is a common root of the h̄_i in F̄_p. There are finitely many such roots, and η is determined by η̄, so r_p := max r_η is finite and independent of L.

Now σ_{p^t}(y) = Σ_{j=1}^{p^t} C(p^t, j)(y−1)^{j−1} ∈ (p, y−1)^t, because v_p C(p^t,j) = t − v_p(j) and j − 1 ≥ v_p(j). If p^t ∣ L, then σ_L(y) = σ_{p^t}(y)·σ_{L/p^t}(y^{p^t}) ∈ (p, y−1)^t. Take y = x^{N_0} and look in R_η.
- If η^{N_0} ≠ 1, then x^{N_0} − 1 is a unit in R_η, and σ_L(x^{N_0}) = (x^{N_0L} − 1)/(x^{N_0} − 1) = 0 there.
- Otherwise x^{N_0} − 1 ∈ 𝔪, so σ_L(x^{N_0}) ∈ 𝔪^t ⊆ I_ηR_η once t ≥ r_p.

Choosing L = ∏_{p∣c} p^{r_p} therefore puts E_L in ĪZ_p for every p, which proves (†). ∎

**Corollary 1.1 (cyclic groups; algorithmic).** Let A ⊆ {0,…,M−1}. Then A has a signed complement in Z_M ⟺ A satisfies (T1) and N_A ∣ M.

*Proof.* A signed complement in Z_M is an M-periodic signed complement in Z. If one exists, Theorem 1 (2⇒3 and the period clause) gives (T1) and N_A ∣ M. Conversely, B from item 4 is N_A-periodic and hence M-periodic. ∎

Hu–Li–Wang–Wang–Wu–Zhu (arXiv 2612.27859, Theorem 1.1) compute S_A within O(s + mL²(τ(m²) + r log m)) bit operations. (T1) is a comparison of m with ∏_{q∈S_A} p_q. So signed tiling of Z is decided within the same bound, and N_A, the least signed period, is obtained at the same time.

**Corollary 1.2 (tiling = signed tiling + (T2)).** A tiles Z ⟺ A has a bounded signed complement and satisfies (T2). If |A| is a prime power, A tiles Z ⟺ A has a bounded signed complement.

*Proof.* Coven–Meyerowitz Theorem A says (T1)+(T2) ⇒ tiling. Necessity of (T1) is Coven–Meyerowitz; necessity of (T2) for all m is Hu–Li–Wang–Wang–Wu–Zhu [their reference T2, Thm 1.1] and Prajapati, as cited in arXiv 2612.27859 §1. Combine these with Theorem 1. If |A| = p^e, every element of S_A is a power of p, so (T2) only asks Φ_q ∣ A for q ∈ S_A, which holds trivially. ∎

**Example (separating signed from genuine tiling).** A = {0,1,3,4,6,7}. Then A(x) = (1+x)(1+x³+x⁶) = Φ_2Φ_9, so S_A = {2, 9} and (T1) holds (2·3 = 6). Φ_18 ∤ A: at ζ_18 the second factor is 1 + ζ_6 + ζ_3 = 1 + i√3 ≠ 0. So (T2) fails and A does not tile. Theorem 1 gives N_A = 18, P = A, and

B = σ_18/(Φ_2Φ_9) = (1+x+x²)(1 − x + x² − … + x⁸) = 1 + x² − x³ + x⁴ − x⁵ + x⁶ − x⁷ + x⁸ + x^10.

So a = 1 on {0,2,4,6,8,10} + 18Z, a = −1 on {3,5,7} + 18Z, and 0 elsewhere, satisfies 1_A * a = 1.

---

## 2. Signed periodic tilings in Z^d with any number of tiles

**Setting.** G = Z^d and R = Z[G] = Z[x_1^{±1},…,x_d^{±1}]. Take finitely supported f_1,…,f_k: G → Z (any signs), put f̃(x) = f(x^{−1}), and let g: G → Z be N-periodic. G_N = G/NG. The pairing ⟨a, μ⟩ = Σ a(y)μ(y) satisfies ⟨f*a, μ⟩ = ⟨a, f̃μ⟩. Define:

- V = V(f̃_1,…,f̃_k) ⊂ G_m^d(C), and T = Zariski closure of the torsion points of V. By Laurent's theorem (Manin–Mumford for tori; M. Laurent, Invent. Math. 78 (1984)), T is a finite union of torsion cosets. It is Galois-stable, hence defined over Q. If all f_i = 0, then T = G_m^d.
- 𝔍 = {λ ∈ R : λ vanishes on T}, the integral vanishing ideal.
- M = {λ ∈ R^k : λ_if̃_j = λ_jf̃_i for all i, j, and every λ_i ∈ 𝔍}, and M_N = the image of M in Z[G_N]^k.
- Ψ_N: Q[G_N] → Q[G_N]^k, μ ↦ (f̃_1μ,…,f̃_kμ), the transpose of Φ_N: (a_i) ↦ Σ f_i * a_i.

**Theorem 2.** Σ_i f_i * a_i = g has a solution with all a_i: G → Z periodic **iff**

(∗_k) ⟨g, μ⟩ ∈ Z for every μ ∈ Q[G_N] with Ψ_N(μ) ∈ M_N.

(∗_k) is decidable from (f_1,…,f_k, N, g).

For k = 1, M = 𝔍 and (∗_1) is condition (∗) of Theorem A in the repository note IntegerTilingDecidability. The proof below follows the structure of the proof there (Steps 1–5), with the changes needed for k unknowns written out in full.

**Proof of necessity.** Let (a_i) have common period N′ with N ∣ N′, and let μ satisfy Ψ_N(μ) = λ̄ with λ ∈ M. Averaging over NG/N′G gives a rational N-periodic solution, so g ⊥ ker Ψ_N.

Let λ′ be the image of λ in Z[G_{N′}]^k and take ξ ∈ μ_{N′}^d.
- If f̃(ξ) ≠ 0, the vanishing 2×2 minors give λ(ξ) ∈ C·f̃(ξ).
- If f̃(ξ) = 0, then ξ is a torsion point of V, so ξ ∈ T and λ(ξ) = 0.

So λ′ lies pointwise in the image of Ψ_{N′} on the Fourier side. Galois descent gives ν′ ∈ Q[G_{N′}] with Ψ_{N′}ν′ = λ′. Then Ψ_N(πν′ − μ) = 0, where π: Q[G_{N′}] → Q[G_N]. Hence ⟨g, μ⟩ = ⟨g∘π, ν′⟩ = Σ_i⟨a_i, f̃_iν′⟩ = Σ_i⟨a_i, λ′_i⟩ ∈ Z.

**Proof of sufficiency.**

*Step 1 (rational solution).* Applying (∗_k) to Q·ker Ψ_N gives g ⊥ ker Ψ_N, so g = Φ_N(b) with b rational and N-periodic. Let D be the common denominator.

*Step 2 (local–global).* For a fixed period N′, integer solutions form the solutions of a finite Z-linear system that is solvable over Q. Such a system is solvable over Z iff it is solvable over Z_p for every p. For p ∤ D, b works. So it suffices to find, for each p ∣ D, an s_p with a Z_p-solution of period p^{s_p}N, and then take N′ = N∏p^{s_p}.

*Step 3 (pairing).* Fix p ∣ D, write N = p^e m with p ∤ m, Λ_s = Z_p[G_{p^sm}], and V_s = Hom(Λ_s, Z_p). Let T̂_s = {ν ∈ Λ_s^k : p^Kν ∈ Ψ(Λ_s) for some K}.

*Lemma 1.* Let h ∈ V_s with h ∈ Φ(V_s^k ⊗ Q). For ν ∈ T̂_s with p^Kν = Ψμ, the value [h∣ν] := p^{−K}⟨h,μ⟩ mod Z_p is well defined, and h ∈ Φ(V_s^k) iff [h∣·] ≡ 0 on T̂_s.

*Proof.* Well-definedness follows from h ⊥ ker Ψ.
- (⇒) If h = Φa, then ⟨h,μ⟩ = ⟨a,Ψμ⟩ = p^K⟨a,ν⟩.
- (⇐) Use the Smith form Ψ = U·diag(d_i)·W over Z_p. Taking μ = W^{−1}e_i gives p^{v_p(d_i)} ∣ (W^{−T}h)_i. Rational solvability gives (W^{−T}h)_i = 0 when d_i = 0. So h ∈ W^T diag(d_i)Z_p^{…} = Φ(V_s^k). ∎

*Lemma 2 (inflation).* [h∘π ∣ ν]_s = [h ∣ πν]_e, because π commutes with Ψ.

Hence a Z_p-solution of period p^sm exists iff [g∣·]_e vanishes on π(T̂_s). The modules π(T̂_s) decrease and are sandwiched between Ψ(Λ_e) and T̂_e. Since T̂_e/Ψ(Λ_e) is finite, the chain stabilises at U_e = ∩_sπ(T̂_s), and some level works iff [g∣·]_e ≡ 0 on U_e.

*Step 4 (Iwasawa algebra).* Λ = lim Λ_s = Z_p[[Z_p^d]] ⊗ Z_p[(Z/m)^d]. It is a finite product of rings O_i[[X_1,…,X_d]] with O_i unramified over Z_p, and it is the 𝔞-adic completion of Z_p[x^±] for 𝔞 = (p, x_j^m − 1), so it is flat over R. Let I_s = {ν ∈ Λ^k : for every ξ ∈ μ_{p^sm}^d, ν(ξ) ∈ C·f̃(ξ), and ν(ξ) = 0 if f̃(ξ) = 0}, and J = ∩_s I_s.

*Lemma 3.* The preimage of T̂_s in Λ^k is I_s. Indeed Λ_s[1/p] is semisimple, and after Fourier transform Ψ is pointwise μ(ξ) ↦ μ(ξ)f̃(ξ), whose image at ξ is exactly the line C·f̃(ξ), or 0 if f̃(ξ) = 0. Solvability descends from Q̄_p to Q_p.

*Lemma 4.* ∩_s(I_s + ω_eΛ^k) = J + ω_eΛ^k, where ω_e = ker(Λ → Λ_e).

*Proof.* Λ^k/J is a finitely generated module over a complete semi-local Noetherian ring with finite residue fields, so it is compact in the 𝔪-adic topology. The submodules I_s/J are closed (Krull) and have intersection 0. Each set (I_s/J) ∖ 𝔪ⁿ(Λ^k/J) is compact, and these sets decrease to ∅, so one of them is empty. That is, for each n, I_s ⊆ J + 𝔪ⁿΛ^k for s ≫ 0. Then ∩_s(I_s + ω_e) ⊆ ∩_n(J + ω_e + 𝔪ⁿ) = J + ω_eΛ^k, the last equality because submodules are closed (Krull). ∎

*Lemma 5.* J = M·Λ.

*Proof.* Let ν ∈ J. At every torsion point ξ of order p^sm (any s), the minors ν_if̃_j − ν_jf̃_i vanish: when f̃(ξ) ≠ 0 because ν(ξ) is proportional to f̃(ξ), and trivially when f̃(ξ) = 0. On each factor O[[X_1,…,X_d]] (x_j = η_j(1+X_j)), these points are all X = ζ − 1 with ζ ∈ μ_{p^∞}^d. A power series vanishing at all of them is zero (induction on d, using Weierstrass preparation; see the repository note, Lemma 5). So the minors vanish in Λ.

Next, ν vanishes at every torsion point of V of order p^sm, and every torsion point of T of such order lies in V. The torsion-coset argument of the repository note's Lemma 5, applied verbatim to T, gives ν_i ∈ 𝔍Λ.

Conversely, M·Λ ⊆ J: for λ ∈ M the minors vanish identically, and λ vanishes on V's torsion points because they lie in T.

So J = ker(Λ^k → Λ^{C(k,2)} ⊕ (Λ/𝔍Λ)^k). This map is the base change of the R-linear map whose kernel is M. Flatness of R → Λ gives J = M ⊗_R Λ = MΛ. ∎

So U_e = (image of M in Λ_e^k) = M_N ⊗ Z_p.

*Step 5.* Let λ ∈ M with image λ̄ ∈ M_N. As in the necessity proof, λ̄ = Ψ_N(μ) with μ ∈ Q[G_N], and [g∣λ̄]_e = ⟨g,μ⟩ mod Z_p = 0 by (∗_k). By Z_p-linearity [g∣·]_e ≡ 0 on U_e, so Step 3 gives a Z_p-solution for each p ∣ D, and Step 2 concludes. ∎

**Decidability.**
1. Compute T, the torsion closure of V(f̃_1,…,f̃_k), as a finite union of torsion cosets. Aliev–Smyth (Solving algebraic equations in roots of unity, Forum Math. 24 (2012)) do this for arbitrary varieties. Alternatively, take the torsion cosets of V(f̃_1) and recurse on each coset with the remaining f̃_i.
2. Compute 𝔍, and then M as the kernel of an explicit map of finitely generated R-modules, using Gröbner bases over Z.
3. M_N is the Z-span of the translates y·λ^{(t)} of generators. Then {μ : Ψ_Nμ ∈ M_N} = (ker Ψ_N ⊗ Q) + (a computable lattice), and (∗_k) is a finite check.

**Corollary 2.1 (target 1).** Let F_1,…,F_k ⊂ Z^d be tiles with m_i = |F_i|, and let M(1) = {λ(1) : λ ∈ M} ⊂ Z^k (evaluation at x = 1). A periodic signed tiling by F_1,…,F_k exists iff M(1) = Z·(m_1,…,m_k).

*Proof.* Take N = 1. Then Q[G_1] = Q and Ψ_1(μ) = μ·(m_i), so (∗_k) says: μ(m_i) ∈ M(1) ⇒ μ ∈ Z. Every element of M(1) is a rational multiple of (m_i), because the minors vanish at 1. Also f̃ ∈ M, so (m_i) ∈ M(1). Hence (∗_k) ⟺ M(1) = Z(m_i). ∎

For d = 1 this reduces to "gcd satisfies (T1)", which agrees with Theorem 1.

---

## 3. The classification: where the repository decidability theorem meets Yang–Shen

**Theorem 3.** For the translational tiling problem Σ_{i≤k} 1_{F_i} * a_i = 1 with finite tiles F_i ⊂ Z^d:

| multiplicities | d = 1 | d = 2, k = 1 | d = 2, k ≥ 2 | d ≥ 3 |
|---|---|---|---|---|
| 0/1 (equivalently ≥ 0 integers, since the target is 1) | decidable for every k (one-dimensional shifts of finite type); for k = 1, ⟺ (T1)+(T2) | decidable (Bhattacharya, Amer. J. Math. 142 (2020), Thm 1.1, Cor 1.2) | **co-RE-complete** (Yang–Shen, 2612.28486, Thm 1; k = 3 by MIT–ULB 2509.07906; k > 2 by duplicating a tile) | undecidable already for k = 1, d = 3 (Demaine–Langerman, arXiv 2610.12392, as cited by Yang–Shen) |
| signed, periodic | decidable for every k: ⟺ gcd satisfies (T1) (Theorem 1) | decidable (Theorem 2) | **decidable** (Theorem 2) | decidable (Theorem 2) |
| signed, bounded | = periodic (Theorem 1) | decidable: = periodic, by Greenfeld–Tao 2505.06757 Thm 1.8 plus the repository note's Theorem A | OPEN (decidable if bounded ⇒ periodic) | OPEN (Greenfeld–Tao Q1.12 for k = 1) |

**PROVED** for every entry not marked OPEN. Nonnegative and 0/1 multiplicities coincide because each tile is nonempty and the target is 1. The d = 1 0/1 entry holds because a bounded configuration space in Z is a one-dimensional shift of finite type. Nonemptiness of such a space is decidable: it is empty iff some finite window fails, and nonempty iff a periodic point exists (the argument of Theorem 1, 1⇒2).

**Reading of the table.** Fix d = 2. Moving from k = 1 to k = 2 changes decidability only in the 0/1 row. Dropping positivity restores decidability for every k and every d. So the parameter that separates the repository decidability theorem from Yang–Shen is the **sign constraint on multiplicities**. The number of tiles separates the two only in the presence of positivity. Boundedness, the domain (Z² rather than Z² × finite), and the dimension are not what separates them.

**Item 5 (consistency check).** There is no contradiction.
- The repository note's Corollary B decides bounded *integer* solutions of a single equation f*a = g in Z². Yang–Shen's tilings are *indicator* solutions of a two-unknown equation.
- Yang–Shen's combination Lemma 2 merges systems of 0/1 equations. It uses positivity throughout (uniqueness of representations in D_i, and packings by Q). It has no signed analogue, and the signed problem stays decidable by Theorem 2.
- Yang–Shen's Corollary 11 (two tiles that tile Z² but have no fully periodic tiling) is consistent with the table. It concerns 0/1 tilings. Whether those pairs admit periodic signed tilings is the k = 2 bounded-signed OPEN entry: a bounded 0/1 tiling is a bounded signed one.
- Yang–Shen's description of Greenfeld–Tao 2505.06757 (their Theorem 1.9, periodic indicator solutions for one equation) is consistent with the repository note's use of Theorem 1.8 (bounded integer solutions) from the same paper.

---

## 4. Density of signed tiles for every cardinality

Let P^±_m(W) be the probability that a uniform m-subset of [W] = {0,…,W−1} has a bounded signed complement. By Theorem 1 this is the probability that it satisfies (T1).

**Haar model.** Fix p ∣ m with e = v_p(m). Let α_1,…,α_m be i.i.d. Haar-random in Z_p. Let J_p = {j ≥ 1 : every residue class mod p^{j−1} containing some α_i splits equally among its p subclasses mod p^j}. For an integer multiset A, Φ_{p^j} ∣ A(x) iff the same equal-splitting condition holds for A (the classical residue criterion, the "test at level j" of 2612.27859 §2). Since distinct Φ_{p^j} divide A(x), (F2) gives p^{|J_p|} ∣ m, so |J_p| ≤ e. Put π_p(m) = Prob(|J_p| = e).

**Theorem 4.** For every m ≥ 2:
1. δ^±_m := lim_{W→∞} P^±_m(W) exists and equals ∏_{p∣m} π_p(m).
2. Each π_p(m) is a positive rational given by the finite formula (4.1) below.
3. π_p(p^e) equals δ_{p^e} of Theorem 1.1 of 2612.28014.

**Proof of 1.** (T1) ⟺ for every p ∣ m, #{j : Φ_{p^j} ∣ A} = v_p(m). For p ∤ m no Φ_{p^j} divides A, since p would divide A(1) = m.

Let E_p^{(K)} be the same event computed only with levels j ≤ K. It depends only on A mod p^K. Its symmetric difference with the full event is contained in {Φ_{p^j} ∣ A for some j > K}. That event forces two distinct elements congruent mod p^K, which has probability at most C(m,2)·2p^{−K} for every W, and also in the Haar model.

For M = ∏_{p∣m} p^K, the residues mod M of a uniform ordered m-tuple of distinct elements of [W] converge, as W → ∞, to the uniform distribution on (Z/M)^m. That distribution is the product over p of uniform distributions on (Z/p^K)^m (Chinese remainder theorem). So lim_W P(∩_p E_p^{(K)}) = ∏_p Prob_Haar(E_p^{(K)}). Letting K → ∞ with the uniform tail bound gives the claim. ∎

**Formula (4.1).** The events {J_p ⊇ {j_1 < … < j_e}} are disjoint, so π_p(m) = Σ_{j_1<…<j_e} Prob(J_p ⊇ {j_1,…,j_e}). Put g_i = j_i − j_{i−1} ≥ 1 (j_0 = 0). Group the residues mod p^{j_e} by the chain of set partitions of [m]:

𝒬_0 = {[m]} ≥ 𝒫_1 ≥ 𝒬_1 ≥ 𝒫_2 ≥ … ≥ 𝒫_e ≥ 𝒬_e,

where 𝒫_i is the partition into classes mod p^{j_i−1} and 𝒬_i is the partition into classes mod p^{j_i}. The condition "j_i ∈ J_p" says exactly that each block of 𝒫_i splits into p blocks of 𝒬_i of equal size. Call such chains admissible. Given the chain:
- the blocks of 𝒫_i inside a block Q ∈ 𝒬_{i−1} take distinct values among p^{g_i−1} digit strings, in (p^{g_i−1})_{n_i(Q)} ways (falling factorial; n_i(Q) = number of 𝒫_i-blocks in Q);
- the p sub-blocks of each 𝒫_i block take the p digits bijectively, in p! ways.

So Prob(J_p ⊇ {j_i}) = Σ_{chains} (p!)^{Σ_i|𝒫_i|} ∏_i p^{−mg_i} F_i(p^{g_i−1}), where F_i(x) = ∏_{Q∈𝒬_{i−1}} (x)_{n_i(Q)} = Σ_k c_{i,k}x^k has degree |𝒫_i| ≤ m/p < m. Summing over g_i ≥ 1:

(4.1) π_p(m) = Σ_{admissible chains} (p!)^{Σ_i |𝒫_i|} ∏_{i=1}^{e} Σ_k c_{i,k} · p^{−m}/(1 − p^{k−m}).

This is a finite sum of rationals. Each inner sum Σ_{g≥1} p^{−mg}F_i(p^{g−1}) has nonnegative terms. The chain that splits [m] e times into p equal parts (possible because p^e ∣ m) has positive weight. So π_p(m) > 0. When m = p^e, every admissible chain has 𝒫_{i+1} = 𝒬_i, since a block of size < p^e cannot split e times. In that case (4.1) collapses to the product of 2612.28014 Theorem 1.1: for p^e, (T1) is equivalent to tiling by Corollary 1.2.

**Worked values.**
- m = 3: π_3 = 6·Σ_g 3^{−3g}3^{g−1} = 1/4 = δ_3.
- m = 4: π_2 = 24·(1/14)(1/12) = 1/7 = δ_4 (both agree with 2612.28014).
- m = 6, p = 2: the partitions of [6] into even blocks give F(x) = 20x + 180x(x−1) + 120x(x−1)(x−2) = 120x³ − 180x² + 80x. With Σ_g 2^{−6g}2^{k(g−1)} = 2^{−6}/(1−2^{k−6}), π_2(6) = 120/56 − 180/60 + 80/62 = 94/217.
- m = 6, p = 3: F(x) = 90x + 360x(x−1), so π_3(6) = 360/720 − 270/726 = 31/242.

Hence **δ^±_6 = (94/217)(31/242) = 47/847 ≈ 0.05549**. 2612.28014 gives δ_6 = 937/52514 = 937/(2·7·11²·31). So the limiting probability that a 6-set satisfying (T1) actually tiles is (937/52514)/(47/847) = **937/2914 ≈ 0.3216**. About two thirds of 6-point signed tiles are blocked by (T2) alone.

---

## What is new relative to the sources

1. Theorem 1: an exact characterisation of signed (integer-multiplicity) tilings of Z by k tiles as (T1) of the gcd, with an explicit complement σ_N/P. The necessity direction for k = 1 is the Coven–Meyerowitz argument, observed here to need only integrality. Sufficiency and the k-tile version are new relative to the three preprints and the repository note.
2. Corollary 1.1: a cyclic signed-tiling criterion, parallel to 2612.27859 Corollary 1.2.
3. Corollary 1.2: "tiling = signed tiling + (T2)", and an explicit signed-but-not-tiling set with its complement.
4. Theorem 2: the repository note's Theorem A extended from one unknown to k unknowns (modules M in place of the ideal 𝔍).
5. Theorem 3: the classification isolating positivity as the boundary between the repository note and Yang–Shen.
6. Theorem 4: limiting densities exist and are rational for **all** m in the signed problem (2612.28014 needs ≤ 2 prime factors for tiling), with an exact local product; δ^±_6 = 47/847.
7. Item 5: consistency check, no conflict found.

## Enumeration-only data

These were computed by the C++ program signed_tiling_check.cpp in this folder (g++ -O2 -std=c++17, under two minutes). They are sanity checks, not proofs.

- All 2048 sets A ⊆ {0,…,11} with 0 ∈ A: 192 satisfy (T1), and for every one of them B = σ_{N_A}/P is integral with A·B ≡ σ_{N_A}. For the remaining 1856, no integer periodic solution exists for any period N ≤ 24 (exact integer Hermite reduction; no overflow).
- {0,1,3,4,6,7}: no 0/1 complement in Z_18; the signed complement above is verified.
- All 528 unordered pairs of sets in {0,…,5} containing 0: the gcd-(T1) criterion holds for 511. The criterion agrees in all 528 cases with the existence of an integer periodic solution with period ≤ 30.
- Monte Carlo (10⁶ random m-subsets of [2⁴⁰]): P(T1) = 0.24971 (m = 3, exact 1/4), 0.14279 (m = 4, exact 1/7), 0.05553 (m = 6, exact 47/847 = 0.05549).

## Open questions

1. (Bounded signed, k ≥ 2, d = 2.) If Σ_{i≤k} f_i * a_i = g (with f_i ∈ ℓ(Z²,Z)_c and g periodic) has a bounded integer solution, must it have a periodic one? A yes answer makes bounded signed k-tiling of Z² decidable by Theorem 2. In particular: does every pair of tiles that tiles Z² (for example the Yang–Shen pair of their Corollary 11, which has no fully periodic 0/1 tiling) admit a fully periodic signed tiling?
2. (Bounded value sets.) For which finite value sets V ⊂ Z containing a negative number (for example V = {−1, 0, 1}) is two-tile tiling of Z² with multiplicities in V decidable? V = {0,1} is co-RE-complete (Yang–Shen), and V = Z with periodic solutions is decidable (Theorem 2).
3. (Closed form.) Is there a product formula for π_p(m) when p^e ∥ m with m ≠ p^e, analogous to 2612.28014 Theorem 1.1? Equivalently, can the chain sum (4.1) be collapsed?
4. (Signed tiles in Z^d, d ≥ 3.) Is "M(1) = Z·(|F_1|,…,|F_k|)" decidable by a procedure that avoids Gröbner bases, analogous to the residue counting of 2612.27859?
