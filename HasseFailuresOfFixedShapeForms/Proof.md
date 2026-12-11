# Proofs: Hasse failures of fixed-shape forms are rare but not enumerable

Status: informal, not independently audited.

Notation. A *form of shape (d, N)* is a homogeneous polynomial F ∈ ℤ[v_1, …, v_N] of degree d. It has a *rational point* if F(v) = 0 for some v ∈ ℚ^N ∖ {0}. It is *everywhere locally soluble* (ELS) if it has a nonzero zero over ℝ and over ℚ_p for every prime p. Put

- SOLV(d, N) := forms of shape (d, N) with a rational point;
- HPF(d, N) := ELS forms of shape (d, N) with no rational point (failures of the Hasse principle).

Forms are coded by their coefficient vectors, so these are sets of integer vectors.

## Inputs

**Input A (Bhargava–Burungale, totally real version; arXiv:2612.08971, Corollary `cor:main`(2) and its proof, Proposition `prop:uniform-quartic`).** Take K = ℚ. There are an integer n_ℚ ≥ 1, a recursively enumerable undecidable set S ⊂ ℤ (codes of integer polynomials with an integer zero), and a single polynomial U(T, W_1, …, W_n) ∈ ℤ[T, W] of total degree at most 4 such that, for every t ∈ ℤ:

- if t ∈ S, then U(t, w) = 0 for some w ∈ ℤ^n;
- if U(t, w) = 0 for some w ∈ ℚ^n, then t ∈ S.

(The proof of Corollary (2) states both directions: "every solution has u ∈ ℤ … so t ∈ S" over any subring containing 1, in particular ℚ, and "t ∈ S supplies integer u, integer witnesses for F_K, and integer values for every intermediate variable".) The set S of codes of integer equations with an integer zero is Σ⁰₁-complete under many-one reductions (Davis–Putnam–Robinson–Matiyasevich). The statement of Corollary (2) itself bounds the number of variables by N_K and the degree by 4; the two directions above are from its proof. Padding W with unused variables we may and do assume n ≥ 4.

**Input B (Poonen–Voloch conjecture in the Fano range).** For d ≥ 2 and N − 1 ≥ d (Fano hypersurfaces in ℙ^{N−1}), N ≥ 4, when forms of shape (d, N) are ordered by the Euclidean norm of their primitive coefficient vectors, the proportion of ELS forms that fail the Hasse principle tends to 0. This is Poonen–Voloch [Conjecture 2.2(ii)]; it was proved by Browning, Le Boudec and Sawin [BLS, Theorem 1.1] in every case except cubic surfaces, and the cubic surface case is T. Browning and A. Zanoli, arXiv:2611.33932, Theorem 1.1 (`thm:main`); the sentence "Together with [BLS, Theorem 1.1], this proves the Poonen–Voloch conjecture [Conjecture 2.2(ii)] throughout the Fano range" is in §1 of 2611.33932. We use Input B only through this statement as quoted there; we have not opened BLS itself, and the precise range conditions of BLS are as stated in that paper.

**Classical inputs.** Legendre's three-square theorem (a positive integer is a sum of three integer squares iff it is not of the form 4^a(8b+7)); Selmer's cubic 3x³ + 4y³ + 5z³ has a nonzero zero over ℝ and over every ℚ_p but none over ℚ (Selmer, Acta Math. 85 (1951)).

## Lemma 1 (2-adic anisotropy)

The form E(x, y, z, w) := x² + y² + z² − 7w² has no nonzero zero over ℚ_2, hence none over ℚ.

*Proof.* Suppose E(x, y, z, w) = 0 with (x, y, z, w) ∈ ℤ_2^4 primitive (scale any nonzero ℚ_2-zero). Squares of 2-adic integers are ≡ 0, 1 or 4 mod 8. If w is odd, then 7w² ≡ 7 mod 8, but a sum of three squares is never ≡ 7 mod 8 (the residues 0, 1, 4 summed three at a time give 0, 1, 2, 3, 4, 5, 6 only). If w is even, then x² + y² + z² ≡ 0 mod 4; squares are 0 or 1 mod 4, so x, y, z are all even, and the vector is not primitive. ∎

## Lemma 2 (integral solvability at Z_0 = 1)

For every integer w, the equation x² + y² + z² = 7w² + 2 has an integer solution.

*Proof.* If w is even, 7w² + 2 ≡ 2 mod 4, so it is not of the form 4^a(8b+7) (for a = 0 it would be ≡ 7 mod 8, which is odd; for a ≥ 1 it would be ≡ 0 mod 4). If w is odd, w² ≡ 1 mod 8, so 7w² + 2 ≡ 1 mod 8, again not of that form. Legendre's theorem applies. ∎

## Lemma 3 (the encoding form of degree 8)

Put N_0 := 4n + 1 and use variables Z_0, and for j = 1, …, n the four variables W_j, X_{j1}, X_{j2}, X_{j3}. For t ∈ ℤ set

U^h_t(Z_0, W) := Z_0^4 · U(t, W/Z_0) ∈ ℤ[Z_0, W]  (homogeneous of degree 4, since deg_W U ≤ 4),

E_j := X_{j1}² + X_{j2}² + X_{j3}² − 7W_j² − 2Z_0²,

G_t := (U^h_t)² + Σ_{j=1}^{n} E_j⁴,

a form of shape (8, N_0) computable from t. Then G_t has a rational point iff t ∈ S.

*Proof.* (⇐) If t ∈ S take w ∈ ℤ^n with U(t, w) = 0 (Input A). Set Z_0 = 1, W = w, and use Lemma 2 to choose integers X_{j·} with E_j = 0. Then U^h_t(1, w) = U(t, w) = 0 and G_t vanishes at a nonzero integer point.

(⇒) Let G_t(v) = 0 with v ∈ ℚ^{N_0} ∖ {0}. All summands are squares of rational numbers, hence nonnegative reals, so U^h_t(v) = 0 and E_j(v) = 0 for every j. If Z_0 = 0, then E_j = 0 reads X_{j1}² + X_{j2}² + X_{j3}² = 7W_j², and Lemma 1 forces W_j = X_{j·} = 0 for every j; so v = 0, a contradiction. Hence Z_0 ≠ 0; scaling, Z_0 = 1, and then 0 = U^h_t(1, W) = U(t, W) with W ∈ ℚ^n. By Input A, t ∈ S. ∎

## Lemma 4 (an anisotropic ELS factor)

For N ≥ 3 let C_N(v_1, …, v_N) := S(v_1, v_2, v_3)² + Σ_{i=4}^{N} v_i^6, where S(x, y, z) := 3x³ + 4y³ + 5z³. Then C_N is a form of degree 6 with no rational point, and it has a nonzero zero over ℝ and over every ℚ_p.

*Proof.* A rational zero is a sum of nonnegative rationals equal to 0, so v_i = 0 for i ≥ 4 and S(v_1, v_2, v_3) = 0, whence v_1 = v_2 = v_3 = 0 by Selmer. Over a completion k ∈ {ℝ, ℚ_p}, take a nonzero zero (a, b, c) ∈ k³ of S (Selmer) and v = (a, b, c, 0, …, 0). ∎

## Theorem

Let N ≥ N_0 = 4n + 1, with n ≥ 4 as fixed in Input A, and let d ≥ 14 be even. Then:

1. SOLV(d − 6, N) and SOLV(d, N) are Σ⁰₁-complete.
2. HPF(d, N) is Π⁰₁-hard: there is a computable t ↦ F_t of shape (d, N) with every F_t ELS and F_t ∈ HPF(d, N) ⇔ t ∉ S. In particular HPF(d, N) is not recursively enumerable, and there is no algorithm that decides the Hasse principle for ELS forms of shape (d, N).
3. If moreover d ≤ N − 1 (Fano range), the forms in HPF(d, N) have density 0 among ELS forms of shape (d, N) (Input B). Thus at this fixed shape the Hasse principle holds for almost all ELS forms, the set where it holds (ELS ∩ SOLV) is recursively enumerable relative to ELS, and its exceptional set is density-zero yet not recursively enumerable.
4. There is no computable function β: ℕ → ℕ such that every form F ∈ SOLV(d, N) with coefficient norm ‖F‖ has a rational point of height ≤ β(‖F‖).

*Proof.* Padding. For N ≥ N_0 and even d ≥ 14, write N = N_0 + k and d = 14 + 2r. Let Y_1, …, Y_k be the extra variables and Q := (sum of squares of all N variables). Put

G'_t := (G_t + Σ_{i=1}^{k} Y_i^8) · Q^r,  F_t := G'_t · C_N.

G'_t has degree 8 + 2r = d − 6 and F_t has degree d.

Rational points of G'_t. Q is positive definite, so a nonzero rational zero of G'_t is a zero of G_t + ΣY_i^8; the Y_i vanish (sum of nonnegatives) and the remaining coordinates are a nonzero zero of G_t. Conversely a zero of G_t extends by Y = 0. So G'_t ∈ SOLV(d − 6, N) ⇔ t ∈ S by Lemma 3.

Rational points of F_t. Since ℚ is a field, F_t(v) = 0 iff G'_t(v) = 0 or C_N(v) = 0. C_N has no nonzero rational zero (Lemma 4), so F_t ∈ SOLV(d, N) ⇔ G'_t ∈ SOLV(d − 6, N) ⇔ t ∈ S.

Local solvability of F_t. Over each completion k, Lemma 4 gives a nonzero zero of C_N, hence of F_t. So every F_t is ELS.

(1) SOLV is Σ⁰₁ (search over integer points). The computable maps t ↦ G'_t and t ↦ F_t many-one reduce S, which is Σ⁰₁-complete, to SOLV(d − 6, N) and SOLV(d, N).

(2) Since every F_t is ELS, F_t ∈ HPF(d, N) ⇔ F_t ∉ SOLV(d, N) ⇔ t ∉ S. So the complement of S, which is Π⁰₁-complete, many-one reduces to HPF(d, N). A Π⁰₁-hard set is not Σ⁰₁. If an algorithm decided, for ELS inputs of shape (d, N), whether the Hasse principle holds, then applying it to the ELS forms F_t would decide S.

(3) The density statement is Input B applied to shape (d, N), which lies in the Fano range by hypothesis. The set ELS ∩ SOLV(d, N) is the intersection of ELS with a Σ⁰₁ set. Not recursively enumerable is (2).

(4) If β existed, a form F would lie in SOLV(d, N) iff F vanishes at some nonzero integer vector of norm ≤ β(‖F‖) (a rational point of height ≤ β has a primitive integer representative of that norm), a finite check, so SOLV(d, N) would be decidable, contradicting (1). ∎

The smallest shape in the Fano range produced by the proof is d = 14, N = max(4n + 1, 15) = 4n + 1 (since n ≥ 4).

## Remarks

**R1 (what is new and what is not).** That rational solvability of forms is undecidable once H10 over ℚ is negative is standard; fixed-ambient projective encodings already appear in the package ExistentialRankAndIsolatedPointsManinCrossover (Theorem 1, via Fehm–Hu arXiv:2612.13457). The points here are: (a) a fixed *shape* (degree and number of variables) from the single quartic of Bhargava–Burungale's Corollary (2), with an elementary 2-adic gadget instead of a covering argument; (b) the forcing of everywhere local solubility by multiplying by an anisotropic ELS factor, which turns undecidability of solvability into Π⁰₁-hardness of *Hasse failure*; (c) the juxtaposition with the now complete Poonen–Voloch theorem (Browning–Zanoli 2611.33932): in each large Fano shape, Hasse failures are a density-zero set that is not recursively enumerable.

**R2 (all failures produced are singular and reducible).** The forms F_t are reducible, so they lie on the discriminant locus, which itself has density 0. This is forced, not an artefact: Colliot-Thélène's conjecture predicts that smooth hypersurfaces of dimension ≥ 3 satisfy the Hasse principle, and under that conjecture HPF(d, N) consists of singular forms only for N ≥ 5. Whether HPF(d, N) ∩ {smooth} is non-recursively-enumerable for some fixed Fano shape is open; under Colliot-Thélène's conjecture it is empty, so a proof would refute the conjecture.

**R3 (completeness).** HPF(d, N) = ELS ∩ (complement of SOLV). If everywhere local solubility of an integral form is decidable, then HPF(d, N) is Π⁰₁ and hence Π⁰₁-complete. We do not prove that decidability here, so we state only Π⁰₁-hardness as proved.

**R4 (least height).** Item (4) contrasts with Browning–Zanoli, arXiv:2611.33932, Theorem 1.2 (`thm:height`): for almost all ELS cubic surfaces the least height is ≤ ψ(‖a_V‖) for any ψ with ψ(u)/u → ∞. In our shapes no computable bound holds for all solvable forms, only, at best, for almost all.

## References

- M. Bhargava, A. Burungale, arXiv:2611.16130 (ℤ is Diophantine in ℚ).
- M. Bhargava, A. Burungale, arXiv:2612.08971, Corollary `cor:main`(2), Proposition `prop:uniform-quartic`.
- T. Browning, A. Zanoli, arXiv:2611.33932, Theorems 1.1 and 1.2.
- T. Browning, P. Le Boudec, W. Sawin, The Hasse principle for random Fano hypersurfaces, Ann. of Math. 197 (2023), Theorem 1.1 (cited as stated in arXiv:2611.33932, §1).
- B. Poonen, J. F. Voloch, Random Diophantine equations, in: Arithmetic of higher-dimensional algebraic varieties (2004), Conjecture 2.2.
- E. Selmer, The Diophantine equation ax³ + by³ + cz³ = 0, Acta Math. 85 (1951).
