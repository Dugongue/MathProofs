# Resource-bounded isomorphism of Diophantine problems: proofs

Status: written proof, not independently audited.

Myhill's theorem makes every Σ₁-complete problem computably isomorphic to the halting set. This note asks how far down the resource scale the collapse survives for the natural encodings of Hilbert's tenth problem and its relatives. Answer: all the way down to first-order (Dlogtime-uniform AC⁰) isomorphisms, and it stops at a point that is not a resource bound at all: the convention that output length is a function of input length. A second, genuinely encoding-dependent stop occurs at polynomial time for fixed-shape equations with unary coefficients.

## 0. Encoding conventions

Alphabet Σ = {0,1}. Strings that are not well formed are no-instances.

* **Pairs.** ⟨u, v⟩ := d(u) 01 v, where d(u) doubles each bit of u (0 ↦ 00, 1 ↦ 11). Both projections and the pairing itself are first-order (each output bit is an input bit or a constant at a position given by a first-order formula in the input length).
* **Integers.** A signed integer c is written s·d(bin(|c|)) 01 with sign bit s; bin(0) is the empty string.
* **K₀** = { ⟨M, x⟩ : the Turing machine with code M halts on x } (codes M arbitrary strings, every string a code).
* **E_sys(R)**: finite systems of polynomials over a computable ring R with a fixed finite set of named constants c₁..c_r; a polynomial is a list of monomials, each an exponent vector (entries signed integers as above, written over unknowns z₁, z₂, …) and a coefficient, which is an integer polynomial in the named constants written as a list of signed integers. **Zero coefficients are allowed** (a monomial may be listed with coefficient 0). **E_eq(R)**: single polynomials.
* **E_{m,δ}(Z)** (fixed shape): the dense coefficient vector of a polynomial in m unknowns of total degree ≤ δ over Z, monomials in a fixed order with the constant term last, each coefficient a signed integer in binary as above.
* **E^{un}_{m,δ}(Z)**: the same with each coefficient written in unary (sign bit, then |c| ones, then 0).
* A reduction or isomorphism is computed by a circuit family; for functions with variable output length we use the convention of Agrawal (below): circuit C_n has n^k + k log n output bits, the last k log n give the output length r in binary and the output is the first r bits. We say *length-determined* when |f(x)| depends only on |x|.

Cited facts.

* (BH) Berman–Hartmanis (SIAM J. Comput. 6, 1977): if A ≤ B and B ≤ A by one-one, length-increasing, polynomial-time computable and polynomial-time invertible reductions, then A and B are p-isomorphic.
* (AAR) Agrawal–Allender–Rudich, Reductions in circuit complexity: an isomorphism theorem and a gap theorem (JCSS 57, 1998): for a class C closed under uniform NC¹ reductions, sets complete under AC⁰ reductions are complete under NC⁰ reductions and are isomorphic under depth-3 AC⁰ isomorphisms (non-uniform). Agrawal–Allender–Impagliazzo–Pitassi–Rudich, Reducing the complexity of reductions (Comput. Complexity 10, 2001): P-uniform version; depth three cannot be lowered to depth two in general.
* (Ag) M. Agrawal, The isomorphism conjecture for constant depth reductions (JCSS, journal version of the 2001 conference papers), Theorem 7.1: for every class C closed under TC⁰ reductions and every uniformity u containing Dlogtime, all sets complete for C under u-uniform AC⁰ reductions are isomorphic under u-uniform AC⁰ isomorphisms. With u = Dlogtime: complete under first-order reductions ⇒ first-order isomorphic.

The class of c.e. sets of strings is closed under every computable many-one reduction, in particular under TC⁰ reductions, so (Ag) applies to it.

## 1. Projection-completeness of natural encodings

**Lemma 1.1 (parameter in the constant term).** There are m, δ and R ∈ Z[z₁..z_m] of degree ≤ δ with R(0) = 0 such that for every string w

  w ∈ K₀ ⟺ ∃z ∈ Z^m : R(z) = val(1w),

where val(1w) ≥ 1 is the integer with binary digits 1w.

*Proof.* W := {0} ∪ {val(1w) : w ∈ K₀} is a c.e. set of natural numbers, so by the DPRM theorem over Z there is U ∈ Z[a, y₁..y_ν] with a ∈ W ⟺ ∃y ∈ Z^ν U(a, y) = 0 for a ≥ 0. Put t := t₁² + t₂² + t₃² + t₄² and Q(t₁..t₄, y) := (t + 1)(1 − U(t, y)²) − 1. If U(t, y) = 0 then Q = t; otherwise 1 − U² ≤ 0 and t + 1 ≥ 1, so Q ≤ −1. Hence for c ≥ 1: c is a value of Q iff c ∈ W (Lagrange: every t ≥ 0 is a sum of four squares). Since 0 ∈ W there is y⁰ with U(0, y⁰) = 0, so z⁰ := (0,0,0,0,y⁰) has Q(z⁰) = 0. Put R(z) := Q(z + z⁰). It has the same value set as Q and R(0) = 0. m = ν + 4, δ = 2 deg U + 3 (deg U counted in all variables, t of degree 2). ∎

With Sun's universal representation over Z with 11 unknowns (Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021)) this gives m = 15; any universal pair (ν, deg U) can be used.

**Theorem 1.2 (fixed-shape equations are projection-complete).** For (m, δ) as in Lemma 1.1, the map w ↦ (the coefficient vector of R(z) − val(1w)) is a reduction K₀ ≤ E_{m,δ}(Z) that is a Dlogtime-uniform projection: the output is a fixed string (the coefficients of R except the constant term), then the sign bit −, then d(1w) 01. Its output length 2|w| + const is length-determined; it is one-one and length-increasing, and it is inverted by a projection on its range, which is a first-order definable set.

*Proof.* R(0) = 0, so the constant term of R − val(1w) is −val(1w), whose code is "1"·d(1w)·01 with sign bit 1 for −. Every other coefficient is fixed. Correctness is Lemma 1.1. ∎

**Theorem 1.3 (systems over rings that interpret arithmetic).** Let R be a computable ring with named constants in which (N, 0, 1, +, ·) has a positive-existential interpretation: Diophantine formulas (with the named constants) N(x), A(x,y,z), M(x,y,z), and elements e₀, e₁ given by fixed polynomials in the constants, defining a copy of N with addition and multiplication. Then K₀ ≤ E_sys(R) by a Dlogtime-uniform projection that is one-one, length-increasing and projection-invertible on its first-order definable range. The same holds for E_eq(R) whenever R admits a fixed polynomial combining finitely many equations into one (Z, rings of integers, Q: sums of squares, or a norm form in non-real fields), with the combination applied to a system whose coefficients are bits.

*Proof.* Let W, U be as in Lemma 1.1 (over N) and let U^R be the Diophantine translation of "U(a, y) = 0" in R through the interpretation, with a free unknown for a. For w = b_1 … b_ℓ (bits; prepend b_0 = 1) the system consists of: the fixed system U^R(a, y); the Horner chain x_0 = e₁ and, for i = 1..ℓ, the translation of x_i = 2·x_{i−1} + β_i with β_i ∈ {e₀, e₁}: a fixed block B(x_{i−1}, x_i, β_i, auxiliaries) built from A and N, with the bit entering only through one linear equation β_i − b_i·e₁ − (1 − b_i)·e₀ = 0, written as β_i − e₀ − b_i·(e₁ − e₀) = 0 (coefficients of the monomials of e₁ − e₀ multiplied by the bit b_i, i.e. each such coefficient is the fixed coefficient or 0 according to b_i); finally a = x_ℓ. Every coefficient of the system is a constant or "constant if b_i = 1, else 0", the number of blocks is ℓ + O(1), and positions are first-order definable from ℓ: a projection (when the fixed coefficients of e₁ − e₀ are ±1 the output bits are literally input bits; in general each output bit is an input bit AND a constant). One-one and invertible: the bits b_i are read back from the coefficients of the equations β_i = b_i. For E_eq: square-sum the system; with the β-formulation the cross terms have coefficients that are products of at most two input bits and constants, so each output bit depends on O(1) input bits (an NC⁰ map, still first-order). ∎

Rings covered (the interpretation of (N, +, ·) being Diophantine): Z (DPRM); every ring of integers O_K (Koymans–Pagano 2024 and Alpöge–Bhargava–Ho–Shnidman 2025, which give a Diophantine definition of Z in O_K); Q assuming Bhargava–Burungale (arXiv 2611.16130); polynomial rings R[t] over integral domains of characteristic 0 with t named (Denef 1978); Z[S⁻¹] and further rings in which Z is Diophantine. Product fragments H_n (systems with at most n multiplications of unknowns) for n at least the number of products of the fixed U-part: the Horner chain is linear.

**Upper reductions.** If H10(R) is c.e., the map s ↦ ⟨M_R, s⟩ (M_R the machine searching for a solution of s) is a projection E_sys(R) ≤ K₀, one-one, length-increasing, projection-invertible. Fixed-shape encodings likewise.

**Corollary 1.4 (first-order collapse).** K₀, E_{m,δ}(Z) (m, δ as in Lemma 1.1, binary coefficients), E_sys and E_eq over Z, over every O_K, over Q (assuming Bhargava–Burungale), over the polynomial rings above, and the product fragments H_n (n ≥ the universal threshold) are pairwise isomorphic by bijections computable and invertible by Dlogtime-uniform AC⁰ circuits (first-order isomorphisms), hence by logspace and polynomial-time isomorphisms.

*Proof.* Each is c.e. and complete for the c.e. sets under projections (Theorems 1.2, 1.3 composed with the projection W_e ≤ K₀, x ↦ ⟨M_e, x⟩). Apply (Ag) with u = Dlogtime. The polynomial-time statement also follows directly from (BH), since all reductions above are one-one, length-increasing and invertible. ∎

## 2. Where the collapse stops (1): the length convention

**Lemma 2.1.** Let h : Σ* → Σ* be a bijection such that |h(x)| = ℓ(|x|) for a function ℓ. Then ℓ(n) = n for all n, i.e. h maps Σ^n onto Σ^n.

*Proof.* h is injective on Σ^n, so 2^n ≤ 2^{ℓ(n)}, i.e. ℓ(n) ≥ n. For each m the set Σ^m is the disjoint union of the images h(Σ^n) over the n with ℓ(n) = m, all of which satisfy n ≤ m. So 2^m = Σ_{n ∈ N_m} 2^n with N_m ⊆ {0, …, m} a set of distinct integers. Since Σ_{n<m} 2^n = 2^m − 1 < 2^m, the set N_m must contain m, and then 2^m = 2^m + Σ_{n ∈ N_m∖{m}} 2^n forces N_m = {m}. So ℓ(m) = m for every m. ∎

**Theorem 2.2 (census invariant).** If A ≅ B via a length-determined bijection (in particular via any Dlogtime-uniform projection, NC⁰ or AC⁰ circuit family with fixed output length per input length, or any computable length-determined bijection), then |A ∩ Σ^n| = |B ∩ Σ^n| for every n.

**Theorem 2.3 (the collapse stops exactly at the length convention).** Let A be a set that is complete for the c.e. sets under projections, and A' := {bx : b ∈ Σ, x ∈ A}. Then:
(a) A ≅ A' by first-order isomorphisms (with the variable-length convention);
(b) A and A' are not isomorphic by any length-determined bijection, computable or not.

*Proof.* (a) A' is c.e. and A ≤ A' by x ↦ 0x, a projection, so A' is projection-complete; apply (Ag). (b) |A' ∩ Σ^{n+1}| = 2|A ∩ Σ^n|. If the censuses agreed at every length, c(n+1) = 2c(n) with c(0) ∈ {0,1}, so c(n) = 0 for all n or c(n) = 2^n for all n: A = ∅ or A = Σ*, neither of which is complete. ∎

So between first-order isomorphisms and arbitrary computable isomorphisms nothing separates the natural encodings, while every length-determined notion of isomorphism, however powerful, separates two encodings that differ by a padding bit. The invariant that survives below the collapse is the exact census sequence, which is an artefact of the encoding and not of the problem. In particular the depth-3 bound of AAR/AAIPR refers to the variable-length convention; under the fixed-length convention no isomorphism theorem of any strength holds for these sets.

## 3. Where the collapse stops (2): unary coefficients at fixed shape

**Theorem 3.1.** Let (m, δ) be any shape for which the fixed-shape problem over Z is undecidable (for instance the shape of Lemma 1.1). Then
(a) E^{un}_{m,δ}(Z) is computably isomorphic to K₀ (it is 1-complete);
(b) |E^{un}_{m,δ}(Z) ∩ Σ^{≤n}| ≤ (2n + 3)^{M} with M the number of monomials of the shape;
(c) E^{un}_{m,δ}(Z) is not p-isomorphic to K₀, and not isomorphic to it by any bijection h with |h(x)| ≤ p(|x|) and |h⁻¹(y)| ≤ p(|y|) for a polynomial p.

*Proof.* (a) E^{un}_{m,δ} is c.e., and K₀ ≤_m E^{un}_{m,δ} by composing an m-reduction to the binary fixed-shape problem with the (computable, exponential-length) translation of binary coefficients into unary. A c.e. m-complete set is creative, hence 1-complete and computably isomorphic to K₀ (Myhill 1955). (b) A well-formed string of length ≤ n has M coefficients each of absolute value ≤ n. (c) K₀ contains ⟨M_halt, x⟩ for every x (M_halt halts at once), so |K₀ ∩ Σ^{≤n}| ≥ 2^{n−c}. A bijection with polynomially bounded lengths maps K₀ ∩ Σ^{≤n} injectively into E^{un} ∩ Σ^{≤p(n)}, of size ≤ (2p(n)+3)^M, impossible for large n. ∎

Unbounded shapes with unary coefficients are still projection-complete: the Horner chain of Theorem 1.3 uses only coefficients 0, ±1, ±2 and bits. So the coefficient alphabet decides the polynomial-isomorphism type exactly at fixed shape:

| encoding | isomorphism type |
|---|---|
| fixed shape (m,δ) ≥ universal, binary coefficients | first-order isomorphic to K₀ |
| fixed shape, unary coefficients | computably isomorphic to K₀; not p-isomorphic (polynomially sparse) |
| unbounded shape, unary or binary coefficients; systems or single equations | first-order isomorphic to K₀ |
| any set complete under projections versus its one-bit padding | first-order isomorphic; never length-determined isomorphic |

## 4. Remarks and limits

* All m-complete c.e. sets are computably isomorphic (Myhill), but polynomially sparse ones (Theorem 3.1, or {1^n : n ∈ K}) are not p-isomorphic to K₀; so the collapse below computability needs a density hypothesis, and for natural encodings density is supplied by binary coefficients or by unbounded shape.
* We did not determine whether the isomorphisms of Corollary 1.4 can be taken of depth two for these particular sets (AAIPR show depth two fails for some complete sets), nor whether E^{un}_{m,δ}(Z) is complete under polynomial-time many-one reductions (sparseness does not obviously exclude it for c.e. sets).
* Rings in positive characteristic: the known undecidability proofs for F_q(t) interpret (N, +, |_p) rather than (N, +, ·); Theorem 1.3 does not apply as stated and we did not check a projection reduction there.

## 5. Weakest step

Corollary 1.4 rests on Agrawal's Theorem 7.1 (read in the author's journal version) and its closure hypothesis, which we checked holds for the c.e. sets. The only new arguments are Lemma 1.1 (the constant-term form, an elementary variant of Putnam's positive-value representation), the projection form of the Horner chain, Lemma 2.1 and Theorem 3.1; each is short. In Theorem 1.3 the claim that Diophantine definitions of Z are known in every O_K is taken from the cited papers.
