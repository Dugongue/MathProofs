# Isotropic blocks are locally tame: proofs

Status: informal, not independently audited. Elementary linear algebra and the Chinese remainder theorem. Bel'tyukov–Lipshitz decidability of positive existential (ℤ; +, |) is cited by name (not opened) only in remarks.

## 0. Setting

We use the setting of DualPairingCriterionForRankTwoBlocks §0. λ is a rank-two integral form in a one-term family over ℤ. A *row carrier* P and a *column carrier* Q are realisable 2-dimensional linear subspaces (pins with right side 0; affine carriers are discussed in Remark 3.4) on which λ is nondegenerate. A functional f on P is *readable* if some other form of the family reads it (PortNumberOfBilinearInterfaces Lemma 1.1); similarly g on Q. The lattices P(ℤ) = P ∩ ℤ^m and Q(ℤ) = Q ∩ ℤ^n have rank 2.

The dual pairing is λ*(f, g) = fΛ^{−T}gᵀ, where Λ is the Gram matrix of λ on P × Q in chosen bases (DualPairingCriterion §0). We call the readable pair (f, g) *isotropic* if λ*(f, g) = 0 and *anisotropic* otherwise.

J = (0 1; −1 0). For every 2×2 matrix M: M^{−T} = (det M)^{−1} J M J^{−1}, and det(a, b) = aᵀJb.

## 1. The intrinsic form of λ*

### Theorem 1.1
Let p span ker f ⊂ P and q span ker g ⊂ Q. Then λ(p, q) = det Λ · λ*(f, g) for suitable normalisations of p, q (p = Jfᵀ, q = Jgᵀ in coordinates). In particular

  λ*(f, g) = 0  ⟺  λ(ker f, ker g) = 0,

i.e. the pair is isotropic exactly when the two *trapped lines* are λ-orthogonal.

*Proof.* In coordinates f is a row vector and p = Jfᵀ satisfies fp = fJfᵀ = 0 (J is alternating), so p spans ker f; likewise q = Jgᵀ. Then λ(p, q) = pᵀΛq = fJᵀΛJgᵀ. Since Jᵀ = J^{−1} = −J, both JᵀΛJ and JΛJ^{−1} equal −JΛJ. And Λ^{−T} = (det Λ)^{−1}JΛJ^{−1}, so (det Λ)λ*(f, g) = fJΛJ^{−1}gᵀ = fJᵀΛJgᵀ = λ(p, q). ∎

### Corollary 1.2 (invariance)
Isotropy of a readable pair depends only on the form λ and the two kernel lines, not on bases or presentation. It is preserved by GL_m(ℤ) × GL_n(ℤ) changes of coordinates, transposition (λᵀ(q, p) = λ(p, q)), multiplication of forms by nonzero integers, adding or removing coordinates seen by no form, pullback along surjections ℤ^{m′} → ℤ^m, ℤ^{n′} → ℤ^n (the carriers and kernels pull back, and λ∘(φ × ψ) restricted to the pulled-back carriers is isomorphic to λ on the carriers), and direct sums. So "the family has an anisotropic readable pair" is an invariant of the interface under all linear re-presentations considered in this collection (compare UntwistedSplitInterfacesAreDecidable Prop. 7.1 for splitness).

*Proof.* Each operation maps carriers, readers and kernels bijectively and preserves λ on carriers up to a nonzero scalar (which does not affect orthogonality). ∎

## 2. Normal form of an isotropic pair

### Proposition 2.1
Let (f, g) be an isotropic readable pair. Choose a basis p_1, p_2 of P(ℤ) with p_1 spanning ker f ∩ P(ℤ) (possible: ker f ∩ P(ℤ) is a primitive rank-one sublattice), and q_1, q_2 of Q(ℤ) likewise. In these coordinates a row R = X p_1 + s p_2 and a column C = Y q_1 + σ q_2 satisfy f(R) = f(p_2)·s, g(C) = g(q_2)·σ, and

  λ(R, C) = Λ12·Xσ + Λ21·sY + Λ22·sσ,  Λ12Λ21 ≠ 0.

The *trapped coordinates* X, Y occur only multiplied by a *register* (s or σ). Replacing p_2 by p_2 + kp_1 or q_2 by q_2 + kq_1 changes Λ22 by kΛ12 or kΛ21, so Λ22 can be taken in [0, e) with e = gcd(Λ12, Λ21).

*Proof.* Λ11 = λ(p_1, q_1) = 0 by Theorem 1.1, and det Λ = −Λ12Λ21 ≠ 0. The registers are fixed nonzero multiples of the readable values. ∎

For the alternating path ω12 = x1y2 − x2y1: X = x1, s = x2, Y = y1, σ = y2, Λ = J, Λ12 = 1, Λ21 = −1, Λ22 = 0. For the diagonal path u1v1 + u2v2 on its carriers the readable pair (e2*, e2*) is anisotropic.

## 3. Blocks

A *block* consists of rows R1, R2 ∈ P(ℤ), columns C1, C2 ∈ Q(ℤ) with fresh trapped coordinates, and the four equations λ(R_i, C_j) = K_ij for a fixed integer matrix K. Its *register relation* is the set of (s1, s2, σ1, σ2) for which the X's and Y's can be completed.

### Theorem 3.1 (isotropic block formula)
Let (f, g) be isotropic, in the normal form of Proposition 2.1, and det K ≠ 0. Let ℛ have columns (X_i, s_i), 𝒞 columns (Y_j, σ_j), δ = det ℛ. Then every solution satisfies

  (σ1, σ2) = (δΛ12)^{−1} (s2, −s1) K,

and δ ranges over the finite set D(K) of nonzero integers dividing the numerator of det K / det Λ (written in lowest terms).

*Proof.* The equations say ℛᵀΛ𝒞 = K. As det K ≠ 0, ℛ and 𝒞 are invertible and det ℛ · det Λ · det 𝒞 = det K, with det ℛ, det 𝒞 nonzero integers; so δ divides the numerator of det K/det Λ. Further 𝒞 = Λ^{−1}ℛ^{−T}K = δ^{−1}Λ^{−1}JℛJ^{−1}K. Now Λ^{−1} = (det Λ)^{−1}(Λ22 −Λ12; −Λ21 0), so e2ᵀΛ^{−1} = (det Λ)^{−1}(−Λ21, 0) = Λ12^{−1}(1, 0); then (1, 0)J = (0, 1), (0, 1)ℛ = (s1, s2), and (s1, s2)J^{−1} = (s2, −s1). The second row of 𝒞 is (σ1, σ2) = (δΛ12)^{−1}(s2, −s1)K. ∎

Compare the anisotropic case: there the column registers are δ^{−1}(g′(R1), g′(R2))J^{−1}K with g′ = gΛ^{−1}J independent of f (DualPairingCriterion Prop. 1.1(d)), so they involve the trapped coordinates, which are eliminated only through the bilinear identity det(K − βωᵀ) = 0 (TwoEdgePathIsUniversal Remark 1.3). That identity is a product of registers: for K = κI it is F1G1 + F2G2 = κλ*(f, g). So: **anisotropic blocks multiply; isotropic blocks act linearly with a bounded hidden denominator.**

### Theorem 3.2 (isotropic nonsingular blocks are ∃(ℤ; +, |)-definable)
Under the hypotheses of Theorem 3.1, the register relation of the block is a finite union, over δ ∈ D(K), residue classes r of (s1, s2) modulo a fixed integer M, and finitely many x⁰ ∈ (ℤ/M)², of the sets

  { (s, σ) : s ≡ r (mod M),  δΛ12σ = (s2, −s1)K,  M·gcd(s1, s2) | δ − x⁰_1s2 + x⁰_2s1 }.

Each is positive existentially definable in (ℤ; +, |): the last condition is ∃z (Ms1 | z ∧ Ms2 | z − (δ − x⁰_1s2 + x⁰_2s1)).

*Proof.* Fix δ ∈ D(K). By the formula 𝒞 = δ^{−1}Λ^{−1}JℛJ^{−1}K, every entry of 𝒞 is a fixed rational linear form in (X1, X2, s1, s2) divided by δ. Let M be a common multiple of all denominators so that integrality of 𝒞 is a finite list of congruences "integral linear form in (X, s) ≡ 0 (mod M)". For each residue r of s mod M, the set of residues of X mod M satisfying them is a computable finite set 𝒳(r). The block is solvable with this δ iff σ is given by Theorem 3.1 (and is integral, which is among the congruences) and there is X with X1s2 − X2s1 = δ and X mod M ∈ 𝒳(r). For x⁰ ∈ 𝒳(r), {X1s2 − X2s1 : X ≡ x⁰ (mod M)} = (x⁰_1s2 − x⁰_2s1) + M·gcd(s1, s2)ℤ, because {X1s2 − X2s1 : X ∈ Mℤ²} = M·gcd(s1, s2)ℤ. This gives the stated condition. Conversely any such X defines an integral 𝒞 := Λ^{−1}ℛ^{−T}K with ℛᵀΛ𝒞 = K. The CRT form: ∃z (A | z ∧ B | z − L) ⟺ gcd(A, B) | L. ∎

### Proposition 3.3 (singular blocks are stars)
If det K = 0 and K ≠ 0, write K = klᵀ with l primitive. If ℛ is invertible then C1 = l_1w, C2 = l_2w for one integral vector w with λ(R_i, w) = k_i; if ℛ is singular, then symmetrically (or R1, R2 are proportional and the equations of the proportional pair coincide up to a factor). So the register relation of a singular block is the register relation of a *star*: one vector against two vectors on the other side, plus fixed linear relations.

*Proof.* If ℛ is invertible, 𝒞 = Λ^{−1}ℛ^{−T}klᵀ = wlᵀ with w = Λ^{−1}ℛ^{−T}k; since l is primitive and wl_j ∈ Q(ℤ) for j = 1, 2, w is integral (take a Bezout combination). Then ℛᵀΛw = k. If ℛ is singular but 𝒞 invertible, transpose. If both are singular, both have rank ≤ 1 (K ≠ 0 forces rank exactly 1) and the rows are proportional, R_i = t_iR, and similarly for the columns, which is a star with one row against one column. ∎

### Proposition 3.4 (single gates and stars with one atom per trapped coordinate)
(a) A single isotropic atom λ(R, C) = κ with both trapped coordinates free defines on registers: gcd(Λ12σ, Λ21s) | κ − Λ22sσ. When Λ22 ≡ 0 mod gcd(Λ12, Λ21) (in particular for every alternating or unimodular-up-to-scalar normal form after Proposition 2.1) this is gcd(Λ12σ, Λ21s) | κ, positive existentially definable in (ℤ; +, |).
(b) A star of one column C against rows R1, …, R_k, where each row's trapped coordinate is used only here, defines: ∃Y with Λ21s_iY ≡ κ_i − Λ22s_iσ (mod Λ12σ) for all i. For Λ22 = 0 and each κ_i ≠ 0 it is positive existentially definable in (ℤ; +, |, ∤) (guess the bounded gcds g_i = gcd(Λ21s_i, Λ12σ), which divide κ_i, and reduce compatibility to linear divisibilities with constant coefficients).

*Proof.* (a) ∃X, Y ∈ ℤ: Λ12σ·X + Λ21s·Y = κ − Λ22sσ ⟺ gcd(Λ12σ, Λ21s) divides the right side. Proposition 2.1 changes Λ22 by multiples of Λ12 and Λ21, hence by exactly the multiples of e; so Λ22 can be made 0 iff e | Λ22. Then the condition is gcd(Λ12σ, Λ21s) | κ ⟺ ∃z (Λ12σ | z ∧ Λ21s | z − κ).
(b) For each i, ∃X_i absorbs the condition modulo Λ12σ. With Λ22 = 0 and g_i = gcd(Λ21s_i, Λ12σ) | κ_i (finitely many choices), the solution set for Y modulo Λ12σ/g_i is one residue class y_i ≡ −(κ_i/g_i)·(Λ21s_i/g_i)^{−1}; the classes are compatible iff pairwise compatible (Chinese remainder theorem for one unknown), and pairwise compatibility is: the gcd of the two moduli divides (κ_i/g_i)(Λ21s_j/g_j) − (κ_j/g_j)(Λ21s_i/g_i), a linear form in s_i, s_j with constant coefficients once g_i, g_j are fixed. "gcd(Λ21s_i, Λ12σ) = g_i" is expressed by g_i | Λ21s_i, g_i | Λ12σ and, for each prime p | κ_i, a non-divisibility (this is where ∤ enters). ∎

### Remark 3.5 (affine carriers)
If a carrier is affine (base point outside the radicals), completing the square over ℚ (DualPairingCriterion §0) shifts carrier coordinates by fixed rational vectors and the right sides by a constant. Theorems 3.1–3.2 hold with the same proof, all quantities now in (1/N)ℤ for a fixed N; we have written the integral bookkeeping only for linear carriers.

## 4. Local tameness

### Theorem 4.1 (local dichotomy)
Let λ be a rank-two form with readable carrier functionals f, g.
(a) If (f, g) is anisotropic, one block (K = κI) defines the relation F1G1 + F2G2 = κλ*(f, g) on readable values; with one pin it is a product gate with three linked ports, and the family is universal (DualPairingCriterion Thm 2.1 for monomial families; in general this is the remaining compile step).
(b) If (f, g) is isotropic, every nonsingular block and every single atom with free trapped coordinates defines on registers a relation positive existentially definable in (ℤ; +, |) (Theorem 3.2, Proposition 3.4(a) with Λ22 reduced to 0); singular blocks reduce to stars (Proposition 3.3), which are so definable under the hypotheses of Proposition 3.4(b).

*Proof.* (a) DualPairingCriterion Prop. 1.1(c). (b) Theorems 3.1–3.2 and Propositions 3.3–3.4. ∎

**Meaning.** In the model-theoretic language of the law, an anisotropic readable pair is a *field-making* configuration: the block is a local pp-definition of multiplication. An isotropic pair is locally a *divisibility* configuration. The companion package AlternatingTwoPathInterpretsDivisibilityArithmetic shows that the divisibility level is reached globally (positive existential (ℤ; +, |) is interpreted), so Theorem 4.1(b) cannot be improved to "linear" or "semilinear". What is not proved is the global statement: gluing many isotropic gadgets along shared trapped coordinates never produces multiplication. That is the tameness conjecture stated there, and it is the precise remaining content of the necessity direction for families without twists and without one-sided three-port gates.
