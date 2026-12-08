# Coupling repair for integral cube isomorphism: proofs

Written proof, not independently audited.

## 0. What is repaired

Grochow–Qiao–Stange–Sun (arXiv 2611.00735, Theorem 1.7) state that isomorphism of 2 × 2 × 2 integer tensors under GL_2(Z)³ is polynomial-time equivalent to principality decision in real quadratic orders, and hence lies in BQP. Their proof of the direction "tensor isomorphism ≤ principality" tests the three ideal classes attached to the three slicings one at a time. For fundamental discriminants this is sound. For non-fundamental non-square discriminants it is not. The cubes

- T, with t(e_1, e_1) = (3, 0), t(e_1, e_2) = t(e_2, e_1) = (0, 3), t(e_2, e_2) = (54, 0), and
- T′, with t(e_1, e_1) = (9, −2), t(e_1, e_2) = t(e_2, e_1) = (−36, 9), t(e_2, e_2) = (162, −36),

have the same three quadratic forms (Q_1 = Q_2 = 9x² − 162y², Q_3 = 162x² − 9y², discriminant 5832). They are not isomorphic, because the gcd of the entries is a GL_2(Z)³-invariant and equals 3 for T and 1 for T′. The test in that proof accepts the pair. This counterexample is from the package CompactCertificatesForIntegralCubeIsomorphism, §2.

The missing condition is the coupling of the three multipliers. Bhargava's equivalence of balanced triples requires κ_1κ_2κ_3 = 1, and the independent test drops it. Below, the coupling is checked, and this gives:

- **Theorem A.** For non-square D < 0, isomorphism of cubes of discriminant D is decidable in deterministic polynomial time.
- **Theorem B.** For non-square D > 0 it is in BQP. More precisely, it polynomial-time Turing-reduces to two problems for real quadratic orders: computing the regulator, and principal-ideal search that returns the logarithm of a generator modulo the regulator.

The square case (their Lemma 4.5) and the degenerate cases are classical and polynomial time. Together, 2 × 2 × 2 tensor isomorphism over Z is in BQP for all inputs, which is the conclusion claimed in Theorem 1.7.

Not repaired: polynomial-time equivalence with principality *decision*. See §5.

## 1. Model (from the companion package)

Cubes are read as bilinear maps t_A : Z² × Z² → Z². Isomorphism means (α, β, γ) ∈ GL_2(Z)³ with γ(t_A(x, y)) = t_{A′}(αx, βy). We use three facts proved in CompactCertificatesForIntegralCubeIsomorphism, §1.

- **Degenerate cubes (Lemma 1.3 there).** If Q_1 ≡ 0 or T is scalar, isomorphism is decided by Smith normal form in polynomial time. These situations are invariants.
- **Normal form (Lemma 1.1 there).** Otherwise A is isomorphic, by polynomial-time computable integral matrices, to the cube t_L : L_1 × L_2 → L_3, (x, y) ↦ xy. Here (L_1, L_2, L_3) is a triple of full lattices in K = Q[T] with L_1L_2 ⊆ L_3, and K is the quadratic field Q(√D) when D is not a square.
- **All isomorphisms (Lemma 1.2 there).** The isomorphisms t_L → t_{L′} are exactly (λ_1φ, λ_2φ, λ_1λ_2φ), where φ : K → K′ is a field isomorphism and λ_1, λ_2 ∈ K′^× satisfy

  λ_1φ(L_1) = L′_1,  λ_2φ(L_2) = L′_2,  λ_1λ_2φ(L_3) = L′_3.   (★)

Two cubes with the same non-square D give two fields Q[T], Q[T′], each isomorphic to Q(√D). An explicit isomorphism is found by solving for a rational square root, which is linear algebra once √D's coordinates are known. So we may take K = K′ = Q(√D), and φ ∈ {id, σ}, where σ is conjugation.

Standard facts about quadratic orders [Cox, *Primes of the form x² + ny²*, §7]:

- **(F1)** Every order of K is O_f = Z + fO_K for a unique conductor f ≥ 1.
- **(F2)** Every full lattice L is a proper ideal of its multiplier ring O(L) := {x : xL ⊆ L}. Proper ideals of a quadratic order are invertible, with L·L^{-1} = O(L) and L^{-1} = σ(L)/N(L).
- **(F3)** If xL = L for x ∈ K^×, then x ∈ O(L)^×. If λL = L′, then O(L) = O(L′).
- **(F4)** O_f^× = {±ε_f^n}. For K real we fix a real embedding, write |·| for the absolute value there, take the fundamental unit ε_f > 1, and set R_f := log ε_f, the regulator of O_f. Every R_f is a positive integer multiple k_f R_{O_K} of the regulator of O_K, with k_f = [O_K^× : O_f^×] ≤ 2f ∏_{p | f}(1 + 1/p).
- **(F5)** A unit w of O_K with |w| = 1 is ±1.

All of these are classical polynomial-time computations on lattices given by bases: multiplier rings, products, inverses, conductors, and the sum O_1 + O_2 + O_3.

## 2. The coupled criterion

Fix φ ∈ {id, σ}. Write M_i := φ(L_i) and O_i := O(M_i) for i = 1, 2, 3.

**Proposition 2.1.** (★) has a solution for this φ if and only if all of the following hold.

- **(i)** O(L′_i) = O_i for i = 1, 2, 3.
- **(ii)** Each J_i := L′_i · M_i^{-1} is a principal ideal of O_i. By (F2), J_i is a proper O_i-ideal.
- **(iii)** J_3·O = J_1J_2·O, where O := O_1 + O_2 + O_3. This is an order, namely O_g with g = gcd(f_1, f_2, f_3), and it contains each O_i.
- **(iv)** Suppose K is real. Choose generators ν_i of J_i, and put ℓ_i := log|ν_i|, which is well defined modulo R_i := R_{O_i}. Then

  ℓ_1 + ℓ_2 − ℓ_3 ∈ R_1Z + R_2Z + R_3Z.

  If K is imaginary, (iii)–(iv) are replaced by (iv′): ν_1u_1·ν_2u_2·M_3 = L′_3 for some (u_1, u_2) ∈ O_1^× × O_2^×. Each O_i^× has at most 6 elements.

*Proof, only if.* Let λ_1, λ_2 satisfy (★), and put λ_3 := λ_1λ_2.

- (★) says λ_iM_i = L′_i. So (i) follows from (F3).
- By (F2), J_i = λ_iM_i·M_i^{-1} = λ_iO_i is principal, which is (ii).
- Since O_i ⊆ O, we get J_iO = λ_iO. Hence J_3O = λ_1λ_2O = (J_1O)(J_2O), which is (iii).
- λ_i is a generator of J_i, so log|λ_i| ≡ ℓ_i mod R_i, for i = 1, 2, 3. Since log|λ_3| = log|λ_1| + log|λ_2|, this gives (iv).
- Imaginary case: λ_i = ν_iu_i with u_i ∈ O_i^× for i = 1, 2, since both generate J_i. Then (★) for L′_3 is (iv′).

*Proof, if, real case.*

1. Write ℓ_1 + ℓ_2 − ℓ_3 = a_1R_1 + a_2R_2 + a_3R_3 with a_i ∈ Z.
2. Put λ_1 := ν_1ε_1^{-a_1} and λ_2 := ν_2ε_2^{-a_2}, where ε_i is the fundamental unit of O_i. These still generate J_1 and J_2. By (F2),

   λ_iM_i = J_iM_i = L′_iM_i^{-1}M_i = L′_iO_i = L′_i  for i = 1, 2.

3. Put ν′_3 := ν_3ε_3^{a_3}, also a generator of J_3. Then log|λ_1λ_2| = ℓ_1 + ℓ_2 − a_1R_1 − a_2R_2 = ℓ_3 + a_3R_3 = log|ν′_3|.
4. Put w := λ_1λ_2/ν′_3. By (iii), wO = (J_1J_2O)(J_3O)^{-1} = O, so w ∈ O^× ⊆ O_K^×.
5. Since |w| = 1, (F5) gives w = ±1. So λ_1λ_2 = ±ν′_3 generates J_3, and λ_1λ_2M_3 = J_3M_3 = L′_3.

Hence (★) holds, after replacing λ_1 by −λ_1 if needed.

*Proof, if, imaginary case.* Put λ_i := ν_iu_i for i = 1, 2, with (u_1, u_2) from (iv′). They generate J_i, so λ_iM_i = L′_i as in step 2 above, and (iv′) is the third condition of (★). ∎

**Remark (the counterexample).** The original proof tests, for each i separately, the order condition and the principality of J_i. Up to bookkeeping these are (i) and (ii). Conditions (iii) and (iv) are the coupling.

In the model of the companion package, the cubes of §0 are t_L and t_{L′}, where:

- O′ = Z[3√2] and ε = 1 + √2;
- L_1 = L_2 = L′_1 = L′_2 = O′;
- L_3 = ⅓O′ and L′_3 = ε²·⅓O′.

For φ = id we get J_1 = J_2 = O′ and J_3 = ε²O′. All three are principal, with ℓ_1 = ℓ_2 = 0 and ℓ_3 = 2R_{O_K}. So (i) and (ii) hold.

The fundamental unit of O′ is 17 + 12√2 = ε⁴, so R_1 = R_2 = R_3 = 4R_{O_K}. Here O = O′. Condition (iii) fails, since ε² ∉ O′. Condition (iv) fails too, since 2 ∉ 4Z. For φ = σ the same happens with ε^{-2}. So the coupled test rejects, as it must.

## 3. Theorem A: imaginary discriminants, deterministic polynomial time

Let D < 0 be a non-square. Run the following for both φ ∈ {id, σ}, and accept if either run accepts.

1. Check (i). Compute J_i and check (iii). Both are classical lattice operations.
2. For each i, compute a shortest nonzero vector ν_i of J_i in the complex embedding, by 2-dimensional Gauss reduction. J_i is principal iff ν_iO_i = J_i. If J_i = νO_i, every nonzero x ∈ J_i has N(x) = N(ν)·N(x/ν), and N(x/ν) ≥ 1, so a shortest vector is a generator.
3. Enumerate (u_1, u_2) ∈ O_1^× × O_2^×; each group has at most 6 elements. Accept iff ν_1u_1ν_2u_2M_3 = L′_3 for some pair.

Correctness is Proposition 2.1 together with Lemma 1.2. Every element handled has polynomial bit length, because shortest vectors of a lattice of height H have height poly(H). So this also gives polynomial-size witnesses (λ_1, λ_2) for D < 0. ∎

## 4. Theorem B: real discriminants, BQP

Let D > 0 be a non-square. Run the following for both φ ∈ {id, σ}.

1. **Classical.** Check (i). Compute J_i, O and check (iii).
2. **Quantum (Hallgren).** For each i:
   - compute R_i, the regulator of O_i (its discriminant is f_i²D_K, read off from a basis);
   - decide whether J_i is principal in O_i, and if so obtain ℓ_i mod R_i.

   Do both to absolute precision 2^{-P}, with P polynomial in the input size, chosen below. Hallgren's algorithm (STOC 2002; J. ACM 54 (2007)) computes regulators and solves the principal ideal problem for real quadratic orders in quantum polynomial time. Its output is the distance of a generator, which is log|ν| modulo the regulator. It computes the regulator to any polynomial number of bits.
3. **Classical coupling test.**
   - Reduce each ℓ_i into [0, R_i).
   - All of R_1, R_2, R_3 and the exact value of ℓ_1 + ℓ_2 − ℓ_3 are integer multiples of R_{O_K}: the R_i by (F4), and ℓ_1 + ℓ_2 − ℓ_3 because, by (iii), ν_1ν_2/ν_3 is a unit of O. Write them as k_1R, k_2R, k_3R and mR, where R := R_{O_K}.
   - Bounds: the conductors f_i are computed classically, from disc(O_i) = f_i²D_K, and f_i ≤ disc(O_i)^{1/2} = 2^{poly(s)}. By (F4), k_i ≤ 2f_i∏_{p | f_i}(1 + 1/p) ≤ 2f_i². Put B := 2 max_i f_i². Since ℓ_i ∈ [0, R_i), we have −k_3 < m < k_1 + k_2, so |m| ≤ 2B.
   - Compute r_j := k_j/k_3 (j = 1, 2) and y := m/k_3 from the approximations, by continued fractions with denominator bound B. This is exact once the absolute error of each ratio is below 1/(2B²).
   - The ratios have size ≤ 2B. The error of a ratio x/R_3 is at most (err(x) + 2B·err(R_3))/R_3, and R_3 ≥ R ≥ log((1 + √5)/2) > 0.48. So absolute precision 2^{-P} with P := 3 log₂ B + 10 suffices, and P is polynomial in s.
   - Clear denominators to get an integer vector (k̃_1, k̃_2, k̃_3, m̃) proportional to (k_1, k_2, k_3, m).
   - Accept iff gcd(k̃_1, k̃_2, k̃_3) divides m̃. This condition is invariant under positive rational scaling, and it is exactly (iv).
4. Accept iff some φ passes.

Correctness: Proposition 2.1 and Lemma 1.2. The degenerate cases and the square cases are classical. So 2 × 2 × 2 tensor isomorphism over Z is in BQP. The same steps, with steps 2's subroutines as oracles, give the Turing reduction stated in §0. ∎

**Note on (iii) without factoring.** The order O = O_1 + O_2 + O_3 is computed from bases, so O_K (which needs the squarefree part of D) is never computed.

## 5. What is not repaired, and why

- **Equivalence with principality decision.** The original statement reduces to a yes/no principality oracle. The coupling test (iv) needs the *values* ℓ_i modulo R_i and the R_i themselves. A decision oracle reveals neither. Equivalently, (iv) asks whether the unit w = ν_1ν_2/ν_3 lies in O_1^×O_2^×O_3^×. Every unit group of an order is a congruence subgroup of O_K^×, but this product is in general not the unit group of any order. So it cannot be phrased as a single principality question about a lattice built from the input. A classical polynomial-time reduction to principality decision for non-fundamental discriminants is therefore OPEN.
- **The reverse direction**, principality ≤ tensor isomorphism, is unaffected. It uses the triple (I, I^{-1}, R), where coupling is automatic.
- **For fundamental D**, the original proof rests on Bhargava's bijection (their Theorem 4.4), which is stated for fundamental D and is not affected. We do not re-derive it here. In our terms, whenever O_1 = O_2 = O_3, condition (iv) follows from (ii) and (iii). The reason is that ν_1ν_2/ν_3 ∈ O^× = O_3^×, so its logarithm lies in R_3Z.
- **The conjugation must be chosen once for all three slots.** A second gap in the original proof is that it tests each slot "up to orientation" separately. That allows id in one slot and σ in another, so it can also produce false answers in the other direction. Proposition 2.1 fixes one φ for all three conditions and runs φ = id and φ = σ separately.

## 6. Weakest step

Step 2 of §4 applies Hallgren's algorithm to invertible ideals of possibly non-maximal real quadratic orders O_f, together with their regulators. Hallgren's period-finding uses only the infrastructure of reduced invertible ideals of a fixed discriminant, which exists verbatim for every real quadratic order (Buchmann–Vollmer, *Binary Quadratic Forms*, ch. 10). His Pell-equation application already covers the regulator of Z[√d] for non-squarefree d. We have not re-checked his error analysis for general conductors.

If one wants to use only the maximal order, J_iO_K = νO_K and the cosets ν·O_K^×/O_i^× can be handled by discrete logarithms in (O_K/f_iO_K)^×/(Z/f_iZ)^×. This needs Shor factoring of f_i and of the group order, but it brings in a separate evaluation-mod-f issue for ε in compact form, which is not worked out here.
