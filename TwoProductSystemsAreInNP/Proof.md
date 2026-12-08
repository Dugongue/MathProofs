# Two-product systems are in NP

Written proof, not independently audited.

## 0. Setting and results

**H_n.** Input: a linear system over Z and n constraints l·l' = l'', where l, l', l'' are integer affine forms in the unknowns; all numbers in binary. Question: is there an integer solution? Known before this package: H_0 ∈ P; H_1 ∈ NP and NP-hard under Las Vegas reductions (expected polynomial time, never wrong); H_2 decidable (package TwoProductSystemsDecidable); H_n undecidable for n ≥ 99. Whether H_2 ∈ NP was asked as an open question in the package NPHardnessWithOneParameterOrOneProduct, with the remark that H_2 contains Pell equations, whose least solutions can have exponentially many digits.

**Theorem 1 (PROVED).** H_2 ∈ NP. Hence H_2 is NP-complete under Las Vegas reductions.

**Theorem 2 (PROVED).** For every n ≥ 1, a *full* H_n instance (2n affinely independent arguments, n independent product combinations; definitions in §1) reduces to H_{n−1} by a nondeterministic polynomial-time guess of one bounded coordinate. Consequently full H_3 instances (the "free" stratum of FreeThreeProductSystemsDecidable, six independent arguments) form a problem in NP.

**Corollary 3.** The thresholds for H_n are now:
- polynomial time: n = 0 (and fails at n = 1 unless NP ⊆ ZPP);
- membership in NP: n ≤ 2 (and the full stratum of n = 3);
- decidability: n ≤ 2 known, n ≥ 99 undecidable.
So the least n with H_n ∉ NP satisfies 3 ≤ n ≤ 99 (an undecidable problem is not in NP). Whether H_3 is in NP, or even decidable, is OPEN.

Pell equations are not an obstruction to NP membership: they sit in the stratum of one quadratic equation in two unknowns, where Lagarias's succinct certificates apply.

## 1. Normal form (cited, with its complexity)

Lemma 1.6 of BilinearUsesAndIsotopes: every H_n instance is equivalent to a finite disjunction of instances

 (*) y ∈ Z^s, Φ(a_1(y)b_1(y), …, a_n(y)b_n(y)) = ψ(y),

where y ↦ (a_1, b_1, …, a_n, b_n) is affine and injective (so s ≤ 2n), Φ: Q^n → Q^e is a rational linear surjection and ψ is rational affine. e is the *exact rank*. The proof parametrises the linear system by Hermite normal form, splits off unimodular coordinates on which the arguments depend injectively, uses the Smith normal form of the coefficient matrix of the remaining unknowns, and splits y over residue classes modulo a fixed integer D, keeping those classes on which certain integral polynomials are divisible by the Smith invariants.

**Complexity.** Hermite and Smith normal forms are polynomial time (Kannan–Bachem). D has polynomially many bits, so the number of residue classes may be exponential, but a nondeterministic algorithm guesses the class c ∈ (Z/D)^s, checks the divisibility conditions at y = c in polynomial time, and substitutes y = c + Dy'. So: **H_n ∈ NP iff every instance (*) obtained this way is in NP, uniformly.** The data of (*) have polynomial size.

An instance is **full** if e = n and s = 2n. Then Φ is invertible and (*) reads a_ib_i = l_i(a, b) (i = 1..n), with the 2n arguments forming affine coordinates on a coset of a lattice.

**Lemma 1.1 (shift; from TwoProductSystemsDecidable, Lemma 1).** If l is affine in coordinates (a, b, X_1, …, X_k), then a·b = l reads (a − β)(b − α) = λ(X) + const, where α, β are the coefficients of a, b in l and λ is the rest. The shifted coordinates A = a − β, B = b − α range over cosets of (1/D')Z for a D' of polynomial size, so every nonzero value has |A|, |B| ≥ ε := 1/D'.

## 2. Full instances: Theorem 2

After shifting each constraint, A_iB_i = λ_i(A_j, B_j : j ≠ i). Let c_0 bound the constants and c_1 the coefficients of all λ_i. Either some A_i or B_i is 0 (a linear equation, which turns constraint i into the linear equation λ_i = 0), or, taking i with M_i = max(|A_i|, |B_i|) maximal,

 min(|A_i|, |B_i|) ≤ 2c_1(n − 1) + c_0/ε =: β.

(TwoProductSystemsDecidable, Lemma 1, Step 3.) β is a rational number of polynomially many bits. The nondeterministic reduction guesses i, which of A_i, B_i is small, and its value θ in the coset of (1/D')Z with |θ| ≤ β (polynomially many bits), or guesses that some coordinate is 0. Constraint i becomes linear, leaving an H_{n−1} instance of polynomial size. Conversely every disjunct implies the original instance. ∎

For n = 1 this is the elementary H_1 algorithm. For n = 2 the result is an H_1 instance, which is in NP (Theorem 3.1(b) of NPHardnessWithOneParameterOrOneProduct). For n = 3 the result is an H_2 instance, in NP by Theorem 1. This gives Theorem 2.

## 3. Proof of Theorem 1

By §1 it suffices to put each instance (*) with n = 2 into NP. Cases e = 0, e = 1, and e = 2 (then s ≤ 4 by injectivity; s = 4 is full).

### 3.1 e = 0

ψ(y) = 0 is a linear system: P.

### 3.2 e = 1: one quadratic equation in at most four unknowns

The instance is F(y) = 0 with F a rational quadratic polynomial in s ≤ 4 integer unknowns (clear denominators). Write F = Q(y) + L(y) + c.

**Lemma 3.1 (kernel reduction).** Let e ∈ Z^s be a nonzero integer vector in the radical of Q (Q(e) = 0 and the bilinear form B(e, ·) = 0), of polynomial size (it is found by linear algebra over Q). Then F(y + je) = F(y) + j·L(e) for all j ∈ Z.
- If L(e) ≠ 0: F has an integer zero iff some y with all coordinates in [0, |L(e)|) satisfies L(e) | F(y) (then y + je with j = −F(y)/L(e) is a zero; conversely reduce a zero modulo L(e)e along e after choosing coordinates with e a basis vector). Witness: that y, polynomially many bits.
- If L(e) = 0: F is constant along e. Choose a unimodular basis of Z^s whose first vector is the primitive vector of Qe ∩ Z^s (extended gcd, polynomial time); F does not depend on the first coordinate and the problem drops to s − 1 unknowns.

Repeat until Q is nonsingular on the remaining unknowns (at most four rounds). Then:
- s' ≥ 3 unknowns, nonsingular quadratic part: by Dietmann's theorem (Proc. LMS 86 (2003)), if F has an integer zero then it has one of height polynomial in the height of F. Witness: that zero.
- s' = 2: a binary quadratic Diophantine equation. By Lagarias (succinct certificates for binary quadratic Diophantine equations, FOCS 1979, arXiv math/0611209), solvability in nonnegative integers is in NP; integer solvability is the union of the four sign patterns (substitute y_i ↦ −y_i). Witness: Lagarias's certificate, which does not write the solution down (Pell-type least solutions can be exponentially long).
- s' ≤ 1: a univariate quadratic; rational roots in polynomial time.

So the e = 1 stratum is in NP.

### 3.3 e = 2, s = 4: full

Section 2 with n = 2.

### 3.4 e = 2, s ≤ 2

Then F_1 := a_1b_1 − l_1 and F_2 := a_2b_2 − l_2 are two quadratic polynomials in s ≤ 2 unknowns. If s ≤ 1 everything is univariate. If s = 2, compute G = gcd(F_1, F_2) in Q[y_1, y_2] (polynomial time). Integer zeros of G (a line: linear; a conic: binary quadratic, Lagarias) and the finitely many common zeros of F_1/G and F_2/G (at most 4 by Bézout; found by a resultant, a univariate polynomial of degree ≤ 4 with polynomial-size coefficients, and rational root finding) give all solutions. NP (with a Lagarias certificate in the conic case).

### 3.5 e = 2, s = 3: the new case

Now the four arguments a_1, b_1, a_2, b_2 are affine functions on Z^3 (in fact on a lattice coset of the 3-dimensional image), injective, so they satisfy exactly one affine relation

 R: ρ_1a_1 + ρ_2b_1 + ρ_3a_2 + ρ_4b_2 = κ, not all ρ_j zero,

and any three of them that are independent on the image are affine coordinates there. Since Φ is invertible, the instance reads a_1b_1 = l_1, a_2b_2 = l_2 with l_i affine.

**Case (i): R involves only one pair**, say ρ_3 = ρ_4 = 0. If ρ_2 = 0 then a_1 is constant, so a_1b_1 is affine and the instance is an H_1 instance: NP. Likewise if ρ_1 = 0. Otherwise b_1 = ρa_1 + κ' with ρ ≠ 0, and (a_1, a_2, b_2) are coordinates. Shift constraint 2 (Lemma 1.1): A_2B_2 = γ_2a_1 + c_2. Constraint 1 becomes a_1(ρa_1 + κ') = αa_2 + βb_2 + γa_1 + δ, i.e.

 αA_2 + βB_2 = q(a_1), q a quadratic polynomial with leading coefficient ρ ≠ 0.

If A_2 = 0 or B_2 = 0: linear equation, the rest is one quadratic in one variable or linear: P. Otherwise |A_2|, |B_2| ≥ ε and

 (|α| + |β|)·max(|A_2|, |B_2|) ≥ |q(a_1)|,  min(|A_2|, |B_2|) = |γ_2a_1 + c_2| / max(|A_2|, |B_2|).

So min(|A_2|, |B_2|) ≤ (|α| + |β|)(|γ_2||a_1| + |c_2|)/|q(a_1)|. Since |q(a_1)| ≥ |ρ|a_1²/2 once |a_1| exceeds a polynomially bounded threshold T, the right side is < ε for |a_1| > T' (polynomially many bits). Hence |a_1| ≤ T'. The witness is a_1 (polynomially many bits); then A_2B_2 = const and αA_2 + βB_2 = const, which has at most two solutions (a quadratic in one unknown) unless both constants and α, β vanish (then one product equal to a constant with a free coordinate: guess a divisor). In every subcase the witness has polynomial size. If α = β = 0, then q(a_1) = 0 gives at most two values of a_1, and A_2B_2 = γ_2a_1 + c_2 is a product equal to a known number (a divisor, or a linear condition if the number is 0).

**Case (ii): R involves both pairs.** Choose X ∈ {a_2, b_2} such that (a_1, b_1, X) are coordinates (possible: if ρ_4 ≠ 0 take X = a_2, else ρ_3 ≠ 0 and take X = b_2), and Y ∈ {a_1, b_1} such that (a_2, b_2, Y) are coordinates. Express l_1 in (a_1, b_1, X) and l_2 in (a_2, b_2, Y), and shift (Lemma 1.1):

 A_1B_1 = γ_1X̃ + c_1,  A_2B_2 = γ_2Ỹ + c_2,

where X̃ ∈ {A_2, B_2} and Ỹ ∈ {A_1, B_1} are the shifted versions of X and Y (the shifts change only the constants), c_1, c_2 rational of polynomial size.

If one of A_1, B_1, A_2, B_2 is 0, the corresponding constraint becomes linear and what remains is an H_1 instance (NP). Otherwise all four are ≥ ε in absolute value, and with C := max(|γ_1|, |γ_2|, |c_1|, |c_2|),

 |A_1B_1| ≤ C(|X̃| + 1) ≤ C(1 + 1/ε)|X̃|,  |A_2B_2| ≤ C(1 + 1/ε)|Ỹ|.

Multiplying, |A_1B_1A_2B_2| ≤ C²(1 + 1/ε)²|X̃||Ỹ|. Cancel X̃ (one of A_2, B_2) and Ỹ (one of A_1, B_1): the product of the two remaining coordinates, one from each pair, is at most C²(1 + 1/ε)², so each of them is at most C²(1 + 1/ε)²/ε =: β', a rational of polynomially many bits. The witness guesses which of these two is fixed and its value θ in its (1/D')Z-coset with |θ| ≤ β'. With, say, the pair-1 coordinate fixed, constraint 1 becomes linear (θ times the other factor equals an affine form), and what remains is an H_1 instance of polynomial size: NP. ∎

This completes the proof of Theorem 1. NP-hardness under Las Vegas reductions: H_1 ⊆ H_2 (add the product 0·0 = 0), and H_1 is NP-hard under Las Vegas reductions (the split family (bv + 2)w = a; Gallagher's theorem on primes in progressions to prime-power moduli; package PellTypeConicFamiliesAreNPHard, Proposition 2).

## 4. Remarks

1. **Where the witnesses are long.** Only in §3.2 with s' = 2 (binary quadratics of Pell type): there the certificate is Lagarias's compressed one. In §3.5 every solution is short in the sense that some coordinate is small and the rest is an H_1 instance, whose own witnesses are short (Cases 1–3 of the H_1 proof). So *the Pell phenomenon is the only source of exponentially long minimal solutions in H_2*: if an H_2 instance has no e = 1 binary disjunct of Pell type in its normal form, it has a solution of polynomial bit length whenever it has one.
2. **The genus-one curves in §3.5.** Case (ii) contains curves of genus 1: eliminating X̃ = A_2 from A_1B_1 = γ_1A_2 + c_1 and substituting into the second constraint gives a plane quartic in (A_1, B_1) with double points at the two points at infinity of the axes. Integral points on such curves are therefore polynomially bounded in this family (one coordinate is bounded by β' and the rest lies on a line), with no use of Baker's method or of announced effective Mordell bounds. This is special to the product structure: all points at infinity of the curve are rational, because the quadratic parts a_1^0b_1^0 and a_2^0b_2^0 are split.
3. **The integral Hasse failures of TwoProductSystemsDecidable** (the family F_n: PQT = T² + P + Q + n with congruences mod 5) are full H_2 instances, so their solvability is in NP with witness (k, a divisor of k³ + nk² + 1), and polynomial-time checkable; that package's hand table is exactly a run of this NP procedure.
4. **Deterministic hardness.** H_1 is NP-hard only under Las Vegas reductions (bounded H_1 deterministically); H_4 is NP-hard deterministically (NPHardnessWithOneParameterOrOneProduct, Theorem 3.1(e)). Deterministic NP-hardness of H_2 or H_3 is OPEN.

## 5. Self-check (adversarial)

- *Normal form residue classes.* The divisibility conditions of Lemma 1.6 are checked at the guessed class only; this is correct because they depend only on y mod D (stated in that lemma's proof).
- *Shift in §3.5 uses the right coordinates.* l_1 is affine on the 3-dimensional image, hence an affine function of any three coordinates that are independent there; (a_1, b_1, X) are independent exactly when R has a nonzero coefficient on the pair-2 coordinate other than X. Case (ii) assumes R has a nonzero coefficient in each pair, so both choices exist. If R involves one pair only, Case (i) applies; R ≠ 0 by injectivity with s = 3.
- *a_1, b_1 independent in Case (ii).* A dependence between a_1 and b_1 alone would be a second relation; there is only one.
- *Cancelling in Case (ii).* X̃ is a pair-2 coordinate and Ỹ a pair-1 coordinate, so after cancelling, one coordinate of each pair remains; their product is bounded and each is ≥ ε, so each is bounded. Fixing the pair-1 one makes constraint 1 linear (θ·other = γ_1X̃ + c_1), not constraint 2. Either choice works.
- *Size of the bounds.* ε = 1/D', C and β' are rationals with polynomially many bits, so guessing a value in a (1/D')Z-coset of [−β', β'] costs polynomially many bits even though there may be exponentially many candidates.
- *e = 1 with s = 3 or 4 but Q singular.* Lemma 3.1 handles each radical direction; the radical is computed over Q and saturated in Z^s.
- **Weakest step:** the citations in §3.2 — Dietmann's polynomial height bound in exactly the generality used (nonsingular quadratic part, ≥ 3 unknowns, inhomogeneous), and Lagarias's NP certificate covering every binary quadratic Diophantine equation with linear terms. Both are used in the same form in earlier packages of this project; neither was re-derived here.

## References

- J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations, FOCS 1979; arXiv math/0611209.
- R. Dietmann, Small solutions of quadratic Diophantine equations, Proc. London Math. Soc. 86 (2003).
- R. Kannan, A. Bachem, Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix, SIAM J. Comput. 8 (1979).
- P. X. Gallagher, Primes in progressions to prime-power modulus, Invent. Math. 16 (1972).
- Repository packages: BilinearUsesAndIsotopes (Lemma 1.6), TwoProductSystemsDecidable (Lemma 1, Theorem 2, the family F_n), NPHardnessWithOneParameterOrOneProduct (H_1 ∈ NP, Theorem 3.1), PellTypeConicFamiliesAreNPHard (Proposition 2), FreeThreeProductSystemsDecidable.
