# Compact certificates for integral cube isomorphism: proofs

Written proof, not independently audited.

## 0. Model, sizes, conventions

A 2 × 2 × 2 integer tensor ("cube") A is read in the **bilinear-map model**: t_A : Z² × Z² → Z², t_A(e_i, e_j) = Σ_l A_{ijl} e_l. Two cubes are **isomorphic over Z** if there are (α, β, γ) ∈ GL_2(Z)³ with γ(t_A(x, y)) = t_{A'}(αx, βy). Every other convention (some modes acting by inverse transposes, the trilinear-form model) gives the same orbit relation. A witness in one convention becomes a witness in another by inverting or transposing some of the matrices. That operation preserves entry sizes in GL_2(Z), and it maps the compact format of §4 to itself.

H is the height (largest absolute entry). s is the input bit length, and H ≤ 2^s.

For x ∈ Q², M(x) := Σ_i x_i t_A(e_i, ·) ∈ M_2(Q) is the mode-1 slice, and Q_1(x) := det M(x). Q_2 and Q_3 are the analogous forms for modes 2 and 3, the mode-3 form being x ↦ det of the bilinear form (u, v) ↦ x(t_A(u, v)). Each Q_i is an integral binary quadratic form whose coefficients have absolute value ≤ 4H². So |disc Q_i| ≤ 32H⁴. Write D := disc Q_1. By Bhargava, all three forms have the same discriminant, the Cayley hyperdeterminant; this is used only for the fundamental case of Proposition 3.1. D is invariant under GL_2(Z)³, since the action multiplies Q_1 by ±1 and substitutes a unimodular change of variables.

## 1. The algebra model

Let K be a 2-dimensional commutative Q-algebra. A **lattice triple** is (L_1, L_2, L_3), where each L_i ⊂ K is a full Z-lattice and L_1L_2 ⊆ L_3. In chosen bases it defines the cube t_L : L_1 × L_2 → L_3, (x, y) ↦ xy. For a lattice L, O(L) := {x ∈ K : xL ⊆ L} is its multiplier ring.

**Lemma 1.1 (normal form).** Let A be a cube with Q_1 ≢ 0. Choose x_0 ∈ Z² primitive with Q_1(x_0) ≠ 0 and complete it to a basis (x_0, x_1) of Z². Put T := M(x_0)^{-1}M(x_1). If T is not a scalar, then A is isomorphic over Z to t_L for a lattice triple in K := Q[T] ≅ Q[s]/(χ_T). The triple, with bases and the identifying integral matrices, is computable in polynomial time. Its type is:

- K is a quadratic field if D is not a square;
- K ≅ Q × Q if D is a nonzero square;
- K ≅ Q[ε]/(ε²) if D = 0.

*Proof.* Since T is not scalar, some v_0 ∈ {e_1, e_2, e_1 + e_2} is not an eigenvector, so v_0 is cyclic and ξ ↦ ξ(T)v_0 is a Q-isomorphism Φ_2 : K → Q². Let θ be the class of s. Put

  Φ_1(a + bθ) := a x_0 + b x_1,  Φ_3(ξ) := M(x_0) ξ(T) v_0.

Then t_A(Φ_1(a + bθ), Φ_2 ξ) = (aM(x_0) + bM(x_1)) ξ(T)v_0 = M(x_0)(a + bT)ξ(T)v_0 = Φ_3((a + bθ)ξ).

Set L_i := Φ_i^{-1}(Z²). Then t_A is t_L in the bases Φ_i^{-1}(e_j), and L_1L_2 ⊆ L_3 because t_A is integral. Finally, det(a + bT) = Q_1(a x_0 + b x_1)/Q_1(x_0), so χ_T has discriminant D/Q_1(x_0)², which gives the type. ∎

**Lemma 1.2 (all isomorphisms).** Let (L_i) ⊂ K and (L'_i) ⊂ K' be lattice triples. The isomorphisms t_L → t_{L'} over Z are exactly

  (α, β, γ) = (λ_1φ, λ_2φ, λ_1λ_2φ),

where φ : K → K' is a Q-algebra isomorphism and λ_1, λ_2 ∈ K'^× satisfy

  λ_1φ(L_1) = L'_1,  λ_2φ(L_2) = L'_2,  λ_1λ_2φ(L_3) = L'_3.   (★)

*Proof.* Such triples are isomorphisms. Conversely, extend an isomorphism Q-linearly to bijections a, b, c : K → K' with c(xy) = a(x)b(y) for all x, y (the L_i span K).

- Put u := a(1). Then c = u·b. Since c and b are bijective, u ∈ K'^×.
- a' := u^{-1}a satisfies b(xy) = a'(x)b(y). Hence a'(xx')b(y) = a'(x)a'(x')b(y). Choosing y with b(y) ∈ K'^× gives a'(xx') = a'(x)a'(x'), and a'(1) = 1. So a' =: φ is an algebra isomorphism.
- b(y) = b(y·1) = φ(y)b(1). So b = λ_2φ with λ_2 := b(1), and also λ_2 ∈ K'^× because b is bijective.
- a = λ_1φ with λ_1 := u, and c = λ_1λ_2φ.

The lattice conditions are (★). ∎

The third condition in (★) couples the two multipliers. Lattice equivalence L ~ L' (L' = λL for some λ ∈ K^×) holds only if O(L) = O(L'), and then the set of such λ is a coset λ^0 O(L)^×. So (★) says three things: L'_i ~ φL_i for i = 1, 2, 3, **and** the three cosets are compatible.

**Lemma 1.3 (degenerate cubes).** If Q_1 ≡ 0, or T is scalar, then the isomorphism problem for A reduces in polynomial time to left–right equivalence of 2 × 2 integer matrices (Smith normal form). Isomorphic pairs have witnesses of polynomial bit length.

*Proof.* If T is scalar, the Z-span of the two mode-1 slices has rank 1. A unimodular change of mode-1 basis (extended gcd) makes the slices (N_0, 0). The mode-1 radical {x : M(x) = 0} is Z·e_2, and it is preserved by every isomorphism. So isomorphism is equivalent to N_0 ~ ±N'_0 under left–right equivalence, which Smith normal form decides with polynomial-size transforms.

If Q_1 ≡ 0, the 2 × 2 pencil M(x) is singular. By Kronecker's classification of singular pencils, it has a common kernel vector or a common cokernel vector, which can be taken integral and primitive. So t_A has a nonzero mode-2 or mode-3 radical. Radicals are preserved by isomorphisms, and the cube is isomorphic to its quotient padded by zeros. The quotient is a 2 × 1 × 2 or 2 × 2 × 1 array, that is, a 2 × 2 matrix up to left–right equivalence and sign. ∎

The three situations (Q_1 ≡ 0; T scalar; T non-scalar of a given type) are invariants. So two cubes in different situations are not isomorphic.

## 2. Forms do not determine the orbit

Let O' = Z[3√2] and S the cube of t_{(O', O', O')} in the basis (1, 3√2) of each factor. Let ε = 1 + √2.

- T := t_{(O', O', ⅓O')} in the basis (1/3, √2) of ⅓O'. Then T = 3S: t(e_1, e_1) = (3, 0), t(e_1, e_2) = t(e_2, e_1) = (0, 3), t(e_2, e_2) = (54, 0).
- T' := t_{(O', O', ε²·⅓O')} in the basis ε²·(1/3, √2). Since ε^{-2} = 3 − 2√2: t(e_1, e_1) = (9, −2), t(e_1, e_2) = t(e_2, e_1) = (−36, 9), t(e_2, e_2) = (162, −36).

**Proposition 2.1.** T and T' have identical forms: Q_1 = Q_2 = 9x² − 162y² and Q_3 = 162x² − 9y², all of discriminant D = 5832 = 2³·3⁶ (not a square). But T and T' are not isomorphic over Z.

*Proof.* Direct expansion. For T', det [[9x − 36y, −36x + 162y], [−2x + 9y, 9x − 36y]] = 9x² − 162y², and Q_3 = (9x − 2y)(162x − 36y) − (9y − 36x)² = 162x² − 9y². By symmetry Q_2 = Q_1. The gcd of the entries is a GL_2(Z)³-invariant: it is 3 for T and 1 for T'. In the model of Lemma 1.2: (★) forces λ_1, λ_2 ∈ O'^× (because φO' = O'), so λ_1λ_2φ(⅓O') = ⅓O'. This differs from ε²·⅓O' because ε² = 3 + 2√2 ∉ O'. ∎

**Consequence for the literature.** Grochow–Qiao–Stange–Sun (arXiv 2611.00735, Theorem 1.7) reduce 2 × 2 × 2 TI over Z to principality decision as follows. For non-square D, compute the ideals I_i(A) and I_i(B) attached to the forms Q_i, and accept iff for i = 1, 2, 3 the orders agree and I_i(A)I_i(B)^{-1} is principal. On (T, T') the forms are identical, so this test accepts a non-isomorphic pair.

Their Theorems 4.3–4.4 (Bhargava's parametrisation) are stated for fundamental discriminants, where the test is sound. The proof of Theorem 1.7 applies it to every non-square discriminant, and D = 5832 is not fundamental. The missing ingredient is the coupling in (★). Bhargava's equivalence of balanced triples requires κ_1κ_2κ_3 = 1, and their Definition 4.1 omits this. Whether their Theorem 1.7 (polynomial-time equivalence, hence the BQP bound) is true for all discriminants is left open here; see §7.

## 3. When the coupling is vacuous

For a lattice L ⊂ K (K a real or imaginary quadratic field) with O := O(L), the form q_L(x) := N(x)·covol(O)/covol(L) is a primitive integral binary quadratic form of discriminant disc(O) (classical; see Cox, *Primes of the form x² + ny²*, §7). For x ∈ L_1, Q_1(x) = ±N(x)covol(L_2)/covol(L_3), so

  Q_1 = κ_1 q_{L_1},  κ_1 = ±covol(L_1)covol(L_2)/(covol(L_3)covol(O(L_1))) ∈ Z,  disc Q_1 = κ_1² disc O(L_1).   (3.1)

The same holds for modes 2 and 3; for mode 3, use the trace dual of L_3, which has the same multiplier ring. In particular |disc O(L_i)| ≤ 32H⁴ for each i.

**Proposition 3.1.** Suppose D is not a square and the cube is projective (Q_1, Q_2, Q_3 primitive; this is checkable in polynomial time). Then O(L_1) = O(L_2) = O(L_3) = O_D, the order of discriminant D, and L_1L_2 = L_3. Hence A ≅ A' iff there is φ ∈ Gal(K/Q) with [L'_1] = [φL_1] and [L'_2] = [φL_2] in Pic(O_D). This holds in particular when D is fundamental: by Bhargava's equality disc Q_1 = disc Q_2 = disc Q_3 = D, and (3.1), every κ_i is ±1, so every Q_i is primitive.

*Proof.* Primitivity and (3.1) give κ_i = ±1, so disc O(L_i) = D. In Pic(O_D) the lattices are invertible, so κ_1 = ±N(L_1)N(L_2)/N(L_3) = ±N(L_1L_2)/N(L_3) = ±[L_3 : L_1L_2], which forces L_1L_2 = L_3. If λ_1, λ_2 satisfy the first two conditions of (★), then λ_1λ_2φ(L_3) = λ_1φL_1·λ_2φL_2 = L'_1L'_2 = L'_3. ∎

So on projective cubes, TI reduces to principality by a positive truth-table reduction: a disjunction over φ of conjunctions of two principality tests. On non-projective cubes it does not reduce in this way (§2).

## 4. Compact representations in real quadratic fields, verified by ideal chains

Let K be real quadratic, x ↦ x̄ its conjugation, ℓ(x) := log|x| − log|x̄| and n(x) := |N(x)|. Fix the order O_* := Z[(D + √D)/2], where D is the cube discriminant. It has covolume √D in R² under x ↦ (x, x̄).

**Lemma 4.1 (Minkowski step).** For every t ∈ R there is ν ∈ O_* \ {0} with |ν| ≤ D^{1/4}e^{t/2} and |ν̄| ≤ D^{1/4}e^{−t/2}. Every such ν satisfies 1 ≤ n(ν) ≤ √D, |log|ν| − t/2| ≤ ¼ log D and |log|ν̄| + t/2| ≤ ¼ log D.

*Proof.* The box has area 4√D = 4·covol, so Minkowski's theorem applies. The lower bounds follow from n(ν) ≥ 1. ∎

**Proposition 4.2 (existence).** Let λ ∈ K^× with |ℓ(λ)| ≤ 2^k. Put t_j := 2^{j−k}ℓ(λ) and choose λ_j ∈ O_* by Lemma 4.1 with t = t_j (0 ≤ j ≤ k). Define ρ_j := λ_{j−1}²/λ_j (1 ≤ j ≤ k) and ρ_{k+1} := λ_k/λ. Then

  λ = λ_0^{2^k} · ∏_{j=1}^{k} ρ_j^{−2^{k−j}} · ρ_{k+1}^{−1},

with the following bounds:

- |λ_0|, |λ̄_0| ≤ e^{1/2}D^{1/4};
- |ρ_j|, |ρ̄_j| ≤ D^{3/4} for 1 ≤ j ≤ k;
- |ρ_{k+1}|, |ρ̄_{k+1}| ≤ D^{1/4}n(λ)^{−1/2};
- ρ_j ∈ n(λ_j)^{-1}O_*, with n(λ_j) ≤ √D.

Hence every factor has bit length polynomial in log D and in the bit length of the ideal λO_K, and the representation has k + 2 factors.

*Proof.* The identity telescopes. Using t_j = 2t_{j−1}, log|ρ_j| = 2log|λ_{j−1}| − log|λ_j| = ±¾ log D, and likewise for the conjugate. Also log|λ| = ½ log n(λ) + ½t_k, which gives the bound on ρ_{k+1}. Further, λ_j^{-1} = λ̄_j/N(λ_j). An element of (1/m)O_* both of whose embeddings are ≤ B has coordinates ≤ mB(1 + D) in the basis (1, (D + √D)/2). For ρ_{k+1} ∈ λ^{-1}O_*, the denominator is bounded by n(λ) times the denominators of the ideal λO_K. ∎

**Proposition 4.3 (deterministic verification).** There is a deterministic polynomial-time algorithm with the following behaviour.

- Input: an order O ⊂ K, fractional O-modules M, M' (by bases), and data (λ_0; ρ_1, …, ρ_{k+1}) defining λ by the formula of Prop. 4.2.
- Output: whether λM = M'. On data produced by Prop. 4.2 it runs within a polynomial bound B; it rejects whenever B is exceeded.

*Proof.* Compute I_0 := λ_0O and I_j := ρ_j^{-1}·I_{j−1}·I_{j−1} for j = 1..k, as Z-lattices in Hermite normal form. By induction I_j = λ_jO, where λ_j := λ_0^{2^j}∏_{i ≤ j}ρ_i^{−2^{j−i}}, since (μO)(μO) = μ²O. Then compute X := ρ_{k+1}^{-1}·I_k·M = λ·O·M = λM and compare it with M'. The equality X = λM holds for the element defined by the formula whatever the data are, so the answer is always correct. On honest data, λ_j ∈ O_* ⊆ O_K ⊆ f_O^{-1}O, where f_O is the conductor. So [f_O^{-1}O : I_j] = f_O²n(λ_j) ≤ f_O²√D, and every Hermite form has entries ≤ f_O²√D. This defines B. ∎

This is the quadratic case of the compact-representation technique of Buchmann–Thiel–Williams and Thiel. It is included because the application needs the verification for arbitrary orders and for products of two compactly given multipliers.

## 5. Theorem A: 2 × 2 × 2 TI over Z is in NP

**Theorem A.** 2 × 2 × 2 tensor isomorphism over Z is in NP. More precisely, every isomorphic pair has a certificate of size polynomial in s, verifiable deterministically in polynomial time. The certificate is a witness (α, β, γ) of polynomial bit length if D ≤ 0 or D is a square. If D > 0 is not a square, it is a compact witness: each matrix is a product of integer powers (exponents written in binary) of polynomially many commuting rational 2 × 2 matrices of polynomial bit length, conjugated by fixed polynomial-size matrices.

*Proof.* The verifier computes D, D' (reject if they differ) and the situation of §1. Degenerate situations are handled by Lemma 1.3. In the non-degenerate situation it computes both lattice triples by Lemma 1.1, in the same algebra K (the type and D determine K). By Lemma 1.2 an isomorphism is a triple (φ, λ_1, λ_2) satisfying (★). The certificate is φ together with λ_1 and λ_2.

- **Real quadratic K.** λ_1 and λ_2 are given compactly (Prop. 4.2), with exponent length k = O(log D) by Theorem B below. The verifier checks the three conditions of (★) by Prop. 4.3. For the first two, take O := O(φL_1), resp. O(φL_2), and M := φL_i. For the third, compute X_1 := λ_1φL_3 using λ_1's data with O := O(φL_3). X_1 has covolume n(λ_1)covol(L_3) and bounded denominators, so its Hermite form is small. Then check λ_2X_1 = L'_3 using λ_2's data.
- **Other K.** λ_1, λ_2 have polynomial bit length (Theorem B) and are checked directly.

The witness is then (Φ'_1^{-1} λ_1φ Φ_1, Φ'_2^{-1} λ_2φ Φ_2, Φ'_3^{-1} λ_1λ_2φ Φ_3), where the Φ are the identifications of Lemma 1.1. Multiplication by λ in the compact form is the product of the multiplication matrices of λ_0 and the ρ_j raised to the stated powers. ∎

## 6. Theorem B: the plain witness law

**Theorem B.** Let A ≅ A' be cubes of height ≤ H, D = disc A.

1. If D < 0, D is a nonzero square, D = 0, or the cube is degenerate, then some witness has bit length polynomial in s.
2. If D > 0 is not a square, some witness has all entries ≤ exp(C·D log D) ≤ exp(C'H⁴ log H), so bit length 2^{O(s)}. By Theorem 1 of the package ExponentialWitnessesForIntegralTensorIsomorphism this is sharp up to the constant in the exponent: some families need bit length 2^{Ω(s)}.

So the least plain witness of 2 × 2 × 2 TI over Z has worst-case bit length 2^{Θ(s)}. Exponential witnesses occur only when the discriminant is positive and not a square.

*Proof.* Start from any (φ, λ_1, λ_2) satisfying (★). Write O_i := O(L'_i) and W_{ij} := O_i^× ∩ O_j^×.

The coupling-preserving moves are:

- λ_2 ↦ λ_2w with w ∈ W_{23};
- λ_1 ↦ λ_1w with w ∈ W_{13}.

Each keeps (★): for instance wL'_2 = L'_2, and the product changes by w ∈ O_3^×.

**(2)** W_{ij} ⊇ O_f^× with f := lcm(f_i, f_j). The order O_f has discriminant f²d ≤ disc(O_i)·disc(O_j) ≤ D_max², where D_max := max_i |disc O(L_i)| ≤ 32H⁴ by (3.1). Its fundamental unit η > 1 satisfies log η ≤ √(disc O_f)·(log disc O_f + 3). This follows from Dirichlet's class number formula for orders, h⁺(Δ) log ε⁺_Δ = √Δ·L(1, (Δ/·)), together with the elementary bound L(1, χ) ≤ log Δ + 3 for a nonprincipal character mod Δ.

Multiplying λ_i by a power of η shifts ℓ(λ_i) by multiples of 2 log η. So we may assume |ℓ(λ_i)| ≤ log η ≤ C D_max log D_max. Then |λ_i|, |λ̄_i| ≤ n(λ_i)^{1/2} e^{|ℓ(λ_i)|/2}, where n(λ_i) is a ratio of covolumes, hence polynomial in H. The product λ_1λ_2 obeys the product bound.

Each witness matrix is Φ'^{-1}(multiplication by λ)Φ. The Φ have polynomial size and multiplication by λ has entries ≤ poly(H)·max(|λ|, |λ̄|). This gives exp(C D_max log D_max), and we write D for D_max in the statement.

**(1)**
- D < 0: n(λ_i) is polynomial and |λ_i| = |λ̄_i| = n(λ_i)^{1/2}, so it is already balanced.
- K ≅ Q × Q: λL = L' forces |λ^{(1)}| = c'/c, where pr_1(L) = cZ and pr_1(L') = c'Z, and likewise for the second coordinate. So λ is determined up to signs, and is polynomial.
- K ≅ Q[ε]/(ε²): the projection K → Q gives the scalar part a of λ = a + bε up to sign. Orders are Z + Zcε, with units ±(1 + Zcε). The moves above reduce b modulo |a|·c_{ij}, which keeps it polynomial.
- Degenerate cubes: Lemma 1.3. ∎

## 7. Exact class and what remains

**Proposition 7.1 (hardness).** Principality decision for invertible ideals of real quadratic orders reduces to 2 × 2 × 2 TI over Z by a deterministic Karp reduction: I ↦ (t_{(O, I, I)}, t_{(O, O, O)}).

*Proof.* By (★): λ_1φO = O forces λ_1 ∈ O^×. Then λ_2φI = O is equivalent to φ(I) being principal, and the third condition is then automatic. φ(I) is principal iff I is. ∎

The converse direction of Grochow–Qiao–Stange–Sun, as noted in §2, is the same construction.

**Corollary 7.2.**
1. 2 × 2 × 2 TI over Z lies in NP and is PIP-hard.
2. On projective cubes it reduces to PIP (Proposition 3.1).
3. On cubes of fundamental discriminant it is in NP ∩ coNP under GRH. Thiel (J. Complexity 11 (1995)) shows that principal ideal testing in number fields is in NP ∩ coNP under GRH. Non-isomorphism is certified, for each of the two φ, by a non-principality certificate for one of two ideals of O_K.

**Open.**
- coNP membership for non-fundamental discriminants. This needs non-principality certificates in non-maximal orders, plus a certificate that the coupling coset condition of (★) fails, which is a unit-subgroup non-membership.
- Whether TI over Z reduces to PIP at all on non-projective cubes. The coupling asks whether an explicit unit lies in O_1^×O_2^×O_3^×. That product is in general not the unit group of any order.
- The BQP claim of Grochow–Qiao–Stange–Sun for non-fundamental discriminants: we expect it to survive, because the coupling condition is a discrete-logarithm question in finite groups (O_K/f)^×/(Z/f)^×. We have not checked this.
