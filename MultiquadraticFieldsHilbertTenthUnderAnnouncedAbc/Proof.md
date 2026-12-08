# Hilbert's tenth problem over multiquadratic fields under the announced abc: proofs

Conventions. "Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without
proofs. "BB" means: assuming the Diophantine definition of Z in Q of Bhargava and Burungale (arXiv 2611.16130), together
with the Pheidas predicate that Pasten and Vidaux extract from it (their Theorem 3.1). "PV" is Pasten–Vidaux, arXiv
2611.24748. All number fields are inside a fixed algebraic closure of Q. For a number field K, abc_K denotes the abc
conjecture over K in the form of Vojta's inequality on P¹ with truncated counting function and divisor [0]+[1]+[∞].

**Input from the announcement.** `AbcInequalityFields.Statement`, first conjunct `SharpInequalityAllDegrees`, gives abc_K
for every number field K with explicit constants (reading in the repository package
HilbertTenthQuadraticFieldsUnderAnnouncedAbc, Lemma 0.1). Only the ineffective content is used below.

## 0. What the Pasten–Vidaux argument really needs

PV fix a squarefree G ∈ Z[T] of degree ≥ 7, a Pheidas predicate Λ on K (Diophantine over K; (Ph1) every rational number
whose reduced denominator is a square lies in Λ; (Ph2) for a fixed finite set S of primes of K and every p ∉ S, no element
of Λ has negative odd p-adic valuation), and a Diophantine set 𝒜 ⊆ K. They consider

    Φ(t):  G(t) ≠ 0  and  ∃ α, β ∈ 𝒜 :  (α − G(t))²/G(t)³ ∈ Λ  and  (β − t)²/α ∈ Λ.

Reading their proof line by line, the set 𝒜 is used only through two properties.

(A1) *Rational approximation.* For all integers c and M ≥ 2 there is α ∈ 𝒜 ∩ Q with α − c ∈ M Z_p for every prime p | M.
     (Used in Lemma 5.1, together with (Ph1) applied to rational numbers only.)

(A2) *Galois-fixedness.* 𝒜 ⊆ Q. (Used in Lemmas 6.1 and 6.2: the witnesses α, β have the same valuation at all primes
     above a given rational prime, and are fixed by every embedding σ.)

In PV, 𝒜 is the set of ratios λ(U)/λ(V) of the formal parameter λ = −x/y at points U, V of Γ = mE(K), for an elliptic
curve E over Q with 0 < rank E(Q) = rank E(K); rank stability gives Γ ⊆ E(Q), hence (A2), and Poonen's formal-group lemma
gives (A1).

We weaken (A2) to (A2_k): 𝒜 ⊆ k for a subfield k ⊆ K, and replace elliptic curves over Q by Weil restrictions, using a
norm instead of a ratio of formal parameters to keep (A1).

## 1. The relative lemma

**Lemma 1.1 (relative odd-valuation bound; PROVED, adapting PV Lemmas 6.1–6.2).** Let k ⊆ K be number fields, Λ a Pheidas
predicate for K with exceptional set S, and 𝒜 ⊆ k a Diophantine subset of K. Let X ⊆ K be the set defined by Φ. Then
X ∖ k is finite (assuming abc_K).

*Proof.* Let Σ be the set of rational primes below S or ramified in K, and S′ the primes of K above Σ.

Step 1 (propagation). Let b ∈ X with witnesses α, β ∈ 𝒜, and let 𝔭 ∉ S′ be a prime of K with e := v_𝔭(G(b)) > 0 odd.
Write g = G(b). The first membership g^{−1}(α/g − 1)² ∈ Λ: if α ≠ g its 𝔭-valuation is 2v_𝔭(α/g − 1) − e, which is odd,
hence positive by (Ph2); so v_𝔭(α/g − 1) > 0 and v_𝔭(α) = e (also if α = g). Let 𝔮₀ be the prime of k below 𝔭. As 𝔭 is
unramified over Q, it is unramified over k, and since α ∈ k we get v_𝔮(α) = v_𝔮₀(α) = e for every prime 𝔮 of K above
𝔮₀. At such 𝔮 the second membership (β − b)²/α has valuation 2v_𝔮(β − b) − e (if β ≠ b), odd, hence positive; so
v_𝔮(β − b) > 0 for every 𝔮 | 𝔮₀.

Step 2 (Galois). Suppose b ∉ k. Then some embedding σ : K → Q̄ with σ|_k = id has σ(b) ≠ b. Let L be the Galois closure
of K over Q and extend σ to an automorphism of L; it fixes k pointwise. Let P(b) be the set of primes 𝔮₀ of k, not below
Σ, such that some prime 𝔭 of K above 𝔮₀ has v_𝔭(G(b)) positive and odd. For 𝔮₀ ∈ P(b) and any prime 𝔓 of L above 𝔮₀,
take 𝔮 = 𝔓 ∩ K; by Step 1, v_𝔓(β − b) > 0 (𝔓 is unramified over 𝔮). Since σ permutes the primes of L above 𝔮₀ and fixes
β ∈ k, also v_𝔓(β − σ(b)) = v_{σ^{−1}𝔓}(β − b) > 0. Hence δ := b − σ(b) ≠ 0 has v_𝔓(δ) > 0 at every prime 𝔓 of L above
P(b), and

    h(δ) ≥ (1/[L:Q]) Σ_{𝔮₀ ∈ P(b)} Σ_{𝔓 | 𝔮₀} log N𝔓 = (1/[k:Q]) Σ_{𝔮₀ ∈ P(b)} log N𝔮₀,

using Σ_{𝔓|𝔮₀} f(𝔓|𝔮₀) = [L:k] for unramified 𝔮₀. On the other side, with Ň(y) = (1/[K:Q]) Σ_{v_𝔭(y) > 0 odd} log N𝔭 as in
PV,

    Ň(G(b)) ≤ (1/[K:Q]) Σ_{𝔮₀ ∈ P(b)} Σ_{𝔭 | 𝔮₀} log N𝔭 + O(1) = (1/[k:Q]) Σ_{𝔮₀ ∈ P(b)} log N𝔮₀ + O(1),

where O(1) bounds the primes of S′ (each counted once) and we used Σ_{𝔭|𝔮₀} f(𝔭|𝔮₀) = [K:k]. So
Ň(G(b)) ≤ h(b − σ(b)) + O(1) ≤ 2h(b) + O(1).

Step 3 (abc). PV Lemma 2.2 (from abc_K for the divisor of G via Belyi; G has rational coefficients) gives
(d − 4 − ε)h(b) ≤ Ň(G(b)) + O(1) with d = deg G ≥ 7. With ε = 1/2, h(b) is bounded for b ∈ X ∖ k, and Northcott in K
gives finiteness. ∎

When k = Q this is PV's argument verbatim.

## 2. Weil restrictions satisfy the approximation property

Call an abelian variety A over Q of **W-type** if A ≅ Res_{F/Q} E for a number field F and an elliptic curve E over F
(products of such would also do; we do not need them).

**Lemma 2.1 (norm approximation; PROVED).** Let A = Res_{F/Q} E be of W-type with rank A(Q) = rank E(F) > 0, d = [F:Q].
Fix a Weierstrass model of E with coefficients in O_F and λ = −x/y. Let N(λ) be the Q-rational function on A whose value
at a point (P ∈ E(F⊗R)) is the norm of λ; on A(Q) = E(F) it is P ↦ N_{F/Q}(λ(P)). For every subgroup Γ ⊆ A(K) of finite
index in a group containing a non-torsion element of A(Q) (precisely: Γ ⊇ mA(Q) for some m ≥ 1), the set

    𝒜(Γ) = { ( Σ_{j=0}^{d−1} (−1)^{d−1−j} C(d−1, j) N(λ)(U_j)/N(λ)(V)  −  d!(d−1)/2 ) / d!  :
              U_0, …, U_{d−1}, V ∈ Γ,  N(λ)(V) ≠ 0 }

is Diophantine over K, and has property (A1).

*Proof.* Diophantine: Γ = mA(K) is the image of A(K) under multiplication by m, A is a Q-variety, and N(λ) is a rational
function over Q. For (A1): fix c and M. Take P ∈ E(F) of infinite order and, for each prime 𝔭 of F above a prime p | M,
an open subgroup H_𝔭 of E(F_𝔭) of finite index on which the formal group of the integral model converges, with
λ(H_𝔭) ⊆ M^N O_𝔭 for a large N chosen below. Let s be a multiple of m and of all indices [E(F_𝔭) : H_𝔭], and V = [s]P.
In the formal group, [n](z) = nz + z²F_n(z) with F_n ∈ O_𝔭[[z]], so

    ρ_𝔭(n) := λ([n]V)/λ(V) ≡ n  (mod M^N O_𝔭)   for every 𝔭 | p, every integer n.

The norm of an element of F congruent to n modulo M^N at every prime above p is congruent to n^d modulo M^N Z_p (it is a
product of local norms, each a product of conjugates congruent to n in the integral closure). So
R(n) := N(λ)([n]V)/N(λ)(V) = N_{F/Q}(λ([n]V)/λ(V)) ≡ n^d (mod M^N Z_p). The (d − 1)-st forward difference of n ↦ n^d is
d!·n + d!(d − 1)/2. Replace c by a positive integer c′ ≡ c (mod M^N) so that no U_j below is the origin. Taking
U_j = [c′ + j]V (all in Γ and in A(Q)), the displayed element is a rational number congruent to c′, hence to c, modulo
M^N/d! at each p | M; choose N with M^N/d! ∈ M Z_p. ∎

For d = 1 (E over Q) this is PV's Lemma 4.1 with the ratio λ(U)/λ(V).

**Lemma 2.2 (values lie in the subfield; PROVED).** If Γ ⊆ A(k) for a subfield k ⊆ K, then 𝒜(Γ) ⊆ k. If moreover
Γ ⊇ mA(Q), then the elements produced in Lemma 2.1 lie in Q.

*Proof.* Values at k-points of rational functions defined over Q lie in k. ∎

**Lemma 2.3 (stability gives Γ ⊆ A(k)).** If rank A(k) = rank A(K), then A(K)/A(k) is a finitely generated torsion group,
hence of finite exponent m, and Γ := mA(K) ⊆ A(k); also Γ ⊇ mA(Q). ∎

## 3. Main theorem

**Theorem 3.1 (CONDITIONAL on abc_K, i.e. AbcInequalityFields at d = [K:Q], and BB).** Let K be a number field.
Suppose there are subfields k_1, …, k_r ⊆ K with k_1 ∩ ⋯ ∩ k_r = Q, and W-type abelian varieties A_i over Q with

    rank A_i(Q) > 0   and   rank A_i(k_i) = rank A_i(K)      (i = 1, …, r).

Then Q and Z are Diophantine in K, and H10(K) is 1-complete.

*Proof.* Fix the Pheidas predicate Λ of PV Theorem 3.1 (BB). For each i let Γ_i = m_iA_i(K) as in Lemma 2.3 and 𝒜_i =
𝒜(Γ_i) as in Lemma 2.1, and let X_i be defined by Φ with 𝒜 = 𝒜_i. By Lemma 2.2, 𝒜_i ⊆ k_i; by Lemma 1.1, X_i ∖ k_i is
finite. By Lemma 2.1, 𝒜_i has (A1), and the approximating elements are rational, so PV Lemma 5.1 applies verbatim: every
integer n with G(n) ≠ 0 lies in X_i. Let X = X_1 ∩ ⋯ ∩ X_r. Then X ⊇ Z ∖ F with F = {n : G(n) = 0} finite, and
X ∖ Q ⊆ ⋃_i (X_i ∖ k_i) is finite, since an element of X outside Q is outside some k_i. Put
Y = (X ∪ F) ∖ (X ∖ Q). Finite sets are Diophantine, removing a finite set is Diophantine (∏(t − f)·w = 1), intersections and
unions are Diophantine, so Y is Diophantine, and Z ⊆ Y ⊆ Q. Hence Q = {y/z : y, z ∈ Y, z ≠ 0} is Diophantine in K, and Z,
being Diophantine in Q (BB), is Diophantine in K. 1-completeness: as in the quadratic package (m-completeness, creativity,
Myhill). ∎

PV Theorem 1.1 is the case r = 1, k_1 = Q, A_1 = E over Q.

## 4. Multiquadratic fields

**Lemma 4.1 (ranks of Weil restrictions; PROVED).** Let K be Galois over Q, k ⊆ K a subfield Galois over Q, E an elliptic
curve over k, A = Res_{k/Q} E. Then rank A(Q) = rank E(k), rank A(k) = [k:Q]·rank E(k), rank A(K) = [k:Q]·rank E(K). In
particular rank A(k) = rank A(K) iff rank E(k) = rank E(K).

*Proof.* A(R) = E(k ⊗_Q R). For R = k or K (both containing all conjugates of k), k ⊗_Q R ≅ R^{[k:Q]}, the factors
indexed by τ ∈ Gal(k/Q), and A(R) ≅ ⊕_τ E^τ(R). An automorphism of R extending τ (R Galois over Q) maps E(R) bijectively
onto E^τ(R), so each summand has rank rank E(R). ∎

**Theorem 4.2 (CONDITIONAL on AbcInequalityFields.lean at d = [K:Q] and BB).** Let K = Q(√a_1, …, √a_n) be any
multiquadratic field (n ≥ 1). Then Z is Diophantine in K and H10(K) is 1-complete. The same holds for every subfield of
a multiquadratic field (these are multiquadratic).

*Proof.* G = Gal(K/Q) ≅ (Z/2)^m. For each subgroup N ⊆ G of order 2 let k_N = K^N; then K/k_N is quadratic and k_N is
Galois over Q. By Zywina (arXiv 2505.16960, Theorem 1.2), there is an elliptic curve E_N over k_N with
rank E_N(k_N) = rank E_N(K) = 1. Let A_N = Res_{k_N/Q} E_N. By Lemma 4.1, rank A_N(Q) = 1 > 0 and
rank A_N(k_N) = rank A_N(K). The intersection of all k_N is the fixed field of the subgroup generated by all elements of
order 2, which is G; so ⋂ k_N = Q. Theorem 3.1 applies. (For m = 1 the only N is G and k_N = Q: this is PV Corollary 1.2.)
∎

Only abc over the single field K is used, with an unspecified constant. The explicit constants of the announcement are
not needed.

**Corollary 4.3 (CONDITIONAL, same).** For a finitely generated field F(V) of characteristic 0 such that V has a smooth
point over a real multiquadratic field, H10(F(V)) is Σ₁-complete (combine with the repository package
HilbertTenthResidueCores, Theorem 9, exactly as in Corollary 3.1 of HilbertTenthQuadraticFieldsUnderAnnouncedAbc).

## 5. Galois structure: when the intersection gains, and what remains

**Proposition 5.1 (PROVED).** Let K be Galois over Q with group G, and suppose Theorem 3.1 applies with data (k_i, A_i).
For each i let N_i be the kernel of the action of G on A_i(K) ⊗ Q. Then rank A_i(k_i) = rank A_i(K) iff
Gal(K/k_i) ⊆ N_i, and N_i is normal. Hence the hypotheses of Theorem 3.1 can be met only with normal subgroups N_i
generating G, and one may replace k_i by the Galois field K^{N_i}.

*Proof.* rank A(k) = dim (A(K)⊗Q)^{Gal(K/k)}. Kernels of representations are normal. If the Gal(K/k_i) generate G (that
is, ⋂ k_i = Q), so do the larger N_i. ∎

**Corollary 5.2.** If G has a unique maximal normal subgroup (for example: G cyclic of prime-power order; G simple; G = S_n,
the Galois group of the closure of a generic degree-n field; G = A_4), then some N_i = G, and Theorem 3.1 gives nothing
beyond a single W-type A/Q with 0 < rank A(Q) = rank A(K). If G has two distinct maximal normal subgroups (equivalently, G
is generated by proper normal subgroups), Theorem 3.1 can use curves that are stable only in the relative extensions
K/K^{N_i}.

**Corollary 5.3 (CONDITIONAL on abc_K, BB, and the Mazur–Rubin rank-stability statement for cyclic extensions of prime
degree, which they prove assuming finiteness of 2-primary Shafarevich–Tate groups; cited from their 2010 paper, not
re-read).** If G is generated by normal subgroups of prime order (for example: G abelian of squarefree exponent; G cyclic
of squarefree order), then Z is Diophantine in K.

*Proof.* As in Theorem 4.2 with k_N = K^N for the normal subgroups N of prime order, K/k_N cyclic of prime degree, the
Mazur–Rubin curve E_N over k_N, and Lemma 4.1. ∎

**The exact remaining obstruction (OPEN).** For a field K whose Galois closure has a unique maximal normal subgroup (all
cubic fields, all cyclic quartic and cyclic ℓ-power fields, all S_n- and A_n-fields), the method needs one W-type
abelian variety A over Q with 0 < rank A(Q) = rank A(K): equivalently an elliptic curve E over some number field F with
0 < rank E(F) = rank E(F ⊗ K) (counting all factor fields of F ⊗_Q K). For a cyclic extension this is a Diophantine-
stability statement of Mazur–Rubin type for a prescribed (not a generic) extension. The announcement contains no
statement about ranks, Selmer groups or Shafarevich–Tate groups, so it does not supply this.

## 6. Two variants checked and their status

1. *Chains of fields.* For a tower Q ⊂ k ⊂ K with rank-stable curves in each step, the ring-of-integers analogue composes
   (Mazur–Rubin–Shlapentokh, diophantine chains). For fields, the PV argument relative to K/k would need a Pheidas
   predicate on K whose (Ph1) holds for elements of k with square denominator ideal; Lemma 5.1 is the only place (Ph1) is
   used. The Bhargava–Burungale predicate c ↦ ∃(s, t, z) (1 − c)(s⁴ − c²)(t⁴ − c²) = z² satisfies (Ph2) over every number
   field at every prime (their valuation argument is local), but its (Ph1) over k needs points on quadratic twists of the
   congruent-number curve over k, proved only over Q. Theorem 3.1 avoids the issue: it only ever applies (Ph1) to rational
   numbers. OPEN as a chain statement.
2. *General abelian varieties.* For an abelian variety A over Q of dimension g that is not of W-type, the natural analogue
   of Lemma 2.1 uses one regular function λ with λ(O) = 0, and needs, for every prime p, that dλ_O does not vanish on the
   p-adic logarithms of A(Q). This is a p-adic transcendence condition we cannot check. W-type varieties avoid it because
   the norm of a one-dimensional formal parameter is used. OPEN.

## 7. Self-check

- Quantifiers: for each fixed multiquadratic K a Diophantine definition exists; the definition depends on K (through the
  curves E_N and the finite sets). No uniformity in K is claimed (see the companion package
  UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields for why uniformity must fail on some families).
- Field: abc is needed over K itself (the big field), as in PV. The announced statement covers every degree.
- Rational versus integral: Lemma 1.1 bounds heights of elements of K; Northcott is applied in the number field K.
- (Ph1) is applied only to rational numbers: in Lemma 5.1 of PV the arguments (α − g)²/g³ and (β − n)²/α are rational
  because α, β are the rational approximants from Lemma 2.1.
- Lemma 1.1 needs only α, β ∈ k_i, and holds for every witness pair, including irrational ones.
- Zywina's theorem is stated for every quadratic extension L/K of number fields, the curve defined over the smaller field;
  that is exactly the input of Lemma 4.1.
- Weakest step: the unaudited inputs (Bhargava–Burungale's definition of Z in Q and the Pheidas predicate; PV's Lemma 2.2,
  which rests on the Elkies–Granville Belyi argument). Inside this package, the weakest step is Lemma 2.1's passage from
  local congruences at all primes of F above p to the norm congruence modulo M^N Z_p, which is elementary but was checked
  once.
