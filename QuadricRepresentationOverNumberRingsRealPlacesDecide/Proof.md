# Quadric families over rings of integers: the archimedean places decide

Written proof, not independently audited.

## 0. Setting and results

Fix a number field K of degree d with ring of integers O_K and a Z-basis ω_1 = 1, ω_2, …, ω_d of O_K. Elements of O_K are given by their coordinates in binary. A *diagonal quadric family of rank r over O_K* is

 q_1(a)y_1² + ⋯ + q_r(a)y_r² = n(a),  y ∈ O_K^r,

with q_i, n polynomials over O_K in parameters a ∈ O_K^k; S_U = {a : a solution exists}. We work on Ω = {a : n(a)Πq_i(a) ≠ 0}. The form is *isotropic at an archimedean place v* if it has a nontrivial zero over K_v (always at a complex place when r ≥ 2; at a real place iff the q_i(a) do not all have the same sign there). It is *totally definite* if K is totally real and at every real place the q_i(a) have one common sign.

Over K = Q the earlier package QuadricFibresDefiniteVersusIndefinite proved: indefinite rank ≥ 4 diagonal families are in NP ∩ coNP, and definite families of every rank ≥ 4 can be NP-complete. Here the same is done over O_K.

**Theorem A (PROVED, given the cited integral Hasse principle).** Let r ≥ 4. On the region Ω_iso ⊆ Ω where the form is isotropic at some archimedean place of K, S_U ∩ Ω_iso ∈ NP ∩ coNP, and it is decidable in deterministic polynomial time given the factorisations of the rational integers N_{K/Q}(2n(a)Πq_i(a)) and of the primes dividing them in O_K.

**Corollary B.** If K has a complex place, no diagonal quadric family of rank ≥ 4 over O_K is NP-hard (under polynomial-time many-one or Turing reductions) unless NP = coNP. In particular over Z[i] or Z[√−2].

**Theorem C (PROVED, deterministic reductions).** Let K be totally real and have infinitely many inert primes (true when [K:Q] is prime, when K/Q is cyclic, and for K = Q). Then for every r ≥ 4 there is a totally definite diagonal family of rank r over O_K that is NP-complete. For r = 5:

 x² + b(z_1² + z_2² + z_3² + z_4²) = A,  parameters b, A ∈ Z ⊂ O_K;

for r = 4: 2x² + bΣ_{i=1}^{3}(w_i² + w_i) = 2A (diagonal after completing squares); for r ≥ 6: the r = 5 family padded by c(z_5² + ⋯).

**Corollary D (the real places decide, rank ≥ 4).** For K = Q, for every K with a complex place, and for every totally real K with infinitely many inert primes: assuming NP ≠ coNP, a rank ≥ 4 diagonal quadric family over O_K can be NP-hard on a region only if the form is totally definite there, and totally definite NP-complete families exist exactly when K is totally real. The same quadratic polynomial x² + b(z_1² + ⋯ + z_4²) − A is NP-complete over Z and over Z[√2], and in NP ∩ coNP over Z[i].

The analogous statements for rank 2 and 3 are not addressed here (rank 2 is a norm-torus question, rank 3 involves spinor exceptions; both are treated over Q in earlier packages).

## 1. Proof of Theorem A

**(HP) Integral Hasse principle, cited.** Let Q be a nondegenerate quadratic form over K in r ≥ 4 variables, isotropic at some archimedean place, n ∈ K^×, and L an O_K-lattice coset in K^r. If Q(x) = n has a solution in the completion of L at every finite place 𝔭 (and a real solution at every real place), then it has a solution in L. This is strong approximation for Spin(Q) (noncompact at the isotropic place; for r = 4 with square discriminant both factors SL_1(D) are noncompact there, since an isotropic quaternary form of square discriminant is a sum of two hyperbolic planes), together with Br(X) = Br(K) for X = {Q = n}, a homogeneous space of Spin(Q) with simply connected stabiliser Spin(r − 1). References: M. Eichler, M. Kneser (strong approximation for spin groups); J.-L. Colliot-Thélène and F. Xu, Compositio Math. 145 (2009), §6, for representations by forms in ≥ 4 variables. For our diagonal families L = O_K^r.

**Real places.** At a real place v where the form is definite with the sign of q_i opposite to that of n, there is no real point and a ∉ S_U. Signs of elements of K with polynomially many bits at the (fixed) real embeddings are computable in polynomial time.

**Good primes.** Let M := N_{K/Q}(2n Πq_i) ∈ Z ∖ {0}. If 𝔭 ∤ M, all q_i and n are 𝔭-units, and 𝔭 is odd. The reduction Σ q̄_iy_i² = n̄ over the finite field k_𝔭 is a nondegenerate form in r ≥ 2 variables, which represents every nonzero element of k_𝔭; a point with some y_i ≠ 0 lifts by Hensel's lemma in that variable (derivative 2q_iy_i is a unit). So only the primes dividing M matter.

**Bad primes: a valuation descent.** Fix 𝔭 | M with uniformiser π and e = v_𝔭(2). Write q_i = π^{v_i}u_i with u_i units. Normalise: if m = min v_i > 0, the left side lies in π^mO_𝔭, so there is no solution unless π^m | n, in which case divide the equation by π^m. Let I_0 = {i : v_i = 0}.

(T) *Terminal test:* is there a solution with y_i a unit for some i ∈ I_0?
- 𝔭 odd (e = 0): exactly when there is ȳ ∈ k_𝔭^{I_0}, not all zero, with Σ_{I_0}ū_iȳ_i² = n̄ (the other terms vanish mod 𝔭). For |I_0| ≥ 3 always; for |I_0| = 2 always if n̄ ≠ 0, and iff −ū_1ū_2 is a square in k_𝔭 if n̄ = 0; for |I_0| = 1 iff n̄/ū_1 is a nonzero square. Squares in k_𝔭 are tested by Euler's criterion. Lifting: Hensel's lemma in y_i, derivative a unit.
- 𝔭 dyadic (e ≥ 1; there are at most d such 𝔭, a fixed finite set): search all residues mod 𝔭^{2e+1} of the variables with v_i ≤ 2e (the others contribute 0 mod 𝔭^{2e+1}), requiring y_i a unit for some i ∈ I_0, for a solution mod 𝔭^{2e+1}. This is a search over at most |O_K/𝔭^{2e+1}|^r ≤ 2^{d(2e+1)r} residues, a constant for fixed K and r. A solution mod 𝔭^{2e+1} lifts by Hensel's lemma in y_i, since v_𝔭(F) ≥ 2e + 1 > 2v_𝔭(∂F/∂y_i) = 2e; conversely a solution with y_i a unit reduces to one.

(R) Otherwise every solution has π | y_i for all i ∈ I_0. Substitute y_i = πy_i' for i ∈ I_0: the coefficients q_i (i ∈ I_0) acquire π². Now all valuations are ≥ 1; renormalise by dividing by π^{m'}, m' = new minimum ≥ 1, which requires π^{m'} | n and lowers v_𝔭(n) by m' ≥ 1.

Every solution is detected by (T) at the first level at which some variable with a unit coefficient is a unit, and otherwise descends through (R). Each (R) step lowers v_𝔭(n), so the depth is ≤ v_𝔭(n) + 1, which is polynomial (v_𝔭(n) ≤ log_2 |N(n)|). Each level costs polynomial time (Euler's criterion in k_𝔭, or a constant-size search at dyadic 𝔭). Hence 𝔭-adic solvability is decided in polynomial time given 𝔭.

**Prime ideals.** Given a rational prime p | M, the primes 𝔭 | p are obtained by factoring the minimal polynomial of a generator of K modulo p (for the finitely many p dividing the index, by the standard Round-2 method; a fixed finite set for fixed K). For a certificate, the factorisation modulo p is supplied and checked: the factors multiply out, and each is irreducible (Rabin's deterministic test, polynomial time for fixed degree).

**Conclusion.** Given the prime factorisation of M (each prime checked by AKS) and the prime ideals above each p | M, the procedure "real signs; descent at every 𝔭 | M" is deterministic polynomial time and, by (HP), correct on Ω_iso. Both a YES and a NO answer are therefore certified by the factorisation data: S_U ∩ Ω_iso ∈ NP ∩ coNP. ∎

*Remark.* NP membership over O_K cannot simply be read off from a small-solution theorem, as over Z (Dietmann): the certificate here is the factorisation, and the existence of a solution is guaranteed by (HP), not exhibited.

## 2. Proof of Theorem C

### 2.1 A Manders–Adleman-type reduction with a prescribed set of primes

**Lemma 2.1 (PROVED).** Let P be any infinite set of odd primes such that the first m elements of P above any bound can be listed in time polynomial in m and the bound's bit length. Then the following problem is NP-hard under deterministic polynomial-time reductions, even restricted to moduli b = Π p_i^{k_i} with distinct p_i ∈ P: given b, A, c, is there x ∈ Z with |x| ≤ c and x² ≡ A (mod b)?

*Proof.* Reduce PARTITION: positive integers w_1, …, w_n; are there signs ε_i with Σ ε_iw_i = 0? Put W = 1 + Σw_i. Take the n smallest primes p_1 < ⋯ < p_n in P, and the least exponents k_i with m_i := p_i^{k_i} > max(6nW, 64); then k_i ≤ log_3(6nW) + 4, polynomially many bits. Put b = Π m_i and B_i = b/m_i.

Choose integers κ_i with p_i ∤ κ_i and |κ_i/m_i − w_i/W| ≤ 3/(2m_i) (take the nearest integer to m_iw_i/W, moved by ±1 if divisible by p_i); then 1 ≤ κ_i ≤ m_i − 1. Let θ_i = κ_iB_i. Then θ_i ≡ 0 (mod m_j) for j ≠ i, and θ_i is a unit mod p_i (B_i and κ_i are prime to p_i). Let A ≡ Σ θ_i² (mod b) (any representative; fixed below), η = Σ_i 3/(2m_i) ≤ 3n/(2m_1) < 1/(4W), and c = ⌊bη⌋.

*Solutions of the congruence.* Modulo m_i, A ≡ θ_i². Since θ_i is a unit and p_i is odd, x² ≡ θ_i² (mod p_i^{k_i}) iff x ≡ ±θ_i (mod p_i^{k_i}) (the factors x − θ_i and x + θ_i differ by the unit 2θ_i, so one of them is a unit). By the Chinese remainder theorem the solutions are exactly x ≡ Σ ε_iθ_i (mod b), ε ∈ {±1}^n. Now Σ ε_iθ_i = b·Σ ε_iκ_i/m_i, and Σ ε_iκ_i/m_i = S/W + δ with S = Σ ε_iw_i and |δ| ≤ η. The least absolute value of an integer ≡ Σ ε_iθ_i (mod b) is b·dist(S/W + δ, Z).
- If S = 0 it is ≤ bη, hence ≤ c.
- If S ≠ 0 then 0 < |S| < W, so dist(S/W, Z) ≥ 1/W and dist(S/W + δ, Z) ≥ 1/W − η > 3/(4W) > η; the least absolute value is > bη ≥ c.
So a solution x with |x| ≤ c exists iff the PARTITION instance is a yes-instance. All numbers have polynomially many bits. ∎

For P = all odd primes this is a form of the Manders–Adleman theorem; the point of the lemma is that any polynomially listable set of primes will do, which is what is needed over O_K.

### 2.2 The spread lemma

**Lemma 2.2.** Let ξ ∈ O_K, K totally real. If |σ(ξ) − τ(ξ)| < 1/2 for all embeddings σ, τ, then ξ ∈ Z.

*Proof.* Let m be the integer nearest to σ_1(ξ). For every σ, |σ(ξ − m)| ≤ |σ(ξ) − σ_1(ξ)| + |σ_1(ξ) − m| < 1/2 + 1/2 = 1. So |N_{K/Q}(ξ − m)| < 1, and ξ − m ∈ O_K forces ξ − m = 0. ∎

### 2.3 The reduction (r = 5)

Let P be the set of rational primes inert in K, with the finitely many divisors of 2·disc(K) removed. By Chebotarev's theorem P has positive density when the Galois closure of K has an element acting on the d embeddings as a d-cycle; this holds for K cyclic, and for d prime (a transitive group of prime degree contains a d-cycle). The n smallest elements of P above a bound are found deterministically: test consecutive integers for primality (AKS) and for inertness (the minimal polynomial of a fixed generator of O_K-index prime to p is irreducible mod p; Rabin's test), and positive density bounds the search by a polynomial (the constants depend only on K).

Given a PARTITION instance, build (b, A, c) by Lemma 2.1 with this P, and choose the representative A ≡ Σθ_i² (mod b) with c² − b < A ≤ c². Output the instance x² + b(z_1² + ⋯ + z_4²) = A.

*Yes ⇒ solution.* Take x ∈ Z with |x| ≤ c and x² ≡ A (mod b). Then u := (A − x²)/b is an integer and A − x² > (c² − b) − c² = −b, so u ≥ 0. By Lagrange, u = z_1² + ⋯ + z_4² with z_j ∈ Z ⊂ O_K.

*Solution ⇒ yes.* Let (x, z) ∈ O_K^5 be a solution. At every real embedding σ, σ(x)² ≤ σ(x)² + bΣσ(z_j)² = A, so |σ(x)| ≤ √A ≤ c. Also x² ≡ A (mod bO_K). For each i, p_i is inert, so O_K/p_iO_K is the field with p_i^d elements and O_K/p_i^{k_i}O_K is a local ring with residue field of odd characteristic; as in Lemma 2.1, x ≡ ±θ_i (mod p_i^{k_i}O_K) (θ_i is a unit there). By the Chinese remainder theorem x ≡ s (mod bO_K) with s = Σ ε_iθ_i ∈ Z. Let ξ = (x − s)/b ∈ O_K. For embeddings σ, τ: |σ(ξ) − τ(ξ)| = |σ(x) − τ(x)|/b ≤ 2c/b ≤ 2η < 1/2. By Lemma 2.2, ξ ∈ Z, so x ∈ Z, with |x| ≤ c and x² ≡ A (mod bO_K ∩ Z = bZ). By Lemma 2.1 the PARTITION instance is a yes-instance.

*Membership in NP.* At every real place, |σ(x)|, |σ(z_j)| ≤ √A·max(1, b^{−1/2}); the coordinates of x, z_j in the basis ω are then bounded by a polynomial-size number (invert the matrix (σ_j(ω_l))). So a solution, if any, has polynomial size. ∎

### 2.4 r = 4 and r ≥ 6

*r = 4.* Output 2x² + bΣ_{i=1}^3(w_i² + w_i) = 2A with the same (b, A, c). (b is odd.) *Yes ⇒ solution:* Gauss: every integer u ≥ 0 is a sum of three triangular numbers w(w + 1)/2 with w ∈ Z. *Solution ⇒ yes:* at every real σ, σ(w_i)² + σ(w_i) ≥ −1/4, so σ(x)² ≤ A + 3b/8. From the equation, 2(x² − A) ∈ bO_K, and 2 is invertible mod b, so x² ≡ A (mod bO_K). As before x ≡ s (mod bO_K) with s ∈ Z, and the spread of (x − s)/b is ≤ 2√(A + 3b/8)/b ≤ 2√(c² + b)/b < 1/2 (because c ≤ bη < b/(4W) ≤ b/8 and b ≥ m_1 > 64, so c² + b < b²/64 + b²/64 < b²/16). So x ∈ Z, x² ≡ A (mod b) and x² ≤ A + 3b/8; since x² ≡ A (mod b), x² ≤ A ≤ c². Conclude by Lemma 2.1. Completing squares, 2x² + (b/2)Σ(2w_i + 1)² = 2A + 3b/4: a totally definite diagonal form of rank 4.

*r ≥ 6 (padding).* Add C·(z_5² + ⋯ + z_{r−1}²) with C = A + 1. If some z_j ≠ 0 (j ≥ 5) then |N(z_j)| ≥ 1, so |σ(z_j)| ≥ 1 for some real σ, and at that σ the left side is ≥ C > A, impossible. So solutions have z_j = 0 for j ≥ 5 and the r = 5 analysis applies. ∎

## 3. Self-check (adversarial)

- *Deterministic primes.* Lemma 2.1 uses only the n smallest suitable primes and prime powers to make the moduli large; no prime of exponential size is searched for. (Using primes p_i > 6nW directly would need deterministic prime finding at exponential scale, which is not available.)
- *Square roots modulo inert prime powers.* In O_K/p^kO_K, a local ring whose maximal ideal is pO_K/p^k, the factors x ∓ θ differ by 2θ, a unit, so they cannot both lie in the maximal ideal; the one that does is ≡ 0 mod p^k because the product is. Correct for inert p only: if p splits, the sign could differ between the primes above p and x need not be congruent to an integer.
- *Rationality.* The spread lemma needs all conjugates of (x − s)/b close; we have it because x is bounded at every real place (total definiteness) while b is much larger than c. At a complex place there is no such bound, consistent with Theorem A.
- *Theorem A uses (HP) with real solvability.* On Ω_iso, a definite real place with the wrong sign is detected explicitly; at an isotropic place real solvability is automatic.
- *Dyadic descent.* Variables with v_i ≥ 2e + 1 contribute 0 mod 𝔭^{2e+1} for every value, so restricting the search to the others loses nothing; the requirement "some y_i with v_i = 0 is a unit" is what makes Hensel's lemma apply.
- **Weakest step:** the citation (HP) in the generality used (rank ≥ 4, arbitrary number field, isotropy at one archimedean place, non-primitive representations). It is classical (Eichler–Kneser strong approximation, Hsia–Kitaoka–Kneser for representations, Colliot-Thélène–Xu for the integral Brauer–Manin formulation) but it was not re-derived here. Theorem C does not depend on it.

## 4. Open questions

1. Totally real K without inert primes (for example biquadratic fields): are totally definite families of rank ≥ 4 still NP-hard? The reduction needs a modulus at which x² ≡ θ² forces x ≡ ±θ with one global sign; with split primes the signs decouple.
2. Rank 3 over O_K: the spinor-exception analysis of IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy needs dyadic spinor norm tables over general number fields.
3. Non-diagonal families over O_K: only the local test is missing (Jordan splittings over dyadic O_𝔭).

## References

- K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978).
- M. Eichler, Quadratische Formen und orthogonale Gruppen (1952); M. Kneser, Darstellungsmaße indefiniter quadratischer Formen, Math. Z. 77 (1961).
- J. S. Hsia, Y. Kitaoka, M. Kneser, Representations of positive definite quadratic forms, J. reine angew. Math. 301 (1978).
- J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by integral quadratic forms, Compositio Math. 145 (2009).
- O. T. O'Meara, Introduction to Quadratic Forms (1963).
- M. O. Rabin, Probabilistic algorithms in finite fields (1980) (deterministic irreducibility test); M. Agrawal, N. Kayal, N. Saxena, PRIMES is in P (2004).
- J. L. Lagrange (four squares); C. F. Gauss (three triangular numbers).
- Repository packages: QuadricFibresDefiniteVersusIndefinite, IndefiniteTernaryQuadricFamiliesAndTheQuadricDichotomy.
