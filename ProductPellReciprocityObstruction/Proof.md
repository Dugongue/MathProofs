# Product × Pell: a reciprocity obstruction in three-product systems

Informal written proofs, self-checked, not independently audited. No computation is used in any proof.

Status labels: PROVED-informal / OPEN / KILLED / QUOTED.

## 0. Setting

H_3 asks whether a linear system over Z together with three product constraints l·l' = l'' (integer affine forms
l, l', l'' in the unknowns) has an integer solution. Folders ThreeProductSystemsStrata and ThreeProductGenusOneCurves
reduce every possible hardness of H_3 to exact-rank-2 instances, and isolate the **product × Pell** stratum

 pq = L(r, t) + c, r² − d t² = up + vq + w (d > 0 not a square),

together with congruence conditions on (p, q, r, t) (the residue class carried by the normal form). Two things were
known about this stratum:

- size methods fail: ThreeProductSystemsStrata Proposition 7 gives an instance with infinitely many integer points on
  every fibre q = κ ≠ 0;
- in the sub-case u = v = 0 the instance asks whether some term of a Pell-type sequence N_k = L(r_k, t_k) + c (k in an
  arithmetic progression) has a factorisation N_k = P·Q with (P, Q) in prescribed residue classes
  (ThreeProductGenusOneCurves §3).

Here we show that the second formulation carries a genuinely global obstruction: an instance of the simplest shape
(L = r, c = 0, u = v = 0, w = 1, d = 2) which is solvable modulo every integer and over R, has infinitely many
integer points once a single congruence is dropped, and has no integer solution. The proof is quadratic reciprocity in
its most elementary form (quadratic characters of the prime divisors), driven by a descent on the Pell conic.

## 1. The instance

For an integer a and a modulus m with 8 | m, let I(a, m) be the system in unknowns p, q, r, t, p_1, t_1:

 p·q = r, r·r − 2·(t·t) = 1, t = 4t_1, p = a + m p_1.

It has three product constraints (pq, rr, tt) and is an H_3 instance. Its exact rank is 2 (product values (pq, r², t²)
are constrained by the two independent relations pq = r and r² − 2t² = 1, and pq = r is affine in the arguments), the
kernel of the value map is spanned by κ = (0, 2, 1), and the quadratic part r² − 2t² on the span of the arguments
r, t is indefinite and anisotropic over Q. So I(a, m) lies in the product × Pell stratum of ThreeProductSystemsStrata
§3, in its sub-case u = v = 0.

## 2. Descent on the Pell conic

**Lemma 1.** Let r, t be integers with r² − 2t² = 1 and 4 | t. Then there are integers a, b with

 |r| = 4a² + 1 = 2b² − 1.

**PROVED-informal.**

*Proof.* Replacing r by −r we may assume r ≥ 1. Since r² = 1 + 2t², r is odd; then r² ≡ 1 (mod 8) gives 2t² ≡ 0
(mod 8), so t is even (here this is anyway given). Put t = 2s, A = (r − 1)/2, B = (r + 1)/2. These are consecutive
non-negative integers, hence coprime, and

 AB = (r² − 1)/4 = 2t²/4 = 2s².

Exactly one of A, B is even. Since A, B are coprime and non-negative with product 2s², the even one is twice a square
and the odd one is a square (compare p-adic valuations prime by prime; the prime 2 occurs only in the even factor, and
in 2s² with odd exponent). Two cases, with s = ab in both:

Case 1: A = 2a², B = b². Then r = 2A + 1 = 4a² + 1 and r = 2B − 1 = 2b² − 1.

Case 2: A = b², B = 2a². Then B − A = 1 reads 2a² − b² = 1, so b is odd. Since 4 | t, s = ab is even, so a is even and
2a² ≡ 0 (mod 8). Then b² = 2a² − 1 ≡ −1 (mod 8), impossible for a square.

So Case 1 holds. □

**Lemma 2.** If r² − 2t² = 1 and 4 | t, then every prime divisor ℓ of r satisfies ℓ ≡ 1 (mod 8). Consequently every
integer divisor P of r satisfies P ≡ ±1 (mod 8). **PROVED-informal.**

*Proof.* r is odd, so ℓ is odd. By Lemma 1, ℓ | 4a² + 1, so (2a)² ≡ −1 (mod ℓ) and −1 is a square mod ℓ:
ℓ ≡ 1 (mod 4). Also ℓ | 2b² − 1, so b is invertible mod ℓ and 2 ≡ (b⁻¹)² (mod ℓ): 2 is a square mod ℓ, so
ℓ ≡ ±1 (mod 8) (second supplement to quadratic reciprocity, QUOTED, standard). Together ℓ ≡ 1 (mod 8). A divisor P
of r is ± a product of such primes (r ≠ 0 because r is odd), hence P ≡ ±1 (mod 8). □

## 3. The obstruction

**Theorem 3.** Let 8 | m, gcd(a, m) = 1 and a ≡ ±3 (mod 8). Then:

(a) I(a, m) has no integer solution;

(b) I(a, m) has a solution modulo every positive integer n (all equations read as congruences mod n, the unknowns
integers), and a real solution;

(c) after dropping the single congruence p ≡ a (mod m), the system has infinitely many integer solutions.

**PROVED-informal.**

*Proof.* (a) In a solution, r² − 2t² = 1 and 4 | t, and p divides r = pq. By Lemma 2, p ≡ ±1 (mod 8). But p ≡ a
(mod m) and 8 | m give p ≡ ±3 (mod 8). Contradiction.

(b) First choose j so that p := a + mj is invertible mod n. For a prime ℓ | n with ℓ | m we have ℓ ∤ a (as
gcd(a, m) = 1), so every a + mj is a unit mod ℓ. For a prime ℓ | n with ℓ ∤ m, a + mj ≡ 0 (mod ℓ) for exactly one
class of j mod ℓ; avoid it. By the Chinese remainder theorem over the finitely many primes dividing n, such j exists.
Now put p_1 = j, r = 1, t = t_1 = 0, and q an integer with pq ≡ 1 (mod n). Then pq ≡ 1 = r, r² − 2t² = 1, t = 4t_1,
p = a + m p_1 all hold mod n. A real solution: r = 1, t = t_1 = 0, p = a (p_1 = 0), q = 1/a.

(c) Without p ≡ a (mod m), take p = 1, q = r and (r, t) any of the infinitely many integer points of r² − 2t² = 1
with 4 | t, for instance r_k + t_k√2 = (17 + 12√2)^k, k ≥ 0: by induction r_{k+1} = 17r_k + 24t_k is odd and
t_{k+1} = 12r_k + 17t_k ≡ 0 (mod 4). □

(If an odd prime ℓ divides both a and m, then ℓ | p | r while r² ≡ 1 (mod ℓ): a congruence obstruction mod ℓ, so
that case is not interesting; hence the hypothesis gcd(a, m) = 1.)

**Corollary 4 (KILLED: "congruences + size decide the product × Pell stratum").** The instance I(3, 8) is an H_3
instance in the product × Pell stratum which is solvable modulo every integer and over R and still has no integer
solution. So local solvability (solvability modulo every n together with a real solution) does not decide this
stratum, and the size-plus-congruence pattern of the decision procedures in TwoProductSystemsDecidable and
ThreeProductSystemsStrata cannot be extended to it unchanged: a decision procedure must also detect obstructions
coming from quadratic reciprocity on the prime divisors of Pell-type sequences. **PROVED-informal.**

The obstruction is invisible on each fibre and on each local piece: the "trivial" points r = ±1, t = 0 lift to every
p-adic and real completion with p in the prescribed class, but globally they force p = ±1.

## 4. Contrast: the parity of the Pell exponent decides

**Proposition 5.** Replace 4 | t by t ≡ 2 (mod 4) in I(a, 8). Then the system is solvable for every odd a:
a ≡ 1: (p, q, r, t) = (1, 3, 3, 2); a ≡ 7: (−1, −3, 3, 2); a ≡ 3: (3, 1, 3, 2); a ≡ 5: (−11, −9, 99, 70).
**PROVED-informal** (direct check: 3² − 2·2² = 1, 99² − 2·70² = 9801 − 9800 = 1, −11 ≡ 5 (mod 8), 70 ≡ 2 (mod 4)).

The integer points of r² − 2t² = 1 are ±(3 + 2√2)^k, and 4 | t exactly for even k (t_{k+1} = 2r_k + 3t_k with r_k odd
flips t mod 4 between 0 and 2). So the same Pell conic, restricted to odd exponents, has prime divisors in every odd
class, and restricted to even exponents only primes ≡ 1 (mod 8). The decision for this family therefore depends on
2-adic information on the exponent k, transported to the archimedean-free statement "all prime divisors are ≡ 1
(mod 8)" by the descent of Lemma 1.

## 5. What this says about H_3, and what stays open

- The product × Pell stratum, even its sub-case u = v = 0, L = r, c = 0, w = 1, does not satisfy the integral Hasse
  principle with congruence conditions (Theorem 3). This is the first H_3 stratum shown to need a global
  (reciprocity) step.
- **OPEN:** whether such reciprocity/descent obstructions are the only obstructions in this stratum (a positive answer
  would plausibly give decidability; we do not prove it). We have not checked whether the obstruction of Theorem 3 is a
  Brauer–Manin obstruction on an integral model; it is a descent obstruction of the elementary kind above.
- **OPEN:** decidability of H_3; the remaining strata listed in ThreeProductGenusOneCurves §4; congruent numbers and
  sums of three cubes in H_3; the thresholds m*(H) ∈ [3, 107] and m*(Q) ∈ [2, 54] (upper bounds conditional as in
  MultiplicativeComplexityThresholds) are unchanged.

## 6. Sources

- Repository folders ThreeProductSystemsStrata (§3, Proposition 7), ThreeProductGenusOneCurves (§3, §4),
  TwoProductSystemsDecidable, MultiplicativeComplexityThresholds — re-read for the setting.
- Quadratic reciprocity supplements: −1 is a square mod an odd prime ℓ iff ℓ ≡ 1 (mod 4); 2 is a square iff
  ℓ ≡ ±1 (mod 8). QUOTED, standard.
- Background on failures of the integral Hasse principle and the integral Brauer–Manin obstruction:
  J.-L. Colliot-Thélène, F. Xu, arXiv:0712.1957; A. Kresch, Yu. Tschinkel, arXiv:0709.1154; generalised affine
  Châtelet surfaces, arXiv:1802.10012. These were located by search, abstracts only; not used in any proof.
- Prior-art check: a web search did not find this instance or this statement for the Pell conic r² − 2t² = 1. The
  argument is classical in spirit (descent on a conic plus quadratic characters) and may well be folklore; no priority
  is claimed beyond its use for three-product systems.
