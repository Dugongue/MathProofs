# Exponential witnesses for integral tensor isomorphism: proofs

Written proof, not independently audited.

## 0. Model and conventions

A 3-tensor over Z of format a × b × c is an array T = (T_{ijl}). We use the **bilinear-map model**: T is the Z-bilinear map t : Z^a × Z^b → Z^c, t(e_i, f_j) = Σ_l T_{ijl} g_l. Two such maps t, t' are **isomorphic over Z** if there are Z-linear bijections α : Z^a → Z^a, β : Z^b → Z^b, γ : Z^c → Z^c with

  γ(t(x, y)) = t'(α x, β y)  for all x, y.

In array language this is (A, B, C) ∈ GL_a(Z) × GL_b(Z) × GL_c(Z) acting on the three modes, with some of the matrices replaced by inverse transposes depending on the convention. All results below are stated for format 2 × 2 × 2, where the inverse of a unimodular 2 × 2 matrix has the same entries up to sign and position, so the size statements do not depend on the convention.

The **height** of an instance is the largest absolute value of an entry; the **size** s is the bit length of the instance. A **witness** is a triple (α, β, γ) of integer matrices realising the isomorphism.

## 1. The quadratic order and its lattices

Let K = Q(√2), O_K = Z[√2], ε = 1 + √2 (so N(ε) = −1 and O_K^× = ±ε^Z), and σ the nontrivial automorphism of K. Write the two real embeddings of x ∈ K as x and σ(x).

Let p be a prime with p ≡ ±3 (mod 8), so p is inert in K and O_K/pO_K ≅ F_{p²}. Put

  O = Z + pO_K = Z[p√2],  O^× = O_K^× ∩ O.

**Definition.** k = k(p) is the least j ≥ 1 with ε^j ∈ O. Then O^× = ±ε^{kZ}.

Writing ε^j = a_j + b_j√2 with a_j, b_j positive integers, ε^j ∈ O iff p | b_j.

**Lemma 1.1 (lattices of index p).** The lattices L with pO_K ⊆ L ⊆ O_K and [O_K : L] = p correspond to the F_p-lines in O_K/pO_K ≅ F_{p²}. Each such L satisfies OL ⊆ L, and its multiplier ring {x ∈ K : xL ⊆ L} is exactly O. For 0 ≤ j < k the lattices ε^j O are pairwise distinct lattices of this kind.

*Proof.* Any index-p sublattice contains pO_K, which gives the correspondence. Since p√2 · L ⊆ pO_K ⊆ L, L is an O-module. If its multiplier ring were O_K, then L/pO_K would be an F_{p²}-subspace of F_{p²} of F_p-dimension 1, which is impossible. Multiplication by the unit ε^j preserves the covolume, so [O_K : ε^jO] = [O_K : O] = p. Finally, ε^iO = ε^jO iff ε^{i−j} ∈ O iff k | i − j. ∎

**Lemma 1.2 (small bases).** Every lattice L of Lemma 1.1 has a basis (f_1, f_2) whose coordinates in (1, √2) are integers of absolute value at most p, with det = ±p (Hermite normal form: {p, r + √2} with 0 ≤ r < p, or {1, p√2}).

**Lemma 1.3 (the unit index is large for infinitely many p).** There are c > 0 and infinitely many primes p ≡ ±3 (mod 8) with k(p) ≥ c·(p / log p)^{1/2}.

*Proof.* If k(p) ≤ y then p divides P_y = ∏_{j ≤ y} b_j. Since 1 ≤ b_j ≤ ε^j, log_2 P_y ≤ y² log_2 ε, so at most y² log_2 ε primes have k(p) ≤ y. By the prime number theorem for arithmetic progressions, the interval (x, 2x] contains ≥ x/(3 log x) primes p ≡ ±3 (mod 8) for x large. Take y = ⌊(x / (4 log_2 ε · log x))^{1/2}⌋. Then y² log_2 ε < x/(3 log x), so some such p in (x, 2x] has k(p) > y ≥ c (p / log p)^{1/2}. ∎

## 2. The tensors

For a lattice L of Lemma 1.1 with a basis (f_1, f_2) as in Lemma 1.2, let t_L be the bilinear map

  t_L : O × L → L,  (x, y) ↦ xy,

written in the basis e = (1, p√2) of O and the basis f of L. This is a 2 × 2 × 2 integer tensor.

**Height.** The products e_i f_j have (1, √2)-coordinates of absolute value ≤ 3p². The matrix F of f has det ±p and entries ≤ p, so F^{−1} has entries of absolute value ≤ 1, and the coordinates of e_i f_j in the basis f are ≤ 6p². So t_L has height ≤ 6p² and size O(log p).

**Lemma 2.1 (all isomorphisms between module tensors).** Let L, M be lattices of Lemma 1.1. The isomorphisms (α, β, γ) from t_L to t_M are exactly

  α = u·φ|_O,  β = λ·φ|_L,  γ = uλ·φ|_L,

where φ ∈ {id, σ}, u ∈ O^×, and λ ∈ K^× satisfies λ φ(L) = M.

*Proof.* These triples are isomorphisms: λφ maps L onto M, uM = M, and uλφ(xy) = uφ(x)·λφ(y).

Conversely let γ(xy) = α(x) β(y) for x ∈ O, y ∈ L.

1. Put x = 1: γ = u·β with u := α(1) ∈ O. Since β and γ are bijections L → M, uM = M. So u lies in the multiplier ring of M, which is O, and so does u^{−1}. Hence u ∈ O^×.
2. Put α' := u^{−1}α, a Z-linear bijection of O with α'(1) = 1 and β(xy) = α'(x)β(y).
3. For x, x' ∈ O and y ∈ L: β(xx'y) = α'(xx')β(y), and also β(xx'y) = α'(x)β(x'y) = α'(x)α'(x')β(y). Choosing y with β(y) ≠ 0 and cancelling in the field K gives α'(xx') = α'(x)α'(x'). So α' is a ring automorphism of O. It extends to a field automorphism φ of K = O ⊗ Q, so φ ∈ {id, σ}.
4. Fix y_0 ∈ L, y_0 ≠ 0. For y ∈ L there is an integer n ≥ 1 with n y/y_0 ∈ O (O has finite index in O_K and y/y_0 ∈ K). Then n β(y) = β((ny/y_0) y_0) = φ(ny/y_0) β(y_0), so β(y) = λ φ(y) with λ := β(y_0)/φ(y_0). Since β(L) = M, λφ(L) = M. Finally γ = uβ = uλφ. ∎

## 3. Theorem 1: exponential lower bound

Let p be as in Lemma 1.3, k = k(p), m = ⌊k/2⌋, and put L = O, M = ε^m O.

**Theorem 1.** t_O and t_{ε^m O} are isomorphic over Z, both of height ≤ 6p². Every isomorphism (α, β, γ) between them has β with an entry of absolute value at least (ε^m − 1)/(4p). Consequently, for infinitely many p, every witness has an entry ≥ exp(c (p/log p)^{1/2}). In terms of the height H ≍ p² this is exp(c' H^{1/4} / (log H)^{1/2}), and in terms of the size s = O(log p) the least witness has bit length 2^{Ω(s)}.

*Proof.* Isomorphic: (α, β, γ) = (id, ε^m·, ε^m·) by Lemma 2.1 with u = 1, φ = id, λ = ε^m.

Lower bound. By Lemma 2.1 every isomorphism has β = λφ with λφ(O) = λO = ε^mO. So λε^{−m} ∈ O^×, that is, λ = ±ε^{j} with j ∈ m + kZ. Since 0 ≤ m ≤ k − m, every such j has |j| ≥ m.

Now β(1) = λ = a + b√2 with a = (λ + σ(λ))/2. Since {|λ|, |σ(λ)|} = {ε^{|j|}, ε^{−|j|}}, we get |a| ≥ (ε^{|j|} − 1)/2 ≥ (ε^m − 1)/2. Write λ = v_1 f_1 + v_2 f_2 in the basis of M. The first (1, √2)-coordinates of f_1, f_2 are ≤ p in absolute value, so |v_1| + |v_2| ≥ |a|/p. Hence one of the entries v_1, v_2 of the first column of β is ≥ (ε^m − 1)/(4p).

The asymptotic forms follow from Lemma 1.3 (m ≥ k/2 − 1). ∎

**Remark (the transporter is a unit coset).** The proof shows that the set of witnesses is, up to the finite group {±1} × {id, σ} × O^× acting on α, the single coset ε^m O^× acting on β. The witness size is governed by the distance from ε^m to the subgroup ε^{kZ} in the regulator line, which is the integral analogue of the Pell phenomenon.

## 4. Corollaries

**Corollary 2 (no polynomial-height witness law).** For every polynomial q there are isomorphic 2 × 2 × 2 integer tensors of size s with no witness of bit length ≤ q(s). In particular, "TI over Z with witnesses of polynomial bit length" is a different set of yes-instances from TI over Z, already in format 2 × 2 × 2.

**Corollary 3 (computable upper bound).** For TI over Z in every format, the least witness height is bounded by a computable function of the size.

*Proof.* TI over Z is decidable (Grunewald–Segal). Enumerate the finitely many instances of size s, decide each, and search each yes-instance for its least witness. ∎

So integral witnesses grow at least exponentially in bit length (Theorem 1) and at most computably (Corollary 3). This contrasts with the unbounded Manin bilinear problems, whose least witnesses eventually dominate every computable function (FeasibleManinBilinearSystems and PolynomialIsomorphismOfManinBilinearProblems).

**Corollary 4 (Z versus Q on the same pair).** Over Q the same two tensors have a witness of height ≤ p. Indeed, by the proof of Lemma 2.1 over Q (with O ⊗ Q = L ⊗ Q = K), every λ ∈ K^× is allowed. Take λ = 1: β is the identity of K written from the basis (1, p√2) to the basis f, a rational matrix F^{−1}·diag(1, p) whose entries have numerator and denominator ≤ p.

So the exponential blow-up on this family is purely integral.

## 5. What this does not settle

- The exact witness law for 2 × 2 × 2 TI over Z. Theorem 1 gives bit length ≥ 2^{Ω(s)}. A matching upper bound of 2^{O(s)} bits is plausible via Bhargava's parametrisation and reduction theory of binary quadratic forms, but it is not checked here, in particular in the degenerate cases.
- Whether TI over Z is in NP with compact certificates (as binary-form equivalence is, via compact representations of units and generators).
- The witness law for TI over Q in general. Corollary 4 shows only that this family does not separate Q from polynomial witnesses.
