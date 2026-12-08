# Integer box versus modular bounded bilinear systems, and a frame gadget that makes them as hard as SIS and LWE

Written proof, not independently audited.

## 0. Setting

B: Z^m × Z^n → Z^p is a fixed nonzero bilinear map. β: U × V → Z^p is the induced map on U = Z^m/rad_L ≅ Z^{m'} and V = Z^n/rad_R ≅ Z^{n'}, which has zero radicals (notation of FeasibleManinBilinearSystems). π: Z^m → Z^{m'} and π': Z^n → Z^{n'} are fixed integer projections with kernels rad_L and rad_R (the radicals are saturated, so these exist). e_i and f_j are the standard bases, and ẽ_i, f̃_j are fixed integer lifts. |B| is the largest absolute entry of the coordinate matrices.

A B-system has rows Σ_{i,j} a^{(ρ)}_{ij} B(u_i, v_j) = c_ρ. BQBLIN_N asks for a solution with all coordinates in [−N, N]. The **mod-q version** asks for a box solution of the rows taken mod q, with arbitrary coefficients in [0, q).

**Image lattice.** Λ_B ⊆ Z^p is the Z-span of all values B(u, v), Λ_B^{sat} = (Λ_B ⊗ Q) ∩ Z^p, and ι_B = [Λ_B^{sat} : Λ_B].

**Bad primes.** D_B is a nonzero integer such that for primes q ∤ D_B: β mod q has zero left and right radicals, and the map V → (Z^p)^{m'}, v ↦ (β(e_i, v))_i, is injective mod q.

## 1. From Z to mod q: small coefficients

**Theorem 1.1 (PROVED).** Let S be a B-system whose rows have at most ℓ terms, coefficients of absolute value ≤ H, and right sides of absolute value ≤ Γ. If q > 2(ℓH·mn|B|N² + Γ), then the box-N solutions of S over Z and of S mod q coincide.

*Proof.* For box-N unknowns, each coordinate of a row's left side minus its right side has absolute value ≤ ℓH·mn|B|N² + Γ < q/2. So it is ≡ 0 mod q iff it is 0. ∎

**Corollary 1.2 (PROVED).** For every nonzero B and every fixed N ≥ N_B there is a constant q_B such that the mod-q bounded problem is NP-complete for every modulus q > q_B (q fixed, or q given in binary).

*Proof.* The instances S_φ of FeasibleManinBilinearSystems have rows with a bounded number of terms, coefficients and right sides bounded by constants depending only on B. Apply Theorem 1.1 to S_φ, and use the NP-membership of the mod-q problem. ∎

## 2. From mod q to Z: slack terms

**Theorem 2.1 (PROVED).** Let q be prime with q ∤ ι_B and N ≥ 1. There is a polynomial-time map S ↦ S^Z from mod-q B-systems (rows with ≤ ℓ terms, coefficients in [0, q)) to integer B-systems, and a constant C_B, with the following property. S^Z adds to each row T ≤ C_B(ℓN + 1) slack pairs (x_{ρτ}, y_{ρτ}) of fresh unknowns, with coefficient −q, and the projection to the original unknowns is a surjection from the box-N solutions of S^Z onto the box-N solutions of S mod q.

*Construction.* If c_ρ ∉ Λ_B + qZ^p for some ρ, S has no solution, because every left side lies in Λ_B; output a fixed unsolvable system. Otherwise compute c'_ρ ∈ Λ_B with c'_ρ ≡ c_ρ mod q, reduced modulo qΛ_B so that |c'_ρ| ≤ C q (Hermite normal form). Row ρ of S^Z is

  Σ_{i,j} a^{(ρ)}_{ij} B(u_i, v_j) − q·Σ_{τ=1}^{T} B(x_{ρτ}, y_{ρτ}) = c'_ρ.

*Proof.* (Integer ⟹ mod q.) Reduce the row mod q; c'_ρ ≡ c_ρ.

(Mod q ⟹ integer.) Let D = Σ a B(u_i, v_j) − c'_ρ. Then D ∈ Λ_B ∩ qZ^p. *Claim: Λ_B ∩ qZ^p = qΛ_B when q ∤ ι_B.* If D = qy with y ∈ Z^p, then y ∈ Λ_B^{sat}, so ι_B y ∈ Λ_B. Also qy ∈ Λ_B, and gcd(ι_B, q) = 1, so y ∈ Λ_B. Hence D = qk with k ∈ Λ_B and |k| ≤ ℓ·mn|B|N² + C.

Fix once and for all a linear section expressing each k ∈ Λ_B as Σ_{l,l'} κ_{ll'} B(e_l, f_{l'}) with integer κ_{ll'}, |κ| ≤ C_Λ|k| + C'_Λ. Each term κ·B(e_l, f_{l'}) is a sum of ⌈|κ|/N⌉ terms B(x, f_{l'}) with x = ±N'e_l, |N'| ≤ N, and these pairs lie in the box. Set the remaining slack pairs to (0, 0). The number of pairs needed is ≤ mn(C_Λ|k|/N + C'_Λ + 1) ≤ C_B(ℓN + 1). ∎

**Corollary 2.2 (PROVED).** For every nonzero B and prime q ∤ ι_B, the bounded mod-q problem and the bounded integer problem (box N, both given in unary, or N fixed) are polynomial-time many-one equivalent, by Theorems 1.1 and 2.1.

So, exactly: *the box forces mod-q structure once coefficients are large*, through slack pairs with coefficient q. *Mod q reduces to Z once coefficients are small*, because the row values cannot wrap around.

## 3. A frame gadget: samplable bounded B-systems as hard as SIS and LWE, for every B

Fix X ∈ Z_q^{s×R} and t ∈ Z_q^s. The system **S_{X,t}** has left unknowns a_1, …, a_{m'}, z_1, …, z_R, right unknowns b_1, …, b_{n'} (pad with unused unknowns to equalise numbers), and the rows (all mod q):

- (F_{ij}) B(a_i, b_j) = B(ẽ_i, f̃_j) for i ≤ m', j ≤ n';
- (D_{ρl}) Σ_{j≤R} x_{ρj} B(z_j, b_l) − t_ρ B(a_1, b_l) ≡ 0 for ρ ≤ s, l ≤ n'.

No fixed vector occurs inside a pairing, so this is a B-system in Manin's sense. Let N₀ = max of the coordinates of the ẽ_i, f̃_j, let N ≥ N₀, and let q be a prime with q ∤ D_B and q > q₁(N) := 2 max_{i,j} |B(ẽ_i, f̃_j)| + 2mn|B|N².

**Theorem 3.1 (PROVED).** (a) From any box-N solution of S_{X,t} one computes, in polynomial time, (y, c) ∈ Z^R × Z with c ≠ 0, ‖(y, c)‖_∞ ≤ ‖π‖N and Xy ≡ c·t (mod q). That is, a nonzero short solution of SIS for the matrix [X | −t].
(b) Conversely, every y with Xy ≡ t and ‖y‖_∞ ≤ N/‖ẽ_1‖_∞ yields a box-N solution.

*Proof.* (a) Each (F) row is exact over Z by Theorem 1.1 (two terms, so the bound is q₁). Write ā_i = πa_i and b̄_j = π'b_j. Then β(ā_i, b̄_j) = β(e_i, f_j). Under ψ: v ↦ (β(ā_i, v))_i, the b̄_j map to the vectors (β(e_i, f_j))_i. These are the images of the f_j under the map of the definition of D_B, so they are linearly independent mod q. Hence b̄_1, …, b̄_{n'} is a basis of V/qV. Also ā_1 ≢ 0 mod q, since β(ā_1, b̄_j) = β(e_1, f_j) is not identically 0 mod q.

Now (D) says β(u*, b̄_l) ≡ 0 for all l, where u* = Σ_j x_{ρj} πz_j − t_ρ ā_1 ∈ U/qU. The b̄_l span, and β mod q has zero left radical, so u* ≡ 0 for every ρ.

Pick a coordinate k with (ā_1)_k ≠ 0. It is nonzero mod q because |ā_1| ≤ ‖π‖N < q/2. Put y_j = (πz_j)_k and c = (ā_1)_k.
(b) Take a_i = ẽ_i, b_j = f̃_j, z_j = y_j ẽ_1. Row (D_{ρl}) becomes (Xy − t)_ρ·B(ẽ_1, f̃_l) ≡ 0. ∎

The proof uses only exactness of the frame rows and q ∤ D_B. It does not need the frame lemma, which matters because the box N grows here and the automorphisms with frames in the box are not bounded.

**Theorem 3.2 (average-case hardness for every B; PROVED reduction, CONDITIONAL hardness).** Let D_{B,s,R,q,N} be the samplable distribution of S_{X,t} with X uniform, y* uniform in [−N₁, N₁]^R (N₁ = ⌊N/‖ẽ_1‖_∞⌋) and t = Xy*. If R·log₂(2N₁+1) ≥ s·log₂ q + 2 log₂(1/ε), then an algorithm that finds box-N solutions of D_{B,s,R,q,N} with probability δ solves SIS_{s, R+1, q, ‖π‖N} with probability ≥ δ − ε. By Fact 0.1 of the companion package SISHashesFromFixedBilinearMaps (Gentry–Peikert–Vaikuntanathan), for q ≥ max(q₁(N), ‖π‖N√(R+1)·ω(√(s log s))), solving D_{B,…} is as hard as worst-case SIVP_γ in dimension s, γ = Õ(N√(Rs)).

The same holds for **integer** bounded B-systems. Apply Theorem 2.1 to the (D) rows only (they have right side 0 ∈ Λ_B and R + 1 terms), assuming q ∤ ι_B. The frame rows are already exact.

*Proof.* By the leftover hash lemma, (X, Xy*) is ε-close to (X, t) with t uniform. Given a uniform SIS matrix [X | −t], feed S_{X,t} to the solver and apply Theorem 3.1(a). ∎

**Theorem 3.3 (LWE-hardness on a planted distribution; PROVED reduction, CONDITIONAL hardness).** Let A ∈ Z_q^{M×n₀} be uniform, and let s, e be uniform in [−N₁, N₁]^{n₀} and [−N₁, N₁]^M. Consider S_{X,b} with X = [A | I_M] and b = As + e. It has the planted box solution y* = (s, e). Put N₂ = ‖π‖N and suppose q^{n₀}·((4N₁N₂ + 1)/q)^M ≤ ε. Then an algorithm finding box solutions with probability δ recovers s with probability ≥ δ − ε. So bounded B-systems on this distribution are as hard as search-LWE in normal form with uniform errors in [−N₁, N₁]. That LWE variant reduces from standard LWE and worst-case lattice problems for suitable parameters (Applebaum–Cash–Peikert–Sahai 2009 for the normal form; Döttling–Müller-Quade 2013 and Micciancio–Peikert 2013 for uniform bounded errors). Its hardness is an ASSUMPTION.

*Proof.* Theorem 3.1(a) gives y = (v, e') and 0 < |c| ≤ N₂ with Av + e' ≡ c(As + e). So A(v − cs) ≡ ce − e', a vector with entries of absolute value ≤ 2N₁N₂. Except with probability q^{n₀}((4N₁N₂+1)/q)^M ≤ ε over A, no w ≢ 0 has Aw ≡ (short vector of that size), so v ≡ cs. Then s ≡ c^{−1}v mod q, and s is read off as the centred representative. ∎

On D_{B,…} and on the LWE distribution, one side of the bilinear system is pinned to a constant frame. So these theorems say nothing about distributions where both sides are genuinely free. For that case see the companion package RankOneSISAndBilinearSystemsWithBothSidesShort, where uniform coefficients give an SIS sandwich and the injective regime is left as a conjecture.

## 4. Barriers and the relation to NP-hardness

- The worst-case bases (SIVP_γ, γ = poly ≥ √s; LWE) are not NP-hard unless NP ⊆ coNP (GapSVP_{√n} ∈ NP ∩ coNP, Aharonov–Regev 2005). So Theorems 3.2–3.3 are compatible with Feigenbaum–Fortnow 1993 and Bogdanov–Trevisan 2006.
- D_{B,…} is samplable and its instances are in NP, so the pair is in DistNP. By Bogdanov–Trevisan, a non-adaptive worst-case-to-average-case reduction from the NP-complete problem BQBLIN_N(B) to D_{B,…} would give coNP ⊆ NP/poly. By Akavia–Goldreich–Goldwasser–Moshkovitz 2006, basing the one-wayness of the planted maps on NP-hardness through such reductions would give coNP ⊆ AM. So the NP-completeness of bounded B-systems (Theorem 2.1 of FeasibleManinBilinearSystems, on rigid constant-coefficient instances) and the lattice hardness proved here sit on disjoint layers, and neither is derived from the other.
- Theorem 1.1 makes this split visible: on constant-coefficient instances, the mod-q and integer problems are identical for q > q_B. The lattice-hard distributions use coefficients of size q.

## 5. Self-check

- Theorem 2.1: the identity Λ_B ∩ qZ^p = qΛ_B needs only q ∤ ι_B; it is false in general (e.g. Λ_B = 2Z, q = 2). The slack count is polynomial because |k| = O(ℓN²) and each slack pair contributes up to N.
- Theorem 3.1: the left side of (D) is evaluated on lifts, but B(z, b) = β(πz, π'b), so only classes matter. The coordinate k may depend on the solution; that is fine, since (y, c) is computed from it.
- Theorem 3.2: the SIS bound is in ℓ∞; the ℓ₂ bound is ‖π‖N√(R+1).
- Theorem 3.3: the event "A has no short nonzero image" is a property of A alone. It fails with probability ≤ ε, and the solver's success probability is reduced by at most that amount.
- Weakest step: the cited LWE-with-uniform-bounded-errors results are quoted, not reproved, and their parameter windows (number of samples relative to error size) restrict Theorem 3.3. Theorems 3.1–3.2 rest only on GPV.

## References

F. Manin, arXiv:2007.10632. C. Gentry, C. Peikert, V. Vaikuntanathan, STOC 2008. D. Micciancio, C. Peikert, Hardness of SIS and LWE with small parameters, CRYPTO 2013. N. Döttling, J. Müller-Quade, Lossy codes and a new variant of the learning-with-errors problem, EUROCRYPT 2013. B. Applebaum, D. Cash, C. Peikert, A. Sahai, Fast cryptographic primitives and circular-secure encryption based on hard learning problems, CRYPTO 2009. O. Regev, On lattices, learning with errors, random linear codes, and cryptography, STOC 2005. D. Aharonov, O. Regev, Lattice problems in NP ∩ coNP, JACM 2005. J. Feigenbaum, L. Fortnow, SICOMP 1993. A. Bogdanov, L. Trevisan, SICOMP 2006. A. Akavia, O. Goldreich, S. Goldwasser, D. Moshkovitz, On basing one-way functions on NP-hardness, STOC 2006. R. Impagliazzo, L. Levin, M. Luby, STOC 1989 (leftover hash lemma).
