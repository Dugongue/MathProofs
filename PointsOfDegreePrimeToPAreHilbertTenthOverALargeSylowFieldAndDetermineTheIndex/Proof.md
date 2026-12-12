# Points of degree prime to p are Hilbert's tenth problem over a large Sylow field, and these fields determine the index

Status: written proof, not independently audited. Theorems A–C and Corollary D.1 are complete proofs. Corollary D.2 is a proof sketch that relies on standard descent algorithms.

## 0. Setting

K is a number field, K̄ an algebraic closure, G_K = Gal(K̄/K), and p a prime. Sylow p-subgroups of the profinite group G_K exist and are conjugate (Serre, Galois Cohomology, I.1.4; Ribes–Zalesskii, Profinite Groups, 2.2). Fix one, P, and put

  K_(p) = K̄^P, the **Sylow p-field** of K.

It is determined up to K-isomorphism. H10(K_(p)) is the set of finite systems with coefficients in K that have a zero in K_(p). Conjugating P does not change this set, because the coefficients are fixed by G_K.

For a nonempty K-variety X (a K-scheme of finite type with a closed point), the **index** ind(X) is the gcd of the degrees [k(x):K] of its closed points.

## 1. The Sylow field

**Lemma 1.1.**
1. A finite extension M/K embeds into K_(p) over K iff p ∤ [M:K].
2. Every finite extension of K_(p) has p-power degree.
3. K ⊊ K_(p), and K_(p) is an infinite algebraic extension of K.

*Proof.* (1) If M ⊆ K_(p) then P ⊆ G_M, and [G_K : G_M] = [M:K]. The supernatural order of G_K is |G_M| · [G_K:G_M], and its p-part is |P|, which divides |G_M|, so p ∤ [M:K]. Conversely, if p ∤ [G_K:G_M], a Sylow p-subgroup Q of G_M is Sylow in G_K, so Q = σPσ⁻¹ for some σ ∈ G_K. Then σ⁻¹(M) is fixed by P, so it lies in K_(p). (2) Finite extensions of K_(p) correspond to open subgroups of the pro-p group P, whose indices are powers of p. (3) For every prime q ≠ p and every n, K has a cyclic extension of degree qⁿ (inside a cyclotomic extension), and by (1) it embeds into K_(p). ∎

**Theorem A (degrees prime to p).** For a K-variety X the following are equivalent:
(a) X(K_(p)) ≠ ∅;
(b) X has a closed point of degree prime to p;
(c) X ≠ ∅ and p ∤ ind(X).
Moreover, for nonempty X,

  v_p(ind X) = log_p of the least degree [M′:K_(p)] of an extension M′/K_(p) with X(M′) ≠ ∅.

*Proof.* (a)⇔(b) is Lemma 1.1(1) applied to residue fields. (b)⇔(c) holds because a gcd is prime to p iff some term is.

For the formula, let p^a be the least degree. First, a ≥ v_p(ind X). Let y ∈ X(M′) with M′ = K_(p)(β), and [M′:K_(p)] = p^a. The coordinates of y and the minimal polynomial of β over K_(p) are defined over some finite M ⊆ K_(p), and we may take y ∈ X(M(β)). Then [M(β):M] = p^a and p ∤ [M:K], so v_p([M(β):K]) = a. The closed point under y has degree dividing [M(β):K].

Second, a ≤ v_p(ind X). Let x be a closed point with b = v_p(deg x) = v_p(ind X), and H = G_{k(x)}, of index e = deg x. P acts on the e cosets G_K/H. Each orbit has p-power size, and the sizes add up to e, so some orbit has size p^c with c ≤ b. An orbit of the coset τH has size [P : P ∩ τHτ⁻¹] = [τ(k(x))·K_(p) : K_(p)]. So X has a point over an extension of K_(p) of degree p^c ≤ p^b. ∎

**Corollary A.1.** Closed points of odd degree on K-varieties are exactly H10(K_(2)). Closed points of degree prime to p are exactly H10(K_(p)). If p ∤ [K:ℚ], then the Sylow p-subgroups of G_K are Sylow in G_ℚ, so K_(p) = ℚ_(p) for suitable choices.

## 2. The index is computable from the Sylow fields

**Theorem B.** The function X ↦ ind(X), on nonempty K-varieties given by equations, satisfies

  ind ≡_T ⊕_p H10(K_(p)),

uniformly in p. More precisely:
1. H10(K_(p)) ≤_m { X : X ≠ ∅ and p ∤ ind X } for each p;
2. ind(X) is computed from X using oracle questions to H10(K_(p)) for the finitely many primes p dividing the degree of one computable closed point.

*Proof.* (1) is Theorem A, (a)⇔(c): a system with no K̄-zero has no K_(p)-zero, and emptiness over K̄ is decidable (Nullstellensatz).

(2) First, for a fixed n the statement "X has a point over an extension of degree ≤ n of a field F" is Diophantine over F, uniformly for every field F ⊇ K. Write it as a disjunction over m ≤ n. A monic h = t^m + c_{m−1}t^{m−1} + ⋯ + c₀ has unknown coefficients c_i. Each coordinate is written x_j = Σ_{i<m} x_{ji} tⁱ in A_h = F[t]/(h). The equations of X are reduced modulo h and their coefficients set to zero. A point over A_h maps to a point over a residue field A_h/𝔪, of degree ≤ m. Conversely, a point over a field F[t]/(h₀) with h₀ irreducible is a point over A_{h₀}.

Algorithm: find a closed point x₀ by search over algebraic points, with degree e₀. For each prime p | e₀, test a = 0, 1, …, v_p(e₀) and stop at the least a for which the oracle H10(K_(p)) answers yes to "a point over an extension of K_(p) of degree ≤ p^a". By Theorem A, together with Lemma 1.1(2), which says the extensions of K_(p) have p-power degrees, that a is v_p(ind X). For p ∤ e₀, v_p(ind X) = 0. ∎

**Remark.** Index-one varieties: "ind X = 1" ≤_T the finite join over p | e₀ of H10(K_(p)). The index is computable iff H10(K_(p)) is decidable uniformly in p, and it computes the halting set iff ⊕_p H10(K_(p)) does. Index hardness was left open by RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField and by the round-four geometry reports. It is therefore a question about the Sylow fields alone.

## 3. Sylow fields are large, so ℤ is not Diophantine in them

**Theorem C.** K_(p) is large: every smooth geometrically integral curve over K_(p) with one K_(p)-point has infinitely many.

*Proof.* Let F = K_(p), and let C be such a curve, with smooth projective completion C̄ of genus g and a point P₀ ∈ C(F). C̄ ∖ C is finite, so it suffices to find infinitely many F-points on C̄. Choose m ≥ 2g with p ∤ m. Riemann–Roch gives ℓ(mP₀) − ℓ((m−1)P₀) = 1, so there is f with polar divisor exactly mP₀, and f: C̄ → ℙ¹ has degree m. For a ∈ F the fibre f*(a) is an effective F-rational divisor of degree m. Its closed points have degrees d_i, with multiplicities n_i and Σ n_i d_i = m. Since p ∤ m, some d_i is prime to p. By Lemma 1.1(2), d_i is a power of p, so d_i = 1, and the fibre contains an F-point. Distinct a give disjoint fibres, and F is infinite. ∎

This is the standard argument that fields with pro-p absolute Galois group are large. It is included for completeness.

**Corollary C.1.** In K_(p) no infinite subset of a proper subfield is existentially definable, even with parameters (Fehm, Subfields of ample fields, J. Algebra 323 (2010), for large perfect fields). So ℤ, O_K and K are not Diophantine in K_(p).

There is a consequence for odd-degree points. Every reduction that proves H10-hardness by forcing coordinates into a number field fails for H10(K_(p)): the maximal-degree forcing of the companion package does, and so do definitions of ℤ. A proof of Σ⁰₁-hardness for odd-degree points, or for the index, would have to use a Diophantine interpretation without a Diophantine copy of ℤ inside K.

## 4. The genus-one fragment and the failure of the local-global principle

**Theorem D.** Let C/K be a smooth projective curve of genus one, with Jacobian E and class α ∈ H¹(K, E). Then C(K_(p)) ≠ ∅ iff the p-primary component α_(p) of α is zero.

*Proof.* If C(M) ≠ ∅ with p ∤ [M:K], then res_{M/K} α = 0, so [M:K]·α = cor ∘ res(α) = 0, and α_(p) = 0. Conversely, if α_(p) = 0 then the period n of α is prime to p. By Lang–Tate (period and index of torsors under abelian varieties; for genus one, ind | per²) the index is prime to p, so C has a closed point of degree prime to p, and Theorem A applies. ∎

**Corollary D.1 (no local-global principle).** There are smooth projective geometrically integral curves over K with points over every completion of K (hence over every completion of K_(p)) and no K_(p)-point:
- p = 3 and 3 ∤ [K:ℚ]: Selmer's cubic 3x³ + 4y³ + 5z³ = 0. It is everywhere locally soluble and has no ℚ-point. Its line sections give closed points of degree 3, so ind = 3 over ℚ. Over K of degree prime to 3, a closed point of degree prime to 3 would give one over ℚ.
- p = 2 and [K:ℚ] odd: the Lind–Reichardt curve 2y² = 1 − 17x⁴. It is everywhere locally soluble, has no ℚ-point, and represents an element of Ш(E/ℚ)[2] of period 2. Since period = index in Ш (Cassels), it has no closed point of odd degree over ℚ, hence none over K.
- every K and p: an element of Ш(E/K) of order p (Clark, There are genus one curves of every index over every number field, J. reine angew. Math. 594 (2006)). Again period = index in Ш, so by Theorem D there is no K_(p)-point.

So K_(p) is not "pseudo-locally closed": local solubility does not decide H10(K_(p)). This is unlike the totally S-adic and totally real fields, whose H10 is decided by local conditions.

**Corollary D.2 (sketch).** Suppose Ш(E/K)[p^∞] is finite for every elliptic curve E/K. Then the genus-one fragment of H10(K_(p)) is decidable.

*Sketch.* A yes answer is found by searching for closed points of degree prime to p. For a no answer: compute E and an n-covering representative of α (n the period, found by search for divisor classes). If α_(p) is locally nonzero at some place, local computation certifies it. Otherwise α_(p) ∈ Ш(E/K)[p^∞]. Finiteness of Ш[p^∞] makes E(K) computable by p^k-descents, and then α_(p) = 0 is decided by testing membership of its lift in the Kummer image of E(K). ∎

Finiteness of Ш is not among the 41 confirmed statements; ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain keeps Ш/BSD as a remaining hypothesis. Conversely, any decision procedure for the genus-one fragment decides whether p-primary Ш-classes of genus-one curves vanish.

## 5. What is and is not settled

- Odd-degree points, degree-prime-to-p points, the index, and "ind = 1" are reduced to the Sylow fields (Theorems A, B).
- The Sylow fields are large (Theorem C). ℤ is not Diophantine in them (C.1), and they violate the local-global principle (D.1).
- **Open:** decidability of H10(K_(p)) for any K and p. Even the genus-one fragment needs finiteness of Ш[p^∞].

## References

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava, A. Burungale, arXiv 2612.08971 (context; (★) is not used in the proofs here). J.-P. Serre, Galois Cohomology; L. Ribes, P. Zalesskii, Profinite Groups (Sylow theory). A. Fehm, Subfields of ample fields. Rational maps and definability, J. Algebra 323 (2010). S. Lang, J. Tate, Principal homogeneous spaces over abelian varieties, Amer. J. Math. 80 (1958). J. W. S. Cassels (period = index in Ш). E. Selmer (3x³+4y³+5z³). C.-E. Lind, H. Reichardt. P. L. Clark, J. reine angew. Math. 594 (2006). J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll (explicit n-descent). Companion packages: PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable; RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField; HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure.
