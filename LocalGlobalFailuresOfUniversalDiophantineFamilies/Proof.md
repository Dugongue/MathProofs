# Proofs

F ∈ ℤ[x, w_1, …, w_k] is fixed; n = ℓ(x); V_x ⊂ 𝔸^k is the fibre F(x, ·) = 0. L_F = {x : V_x(ℤ) ≠ ∅}. F is *universal* if L_F is NP-hard under polynomial-time many-one reductions. Universal polynomials exist: by Yu's theorem in its sound form (hexagon 2612.00279; soundness over ℤ via the height bound on the curve 37a1, or the elementary window of BoundedArithmeticNPEqualsD, Theorem 6), every NP set, in particular an NP-complete one, equals L_F for some F, with short witnesses. Only universality and the trivial direction "a zero in ℤ^k gives a real zero and a zero modulo every m" are used below.

## 1. Local decision procedures (Result 1)

*Real.* By Tarski–Seidenberg, S = {x ∈ ℝ : ∃ w ∈ ℝ^k, F(x, w) = 0} is a semialgebraic subset of ℝ, a finite union of points and intervals with real algebraic endpoints, fixed once F is. Whether an integer x lies in S is decided by comparing x with finitely many fixed algebraic numbers; for |x| beyond all endpoints the answer is constant. Linear time.

*Modulo a prime.* Huang and Wong (FOCS 1996; Comput. Complexity 8 (1999) 227–257) give a randomized algorithm deciding whether a system of polynomials of degree ≤ d in a fixed number of variables has a zero in 𝔽_p^k, in time polynomial in d, the number of equations and log p. Here d and k are fixed, the coefficients are F's coefficients evaluated at x and reduced mod p (time polynomial in n + ℓ(p)). So the problem is in BPP. (A derandomization of the decision version is reported in the literature; it is not needed.)

*Small moduli.* If m ≤ n^c is given in unary, try all m^k residue vectors: polynomial time for fixed k, c.

## 2. The barrier (Results 2 and 3)

**Theorem 2.** Let F be universal and r a polynomial. Suppose that for all but finitely many x ∉ L_F, either V_x(ℝ) = ∅ or V_x(𝔽_p) = ∅ for some prime p < 2^{r(ℓ(x))}. Then coNP ⊆ MA, hence PH = Σ₂^p = Π₂^p.

*Proof.* Let E be the finite set of exceptions. Merlin–Arthur protocol for the complement of L_F: on x ∈ E accept (all of E lies outside L_F). Otherwise Merlin sends either the word "real" or a number p. In the first case Arthur accepts iff x ∉ S (§1). In the second case Arthur checks that p is prime (Agrawal–Kayal–Saxena) and p < 2^{r(n)}, and runs the Huang–Wong test, amplified to error ≤ 1/3, accepting iff it reports "no zero mod p".

Completeness: x ∉ L_F, x ∉ E has a certificate by hypothesis, accepted with probability ≥ 2/3.
Soundness: if x ∈ L_F, an integer zero gives a real zero and a zero modulo every prime, so "real" is rejected and every p is rejected with probability ≥ 2/3.

So the complement of L_F is in MA. As L_F is NP-hard under many-one reductions, its complement is coNP-hard under the same reductions, and MA is closed under them; so coNP ⊆ MA ⊆ AM (Babai). By Boppana–Håstad–Zachos, coNP ⊆ AM implies PH = Σ₂^p = Π₂^p = AM. ∎

Result 2 is the contrapositive: unless coNP ⊆ MA, infinitely many x ∉ L_F are real-soluble and soluble modulo every prime p < 2^{r(ℓ(x))}; x ∉ L_F means V_x(ℤ) = ∅.

**Theorem 3.** If for all but finitely many x ∉ L_F there is a real obstruction or an m ≤ ℓ(x)^c with V_x(ℤ/m) = ∅, then P = NP.

*Proof.* Then x ∈ L_F iff x is in a finite exceptional table, or x ∈ S and V_x(ℤ/m) ≠ ∅ for every m ≤ n^c; both are polynomial-time checks (§1). So L_F ∈ P, and L_F is NP-hard. ∎

## 3. Short primes see every obstruction under ERH (Result 4)

Announced statement used: ExtendedRiemannHypothesis.lean, `Statement`: for every number field K the function (s − 1)ζ_K(s) extends to an entire function whose zeros with Re s > 0 lie on Re s = 1/2 (L. Alpöge and coauthor, December 2026; full proof not yet public). This is GRH for every Dedekind zeta function, which is the hypothesis of the conditional effective Chebotarev theorem of Lagarias and Odlyzko.

**Lemma 3.1 (uniform Frobenian structure; sketch).** There are a constant c ≥ 1, a constant N ≥ 1, a polynomial Δ ∈ ℤ[x] that is not identically zero, and a finite group G such that for every integer x_0 with Δ(x_0) ≠ 0 there are a Galois number field K = K_{x_0} with Gal(K/ℚ) ↪ G, unramified outside the primes dividing NΔ(x_0), and a union C of conjugacy classes of Gal(K/ℚ) with: for every prime p > c with p ∤ NΔ(x_0),

V_{x_0}(𝔽_p) = ∅ ⟺ V_{x_0}(ℤ_p) = ∅ ⟺ Frob_p ∈ C.

*Construction.* Work with the reduced polynomial (V_x(ℤ_p) and V_x(𝔽_p) only see the zero set, and the zero set of F equals that of the product of its distinct irreducible factors).

(i) Generic fibre. Over an algebraic closure of ℚ(x), stratify the reduced hypersurface V_η into finitely many locally closed, smooth, geometrically irreducible strata W_1, …, W_s (components minus singular loci and pairwise intersections, then the same recursively inside the closed remainder), canonically, so that the absolute Galois group of ℚ(x) permutes the strata. All strata are defined over a finite Galois extension E/ℚ(x) with group G.

(ii) Spreading out. Write E = ℚ(x)[t]/(Φ(x, t)) with Φ ∈ ℤ[x, t]. There are N ≥ 1 and Δ ∈ ℤ[x], Δ ≢ 0, such that over R = ℤ[1/N][x, 1/Δ] the normalisation R_E of R in E is finite étale and Galois with group G, and the strata extend to smooth R_E-schemes with geometrically irreducible fibres, forming a G-equivariant stratification of V ×_R R_E (generic smoothness, generic flatness and constructibility of geometric irreducibility, by Noetherian induction on the base). Denominators of all coordinates and coefficients are absorbed in NΔ.

(iii) Specialisation. For an integer x_0 with Δ(x_0) ≠ 0, the fibre of R_E over x = x_0 is a finite étale ℤ[1/(NΔ(x_0))]-algebra; let K be its residue field at one point. K/ℚ is Galois with group the decomposition group D ⊆ G, unramified outside NΔ(x_0). By Hensel's bound on the different, log d_K ≤ [K : ℚ](log [K : ℚ] + Σ_{q | NΔ(x_0)} log q) = O(ℓ(Δ(x_0)) + 1) = O(n + 1).

(iv) Point criterion. Let p > c, p ∤ NΔ(x_0). Over 𝔽̄_p, V_{x_0} is the disjoint union of the reductions of the strata, permuted by Frobenius through Frob_p ∈ D. An 𝔽_p-point lies in exactly one stratum, which is then Frobenius-stable. Conversely a Frobenius-stable stratum is a smooth geometrically irreducible variety over 𝔽_p of degree and dimension bounded in terms of F, so by Lang–Weil (with explicit constants) it has an 𝔽_p-point once p > c; for dimension 0 the stratum is itself a point defined over 𝔽_p. Thus V_{x_0}(𝔽_p) = ∅ iff Frob_p fixes no stratum; let C be the set of such elements of D.

(v) Lifting. A Frobenius-stable stratum W_j is defined over the fixed field K_j ⊆ K of its stabiliser, and p has a prime of degree 1 in K_j, so K_j embeds in ℚ_p and W_j is a smooth ℤ_p-scheme. By Hensel's lemma (formal smoothness) its 𝔽_p-points lift to ℤ_p-points, which are ℤ_p-points of V_{x_0}. Conversely ℤ_p-points reduce to 𝔽_p-points. ∎ (sketch)

**Proposition 3.2 (Result 4(b)).** Assume ExtendedRiemannHypothesis.lean. In Lemma 3.1, if V_{x_0}(𝔽_p) = ∅ for one prime p > c with p ∤ NΔ(x_0), then V_{x_0}(𝔽_{p'}) = ∅ for some prime p' ≤ (n + 2)^{c'}, p' > c, p' ∤ NΔ(x_0), with c' depending only on F.

*Proof.* C is nonempty (it contains Frob_p). By Lagarias–Odlyzko under GRH for ζ_K,

π_C(X) ≥ (|C|/|D|)·Li(X) − a·X^{1/2}(log d_K + [K : ℚ] log X)

with an absolute constant a. With |D| ≤ |G|, [K:ℚ] ≤ |G| and log d_K = O(n + 1) (Lemma 3.1 (iii)), the right side is ≥ X/(2|G| log X) for X = (n + 2)^{c'} and c' large. The primes ≤ c or dividing NΔ(x_0) number at most c + ℓ(NΔ(x_0)) = O(n + 1), fewer than X/(2|G| log X) for c' large. So some p' ≤ X with Frob_{p'} ∈ C avoids them, and V_{x_0}(𝔽_{p'}) = ∅ by Lemma 3.1. ∎

## 4. Hasse failures (Result 5)

Let F be universal and take Lemma 3.1's data. Choose r with 2^{r(n)} > max((n + 2)^{c'}, 2^{ℓ(NΔ(x)) + 1}) for all x with ℓ(x) = n (possible: ℓ(NΔ(x)) ≤ deg Δ·(n + 1) + O(1)). Assume coNP ⊄ MA. By Theorem 2 there are infinitely many x ∉ L_F, real-soluble, soluble modulo every prime p < 2^{r(ℓ(x))}; discard the finitely many with Δ(x) = 0. Let p ≥ 2^{r(ℓ(x))} be a prime. Then p > c and p ∤ NΔ(x). If V_x(𝔽_p) = ∅, Proposition 3.2 gives a prime p' ≤ (n+2)^{c'} < 2^{r} with V_x(𝔽_{p'}) = ∅, a contradiction. So V_x has a zero modulo every prime, and by Lemma 3.1 a ℤ_p-point for every p > c with p ∤ NΔ(x); and V_x(ℤ) = ∅. ∎

## 5. One unknown (Result 6)

(w² − 2)(w² − 3)(w² − 6) has real zeros and a zero modulo every prime (for odd p one of 2, 3, 6 is a square mod p, by multiplicativity of the Legendre symbol; for p = 2 take w = 0), but no integer zero. A one-unknown family F(x, w) is decidable in polynomial time (find the integer roots of a univariate integer polynomial, e.g. by factoring with LLL). So local–global failures alone carry no hardness; Results 2 and 5 say that hardness forces them.

## Self-check (adversarial)

- Does Theorem 2 need L_F ∈ NP? No; NP-hardness under many-one reductions suffices (and universal F has L_F ∈ NP anyway).
- Bounded vs unbounded solubility: the barrier needs the sound form (L_F defined by integer solubility of any size). With only bounded witnesses, x ∉ L could have long integer zeros and nothing would be violated. Sound universal F exist by Yu's theorem.
- Error in the Huang–Wong test: two-sided error is allowed in MA.
- Result 4 uses GRH only for the fields K_{x_0}; the Lean statement gives it for every number field, including the critical strip (zeros with Re s > 0).
- Weakest step: Lemma 3.1 (ii), the spreading-out of a Galois-equivariant smooth stratification over ℤ[1/N][x, 1/Δ] with geometrically irreducible fibres; standard but not written in full.
