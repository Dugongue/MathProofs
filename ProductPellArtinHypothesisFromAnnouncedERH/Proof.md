# The Artin-type hypothesis for product × Pell from the announced ERH: proof

## 0. Inputs

**The announced statement.** `ExtendedRiemannHypothesis.Statement` (L. Alpöge and coauthor, December 2026, released
without proof): for every number field F there is an entire function Z with Z(s) = (s − 1)ζ_F(s) for Re s > 1, and every
zero of Z with Re s > 0 has Re s = 1/2. This is the generalized Riemann hypothesis for the Dedekind zeta function of
every number field (trivial zeros lie in Re s ≤ 0, and Z(1) is the nonzero residue). We call it ERH below. It is
stronger than the earlier statement for totally real and CM fields used in the repository package
AxiomERHConsequences, and that weaker statement does not suffice here (Remark 5.1).

**The hypothesis to be proved.** From the repository package ProductPellNonLucasBranches (Section 3), in its notation:
K = Q(√d) with d > 1 not a square, ε = r_1 + t_1√d > 1 the fundamental solution of r² − dt² = 1 (so N(ε) = 1), ℓ is
good if ℓ ∤ 2d·N(g), and for a good ℓ, G_ℓ is the cyclic group of norm-one residues, of order ℓ − χ_D(ℓ) (F_ℓ^× if ℓ
splits in K, the norm-one subgroup of F_{ℓ²}^× if ℓ is inert).

> **Hypothesis (H).** Let M ⊃ K be a finite Galois extension of Q, τ ∈ Gal(M/Q), and Q′ a finite set of odd primes
> containing every odd prime that divides [M : Q] or ramifies in M, and every odd prime q for which ε is a q-th power
> in K. Then some good prime ℓ, unramified in M with Frobenius in the class of τ, has the property: for every odd prime
> q ∉ Q′ dividing |G_ℓ|, ε is not a q-th power in G_ℓ.

That package proves sufficiency (Theorem D) and the decision procedure (Corollary E) assuming (H), and its sequel
ProductPellNonLucasBadPrimes (Theorem D′, Corollary E′) uses the same (H). (H) was described there as "expected from
GRH" with the deduction not written out.

**Theorem 0 (CONDITIONAL on ERH).** Under the hypotheses of (H), the set of primes ℓ that are good, unramified in M,
have Frobenius in the conjugacy class C(τ) of τ, and satisfy "for every odd q ∉ Q′ with q | |G_ℓ|, ε ∉ G_ℓ^q", has
natural density (relative to all primes)

    δ = (|C(τ)| / [M : Q]) · ∏_{q odd prime, q ∉ Q′} (1 − 1/(q(q − 1)))  >  0.

In particular (H) holds.

Throughout, q denotes an odd prime not in Q′. Since Q′ contains the odd primes ramified in M ⊇ K, such q is
unramified in K, so q ∤ d.

## 1. Frobenius description of the bad event

For good ℓ ≠ q let E_q(ℓ) be the event: q | |G_ℓ| and ε ∈ G_ℓ^q. Let α > 0 be the real q-th root of ε and

    L_q := K(ζ_q, α).

**Lemma 1.1.** (a) L_q/Q is Galois, [L_q : K] = q(q − 1), and Gal(L_q/K) ≅ Z/q ⋊ (Z/q)^× (Kummer part ⋊ cyclotomic
part, acting by multiplication). (b) There is a unique c_q ∈ Gal(L_q/Q) with c_q(√d) = −√d, c_q(ζ_q) = ζ_q^{−1},
c_q(α) = α^{−1}; it is central of order 2. (c) L_q/Q is unramified at every prime not dividing q·disc(K).

*Proof.* (a) Q(ζ_q) is totally ramified at q and K is unramified at q, so K ∩ Q(ζ_q) = Q and [K(ζ_q) : K] = q − 1. If ε
were a q-th power in K(ζ_q), then K(α) ⊆ K(ζ_q) would be abelian, hence Galois, over K; as ε is not a q-th power in K
(q ∉ Q′), x^q − ε is irreducible over K and K(α)/K Galois forces ζ_q = (ζ_q α)/α ∈ K(α), so q − 1 divides
[K(α) : K] = q, impossible for odd q. Hence [L_q : K(ζ_q)] = q and [L_q : K] = q(q − 1), with the stated group. The
conjugates of α over Q are the q-th roots of ε and of ε′ = ε^{−1}, namely ζ_q^j α^{±1} ∈ L_q, so L_q/Q is Galois.
(b) Elements of Gal(L_q/Q) restricting to the conjugation of K send α to a q-th root of ε^{−1}, i.e. α ↦ ζ_q^b α^{−1},
and ζ_q ↦ ζ_q^a; counting, all q(q − 1) pairs (a, b) occur. For such σ with a = −1,
σ²(α) = σ(ζ_q^b α^{−1}) = ζ_q^{−b}(ζ_q^b α^{−1})^{−1} = ζ_q^{−2b} α, so σ² = 1 iff b = 0: this is c_q. It commutes with
the Kummer generator t: α ↦ ζ_q α (t c_q t^{−1}(α) = t c_q(ζ_q^{−1} α) = t(ζ_q α^{−1}) = ζ_q (ζ_q α)^{−1} = α^{−1}) and with the
cyclotomic generators (which fix α and √d); since these together with c_q generate Gal(L_q/Q), c_q is central.
(c) ε is a unit, so x^q − ε has discriminant ±q^q ε^{q−1}, a unit away from q. ∎

**Lemma 1.2.** For good ℓ ≠ q: E_q(ℓ) holds iff Frob_ℓ ∈ D_q := {1, c_q} in Gal(L_q/Q). Both elements are central,
so D_q is a union of two conjugacy classes, and |D_q| / [L_q : Q] = 1/(q(q − 1)).

*Proof.* ℓ is unramified in L_q by Lemma 1.1(c) since ℓ ∤ 2dq.
*Split ℓ* (χ_D(ℓ) = 1), λ | ℓ in K with residue field F_ℓ; G_ℓ ≅ F_ℓ^× via reduction modulo λ (because ε ε′ = 1). If
E_q(ℓ): q | ℓ − 1, so ζ_q ∈ F_ℓ and λ splits completely in K(ζ_q); x^q − ε has a root modulo λ, hence q distinct roots
(ℓ ∤ qε), so by Dedekind–Kummer every prime above λ splits completely in L_q; thus Frob_ℓ = 1. Conversely Frob_ℓ = 1
gives ℓ ≡ 1 mod q and a root of x^q − ε modulo λ.
*Inert ℓ* (χ_D(ℓ) = −1), λ = ℓO_K with residue field F_{ℓ²}. If q | ℓ + 1 then q ∤ ℓ − 1 (q odd), so the q-Sylow
subgroups of G_ℓ and of the cyclic group F_{ℓ²}^× coincide, and an element of G_ℓ is a q-th power in G_ℓ iff it is
one in F_{ℓ²}^×. So E_q(ℓ) iff ℓ ≡ −1 mod q and λ splits completely in L_q/K. In that case Frob_ℓ restricts to the
conjugation on K, acts on ζ_q by ζ_q ↦ ζ_q^ℓ = ζ_q^{−1}, and Frob_ℓ² = Frob_λ = 1, so Frob_ℓ = c_q by Lemma 1.1(b).
Conversely Frob_ℓ = c_q gives ℓ inert, ℓ ≡ −1 mod q and Frob_λ = c_q² = 1.
Finally |D_q| = 2 and [L_q : Q] = 2q(q − 1). ∎

## 2. Independence

For squarefree n whose prime factors are odd and not in Q′, let L_n be the compositum of the L_q, q | n.

**Lemma 2.1.** (a) Gal(L_n/K) = ∏_{q | n} Gal(L_q/K), so [L_n : K] = ∏_{q|n} q(q − 1). (b) M ∩ L_n = K. Hence
Gal(M L_n/Q) is the fibre product over Gal(K/Q) of Gal(M/Q) and the Gal(L_q/Q), q | n.

*Proof.* (a) K ∩ Q(ζ_n) is unramified over Q at every prime (ramification would have to occur both at a prime dividing
n and at a prime ramified in K, and these sets are disjoint), so it is Q by Minkowski, and [K(ζ_n) : K] = φ(n). For
q | n, ε is not a q-th power in K(ζ_n) (the argument of Lemma 1.1(a) with K(ζ_n) in place of K(ζ_q): K(α) would be
Galois over K). By Kummer theory over K(ζ_n), [K(ζ_n, ε^{1/n}) : K(ζ_n)] = n, and K(ζ_n, ε^{1/n}) = L_n. So
[L_n : K] = nφ(n) = ∏ q(q − 1), and the restriction map into the product is an isomorphism.
(b) E := M ∩ L_n is Galois over K. A finite prime of K ramified in E is ramified in M, hence lies over 2 or over a
prime of Q′, and is ramified in L_n, hence lies over a prime dividing n; these are disjoint, so E/K is unramified at
all finite primes. Let N = Gal(L_n/E), a normal subgroup of G = ∏_{q|n} (Z/q ⋊ (Z/q)^×) containing every inertia group.
For a prime 𝔓 of L_n over q | n, the inertia group lies in the q-th factor (the other L_{q′} are unramified at q) and
maps onto (Z/q)^× (Q(ζ_q) is totally ramified at q). So N contains some (s, γ) in the q-th factor with γ a generator of
(Z/q)^×, γ ≠ 1; commutators with the Kummer part give (γ − 1)·Z/q = Z/q ⊆ N; so N contains the whole q-th factor. Hence
N = G and E = K. The fibre product statement follows from (a), (b) and the Galois correspondence. ∎

**Lemma 2.2 (local densities).** Let C_n ⊆ Gal(M L_n/Q) be the set of σ with σ|_M ∈ C(τ) and σ|_{L_q} ∈ D_q for all
q | n. Then C_n is stable under conjugation and

    |C_n| / [M L_n : Q] = (|C(τ)| / [M : Q]) · ∏_{q | n} 1/(q(q − 1)).

*Proof.* By Lemma 2.1, σ ↦ (σ|_M, (σ|_{L_q})_q) identifies Gal(ML_n/Q) with tuples agreeing on K. If τ|_K = 1, the
L_q-components lie in Gal(L_q/K), whose intersection with D_q is {1}; if τ|_K ≠ 1, they lie in the other coset, whose
intersection with D_q is {c_q}. Either way each L_q-component is forced, so |C_n| = |C(τ)|, and
[ML_n : Q] = [M : Q] · ∏ q(q − 1) by Lemma 2.1. ∎

Inclusion–exclusion over n then gives the candidate density
δ = Σ_n μ(n)|C_n|/[ML_n : Q] = (|C(τ)|/[M:Q]) ∏_q (1 − 1/(q(q − 1))), absolutely convergent and positive.

## 3. Hooley's argument under ERH

**Lemma 3.1 (Chebotarev under ERH).** Let L/Q be finite Galois and C ⊆ Gal(L/Q) a conjugacy class.
(i) (Lagarias–Odlyzko 1977, Theorem 1.1, assuming GRH for ζ_L only.)
|π_C(x) − (|C|/|G|) Li(x)| ≤ c ( (|C|/|G|) x^{1/2} (log d_L + n_L log x) + log d_L ).
(ii) If C = {1} or C = {c} with c central of order 2, then π_C(x) = (|C|/|G|) Li(x) + O(x^{1/2} log(x · n_L · R_L)),
R_L the product of the primes ramified in L, with an absolute implied constant, assuming GRH for ζ_L.

*Proof of (ii).* For C = {1}: count degree-one prime ideals of L via the prime ideal theorem for ζ_L under GRH,
π_L(x) = Li(x) + O(x^{1/2}(log d_L + n_L log x)); primes of higher degree and ramified primes contribute
O(n_L x^{1/2}); divide by n_L and use Hensel's bound log d_L ≤ n_L log(n_L R_L). For central c of order 2, let E be
the fixed field of c and χ the quadratic Hecke character of L/E. Primes ℓ with Frob_ℓ = c are those split completely
in E whose primes in E are inert in L; count degree-one primes of E with (1 − χ(𝔭))/2, using ζ_L = ζ_E · L(s, χ):
the zeros of ζ_E and of L(s, χ) (which is entire) are zeros of ζ_L, so ERH controls both sums, with error
O(x^{1/2}(log d_L + n_L log x)/n_E) + O(x^{1/2}). Since n_L = 2n_E this is O(x^{1/2} log(x n_L R_L)). ∎

ERH supplies GRH for every ζ_L used (L = L_q and L = ML_n, both number fields).

**Proof of Theorem 0.** Let A(x) count the primes of Theorem 0 up to x. Put ξ₁ = (log x)/6, ξ₂ = x^{1/2}/(log x)²,
ξ₃ = x^{1/2} log x, and let P(ξ₁) be the product of the odd primes ≤ ξ₁ not in Q′. Then, up to O(1) bad primes,

    N(x) − R₁ − R₂ − R₃ ≤ A(x) ≤ N(x),

where N(x) counts ℓ ≤ x with Frob in C(τ) and no E_q(ℓ) for q | P(ξ₁), and R_i counts ℓ ≤ x with E_q(ℓ) for some q in
(ξ₁, ξ₂], (ξ₂, ξ₃], (ξ₃, ∞) respectively.

*N(x).* By inclusion–exclusion and Lemma 2.2, N(x) = Σ_{n | P(ξ₁)} μ(n) π_{C_n}(x; ML_n). There are at most
2^{ξ₁} = x^{0.116} terms, each n ≤ e^{1.02ξ₁} < x^{0.17}, so n_{ML_n} ≤ [M:Q] x^{0.34}. Lemma 3.1(i) (summing over the
conjugacy classes in C_n, |C_n| = |C(τ)|) gives error per term ≪ x^{1/2} log x + x^{0.35}, total o(x/log x). The main
term is Li(x) (|C(τ)|/[M:Q]) ∏_{q ≤ ξ₁} (1 − 1/(q(q−1))) = δ Li(x) + O(Li(x)/ξ₁).

*R₁.* By Lemmas 1.2 and 3.1(ii), #{ℓ ≤ x : E_q(ℓ)} = Li(x)/(q(q − 1)) + O(x^{1/2} log(qx)). Summing over primes
q ∈ (ξ₁, ξ₂]: O(x/(ξ₁ log x)) + O((ξ₂/log ξ₂) x^{1/2} log x) = O(x/(log x)²).

*R₂.* E_q(ℓ) implies ℓ ≡ ±1 mod q. By the Brun–Titchmarsh inequality (unconditional),
#{ℓ ≤ x : ℓ ≡ ±1 mod q} ≪ x/(q log(x/q)) for q ≤ ξ₃. Summing over q ∈ (ξ₂, ξ₃] gives
≪ (x/log x) · log(log ξ₃ / log ξ₂) ≪ x log log x/(log x)².

*R₃.* If E_q(ℓ) with q > ξ₃, then ε^{(ℓ − χ_D(ℓ))/q} = 1 in G_ℓ, so the order of ε modulo a prime λ | ℓ is some
m < (x + 1)/ξ₃ ≤ 2x^{1/2}/log x =: T, and ℓ divides the nonzero integer N_{K/Q}(ε^m − 1), of absolute value
≤ 4ε^{2m}, which has O(m) prime factors. So R₃ ≪ Σ_{m < T} m ≪ T² ≪ x/(log x)² (unconditional).

Hence A(x) = δ Li(x) + o(x/log x), and δ > 0 by Section 2. ∎

## 4. Consequences

**Corollary 4.1 (CONDITIONAL on ERH).** Theorem D and Corollary E of ProductPellNonLucasBranches and Theorem D′ and
Corollary E′ of ProductPellNonLucasBadPrimes hold. In particular integer solvability of

    pq = αr + βt,  r² − dt² = 1,  (p, q, r, t) ≡ (a, b, r_0, t_0) (mod m),  gcd(ab, m) = 1,

on the non-Lucas branches (ω = g′/g not a unit) is decidable: the 2-adic Kummer criterion of those packages is
necessary and sufficient, and the procedure "check the criterion; if it holds, search for a solution" halts on every
instance.

*Proof.* Those packages use (H) only as stated in Section 0, and Theorem 0 proves it. ∎

**Remark 4.2 (status of the remaining product × Pell forms).** Combined with the unconditional Lucas branches
(ProductPellLucasBranches), every linear form L = αr + βt with ω either ±1 or a non-unit is now decided, the non-unit
case conditionally on ERH. The fixed-multiplier case (ω a unit other than ±1), Pell equations with constant or linear
terms, and several Pell orbits remain open as before; they are not Artin-type and ERH does not obviously help.

**Remark 4.3 (logical form).** ERH for a single field is a Π₁ statement (as for RH); (H) for given data is Σ₁; so
Theorem 0 derives a Σ₁ consequence for each instance, and Corollary 4.1 converts a "halts if (H)" procedure into a
total one. A running-time bound would follow from an explicit version of Theorem 0 (explicit constants in Lemma 3.1
are available, e.g. Bach–Sorenson type); not derived here.

## 5. Remarks and self-check

**Remark 5.1 (why the totally real and CM statement is not enough).** Complex conjugation on L_q fixes √d and α (both
real) and inverts ζ_q, so it is the element u: ζ_q ↦ ζ_q^{−1} of the cyclotomic part. Conjugating by t: α ↦ ζ_q α gives
t u t^{−1}(α) = ζ_q² α ≠ α, so complex conjugation is not central in Gal(L_q/Q). A Galois totally imaginary field is
CM iff complex conjugation is central; L_q is totally imaginary (it contains ζ_q), not totally real, and not CM. So an
ERH restricted to totally real and CM fields does not cover the fields L_q, ML_n.

Self-check.
- Only GRH for Dedekind zeta functions is used: Lagarias–Odlyzko's conditional theorem assumes GRH for ζ_L of the
  Galois field L (the Hecke L-functions in their Deuring reduction divide ζ_L), and Lemma 3.1(ii) uses ζ_L = ζ_E L(s, χ).
  No Artin holomorphy is needed.
- Uniformity: in R₁ the error per q must not carry the degree n_{L_q} ≈ 2q² as a multiplicative factor; Lemma 3.1(ii)
  avoids this for the two classes that occur (identity and a central involution). This is the step that needs care and
  is the weakest written step; it is the standard Hooley argument (Hooley 1967; Lenstra 1977 for Frobenius conditions;
  Moree–Stevenhagen 2001 for the inert variant), written for this case.
- The inert case uses q odd essentially (q | ℓ + 1 excludes q | ℓ − 1); the prime 2 is excluded in (H).
- Independence (Lemma 2.1(b)) uses that every odd prime ramified in M lies in Q′, exactly as (H) requires; the prime 2
  is harmless because n is odd.
