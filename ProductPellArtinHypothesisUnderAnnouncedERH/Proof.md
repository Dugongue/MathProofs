# The Artin-type hypothesis of the product × Pell decision procedure follows from the announced ERH

Written proof, not independently audited. The conditional results depend on a statement announced without proof.

## 0. Setting

The repository packages ProductPellNonLucasBranches and ProductPellNonLucasBadPrimes decide integer solvability of

  pq = αr + βt,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),  gcd(ab, m) = 1

(a stratum of three-product systems), on the non-Lucas branches, by a 2-adic Kummer criterion. Necessity is
unconditional; sufficiency, and hence termination of the decision procedure on solvable instances, was proved
assuming the following hypothesis.

Notation: K = Q(√d), ε > 1 the fundamental solution of the Pell equation (a unit of norm 1), χ(ℓ) = (D/ℓ), and for a
prime ℓ ∤ 2d, G_ℓ the cyclic group of norm-one residues, of order ℓ − χ(ℓ) (F_ℓ^* if ℓ splits in K, the norm-one
subgroup of F_{ℓ²}^* if ℓ is inert).

**Hypothesis (H).** Let M ⊇ K be a finite Galois extension of Q, τ ∈ Gal(M/Q), and Q' a finite set of odd primes
containing every odd prime that divides [M : Q] or ramifies in M, and every odd prime q for which ε is a q-th power in
K. Then some good prime ℓ, unramified in M with Frobenius in the class of τ, has the property: for every odd prime
q ∉ Q' dividing |G_ℓ|, ε is not a q-th power in G_ℓ.

The announced statement used here is `ExtendedRiemannHypothesis.Statement` (L. Alpöge and coauthor, announced
statements, December 2026): for every number field F there is an entire function Z with Z(s) = (s − 1)ζ_F(s) for
Re s > 1, all of whose zeros with Re s > 0 lie on Re s = 1/2. This is the Riemann hypothesis for every Dedekind zeta
function, which is exactly what the classical arguments below use.

## 1. Galois description of the bad event at one prime q

Fix an odd prime q ∉ Q'. Let F_q := K(ζ_q, η), η^q = ε. Since the conjugate of ε over Q is ε^{−1}, the conjugates of η
are ζ_q^j η^{±1}, so F_q/Q is Galois. For σ ∈ Gal(F_q/Q) write χ(σ) = ±1 for its action on √d.

**Lemma 1.1.** Let ℓ be a good prime (ℓ ∤ 2qd), with Frobenius σ in Gal(F_q/Q). Then (q divides |G_ℓ| and ε is a
q-th power in G_ℓ) iff σ ∈ B_q := {σ : σ(ζ_q) = ζ_q^{χ(σ)} and σ(η) = η^{χ(σ)}}. The condition does not depend on the
choice of η.

*Proof.* Split case, χ = 1: q | ℓ − 1 iff σ fixes ζ_q; then ε is a q-th power in F_ℓ^* iff X^q − ε has a root mod a
prime above ℓ, iff (ζ_q being in the residue field) it splits completely, iff σ fixes η. Inert case, χ = −1: q | ℓ + 1
iff ℓ ≡ −1 (mod q) iff σ(ζ_q) = ζ_q^{−1}. The Frobenius acts on the residue field F_{ℓ²} as x ↦ x^ℓ. If σ(η) = η^{−1},
then η^ℓ = η^{−1} in the residue field, so η has norm one and ε = η^q is a q-th power in G_ℓ. Conversely if ε = y^q with
y^{ℓ+1} = 1, then y is a root of X^q − ε with Frob(y) = y^{−1}. Other roots ζ^j η satisfy the same relation exactly
when σ(ζ) = ζ^{χ}, so the condition is independent of the root. ∎

**Lemma 1.2 (degrees and disjointness).** Let n be a squarefree product of odd primes not in Q', and F_n the compositum
of the F_q, q | n. Then [MF_n : M] = Π_{q | n} q(q − 1), Gal(MF_n/M) = Π_q Gal(MF_q/M), and for each q the restriction
map identifies Gal(MF_q/M) with Gal(F_q/K).

*Proof.* Primes q | n are unramified in M, so M ∩ Q(ζ_n) = Q and [M(ζ_n) : M] = φ(n). Suppose η_q ∈ M(ζ_n) for some
q | n (η_q a q-th root of ε). Then M(ζ_q, η_q)/M is abelian, so x^q − ε has abelian splitting field over M. By
Schinzel's theorem on abelian binomials, ε^{w} = v^q for some v ∈ M, where w is the number of roots of unity in M;
q ∤ w because ζ_q ∉ M (q is unramified in M). So ε is a q-th power in M. Taking the norm to K, ε^{[M:K]} is a q-th power
in K, and q ∤ [M : K]; hence ε is a q-th power in K, contrary to q ∉ Q'. So ε is not a q-th power in M(ζ_n) for any
q | n, and Kummer theory over M(ζ_n) gives [M(ζ_n, ε^{1/n}) : M(ζ_n)] = n. Multiplicativity of degrees gives the
product decomposition, and F_q ∩ M = K by degrees, so Gal(MF_q/M) ≅ Gal(F_q/K). ∎

**Corollary 1.3.** For τ ∈ Gal(M/Q), the elements σ ∈ Gal(MF_n/Q) restricting to τ form a coset of
Gal(MF_n/M) of size Π q(q − 1), and exactly one of them restricts into B_q for every q | n simultaneously. Hence, for a
conjugacy class C of Gal(M/Q), the set C_n of σ ∈ Gal(MF_n/Q) with σ|_M ∈ C and σ|_{F_q} ∈ B_q for all q | n is a union
of conjugacy classes with |C_n| = |C| and |C_n|/|Gal(MF_n/Q)| = (|C|/[M:Q]) Π_{q | n} 1/(q(q − 1)).

*Proof.* In the fibre over τ, for each q the restrictions to F_q run once through the q(q − 1) elements of Gal(F_q/Q)
with the prescribed action on K (Lemma 1.2), and exactly one of these lies in B_q (the values on ζ_q and on η are
prescribed). Independence over q is the product decomposition. B_q is stable under conjugation (its definition is
intrinsic, by Lemma 1.1). ∎

## 2. Hooley's argument with a Frobenius condition

**Theorem 2.1 (CONDITIONAL on ExtendedRiemannHypothesis.lean).** Let M, C (a conjugacy class of Gal(M/Q)) and Q' be as
in (H). Let N(x) be the number of good primes ℓ ≤ x, unramified in M, with Frobenius in C, such that for no odd prime
q ∉ Q' with q | |G_ℓ| is ε a q-th power in G_ℓ. Then

  N(x) = δ·li(x) + o(x/log x),  δ = (|C|/[M:Q]) Π_{q odd, q ∉ Q'} (1 − 1/(q(q − 1))) > 0.

In particular (H) holds, with a set of primes of positive density.

*Proof.* This is C. Hooley's proof of Artin's conjecture under GRH, in the form with Frobenius conditions given by
H. W. Lenstra Jr. (1977), and, for the norm-one torus at inert primes, by P. Moree and P. Stevenhagen (2001). We record
the four ranges. Write P(y) for the product of odd primes q ≤ y not in Q'. Let ξ_1 = (1/6) log x, ξ_2 = √x/log² x,
ξ_3 = √x log x.

(i) Small q. By inclusion–exclusion over n | P(ξ_1), the number of ℓ ≤ x with Frobenius in C and not bad at any odd
q ≤ ξ_1, q ∉ Q', is Σ_{n | P(ξ_1)} μ(n) π_{C_n}(x, MF_n/Q) up to O(Σ_n [MF_n:Q]) primes that ramify. The conditional
effective Chebotarev theorem of Lagarias and Odlyzko requires the Riemann hypothesis for the Dedekind zeta function
of the field MF_n, which the announced statement provides; it gives π_{C_n}(x) = (|C_n|/|G_n|) li(x) + O(|C_n| √x log x
+ log d_{MF_n}) with |C_n| = |C| (Corollary 1.3). Since n ≤ P(ξ_1) ≤ x^{1/6 + o(1)}, the degree and log-discriminant
of MF_n are x^{1/3 + o(1)}, and there are 2^{π(ξ_1)} = x^{o(1)} values of n, the total error is x^{1/2 + o(1)}. The main
terms sum to δ li(x) + O(x/(ξ_1 log x)) (tail of the convergent product).

(ii) ξ_1 < q ≤ ξ_2. The number of ℓ ≤ x bad at q is at most π_{B_q}(x, F_q/Q) ≤ 2 li(x)/(q(q − 1)) + O(√x log(qx))
(again Lagarias–Odlyzko under the Riemann hypothesis for ζ_{F_q}, |B_q| = 2). Summing over primes q in the range gives
O(x/(ξ_1 log x)) + O((ξ_2/log ξ_2) √x log x) = O(x/log² x).

(iii) ξ_2 < q ≤ ξ_3. Bad at q implies ℓ ≡ ±1 (mod q). By Brun–Titchmarsh the count is
≪ Σ_q x/(q log(x/q)) ≪ (x/log x) Σ_{ξ_2 < q ≤ ξ_3} 1/q ≪ x log log x/log² x.

(iv) q > ξ_3. Bad at q implies the order of ε in G_ℓ is at most |G_ℓ|/q ≤ (x + 1)/ξ_3 < √x/log x, so a prime of K above
ℓ divides ε^j − 1 for some 1 ≤ j < √x/log x, and ℓ divides the nonzero integer N_{K/Q}(ε^j − 1), of absolute value
≤ (ε^j + 1)². The number of such ℓ is ≪ Σ_{j < √x/log x} j log ε ≪ x/log² x.

Adding up, N(x) = δ li(x) + O(x log log x/log² x). Finally δ > 0: |C| ≥ 1 and Π (1 − 1/(q(q − 1))) converges to a
positive number. ∎

**Remark 2.2.** Only the Riemann hypothesis for Dedekind zeta functions of the explicit fields MF_q and MF_n is used.
Neither Artin holomorphy nor the Dedekind conjecture (also announced) is needed: Lagarias–Odlyzko reduce to an abelian
extension L/E, and ζ_L is the product of the Hecke L-functions of the characters of Gal(L/E); these are entire except
the trivial one (which is ζ_E, with its only pole at s = 1), so every zero of every factor in Re s > 0 is a zero of
ζ_L.

## 3. Consequences for the product × Pell stratum

**Corollary 3.1 (CONDITIONAL on ExtendedRiemannHypothesis.lean).** On the non-Lucas branches, under the saturation
assumption (all primes of 2d·N(g) divide m), the instance is solvable iff the 2-adic Kummer criterion of
ProductPellNonLucasBranches (Theorem A) holds, and the procedure of its Corollary E is a decision procedure.

**Corollary 3.2 (CONDITIONAL on ExtendedRiemannHypothesis.lean).** Without the saturation assumption, the criterion
of ProductPellNonLucasBadPrimes (Theorem A′) is necessary and sufficient, and its Corollary E′ is a decision procedure.

*Proofs.* Those packages prove sufficiency from (H) applied to explicit fields M, M′ and classes τ, τ′ (their Lemma 4
and Theorem D / D′); Theorem 2.1 supplies (H). ∎

So, modulo the announced ERH, the product × Pell sub-strata pq = αr + βt, r² − dt² = 1 with unit congruence classes
for p, q are decidable on all branches treated so far (Lucas branches unconditionally, non-Lucas branches
conditionally), and size plays no role: the only obstruction is a 2-adic Kummer condition.

## 4. What the other announced statements do not do here

The effective subspace, Skolem and positivity statements do not bear on this stratum. The questions are about the
residue classes of divisors of the recurrence n_k = αr_k + βt_k (an Artin-type distribution question), not about
zeros or signs of a recurrence. The only announced input that matters is ERH.

## 5. Weakest step

The transfer of Hooley's range (i)–(iv) to the twisted (inert) case. It is the Moree–Stevenhagen setting, and Lemma 1.1
reduces the bad event to a Frobenius condition in F_q/Q, so the Chebotarev step is identical to the split case; we have
not re-derived the constants of the Lagarias–Odlyzko bound and have used it only in the form "error O(|C|√x log x +
log d_L)".

## 6. Sources

- C. Hooley, On Artin's conjecture, J. reine angew. Math. 225 (1967).
- H. W. Lenstra Jr., On Artin's conjecture and Euclid's algorithm in global fields, Invent. Math. 42 (1977).
- P. Moree, P. Stevenhagen, Prime divisors of the Lagarias sequence, J. Théor. Nombres Bordeaux 13 (2001).
- J. C. Lagarias, A. M. Odlyzko, Effective versions of the Chebotarev density theorem (1977).
- A. Schinzel, Abelian binomials, power residues and exponential congruences, Acta Arith. 32 (1977).
- Brun–Titchmarsh inequality: standard.
- Repository packages ProductPellNonLucasBranches, ProductPellNonLucasBadPrimes, ProductPellLucasBranches.
