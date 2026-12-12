# Unknown counts for the integers across number fields reduce to one integrality predicate

Status: written proof, not independently audited. Type: PARTIAL / NEGATIVE. This is a count analysis of the construction in arXiv 2612.08971, in the abc case. No absolute bound is obtained, and no lower bound is claimed.

## 0. Question

Is there one N such that HTP_N(K) is undecidable for every number field K, with N independent of [K:ℚ]? Equivalently, up to an additive constant: is ℤ Diophantine in every K with at most N K-unknowns? Known counts:

- 22 for ℚ;
- 54 for ℚ(i), and 101 / 114 for real / imaginary quadratic fields (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField);
- Brox's general rows 15d + 39, which need retained premises such as rank stability.

## 1. Count of the effective construction

We use the effective construction 𝒟(K, ψ, V) of TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField. Write n = [M_K : ℚ] ≤ 4d. Let u_ψ be the number of M-unknowns of the Pheidas predicate ψ over M_K. Let ω(K) be the number of places of M_K at which a fixed valuation-ring condition is imposed: places ramified in M_K/ℚ, places above the finite set S of [BB] §3.3, the set S_c of Lemma 3.10, V, and the place w of Proposition 4.2.

**Theorem 1.** There are absolute constants c₀, c₁, c₂ such that 𝒟(K, ψ, V) has at most

  c₀ + c₁·(n + binom(2n, n))·(u_ψ + 1) + c₂·ω(K)

K-unknowns, for every K. The constant c₂ is the number of unknowns of Rumely's definition of one valuation ring, multiplied by [M_K : K] ≤ 4.

*Proof.* We go through the construction and record which steps have a count independent of K.

- **Points of M.** A point of M costs [M:K] ≤ 4 K-coordinates plus an identity flag.
- **Group law and conjugations.** Fixed rational maps, so fixed counts.
- **The multiplier [k].** One equation through division polynomials. The degree grows with k, but the number of unknowns does not.
- **The relation C(P₁, P₂; T).** It has |Θ| = 6 blocks, three indices j and the decompositions U_{ij}, V_{ij}: a fixed number of points.
- **The array of Lemma 3.10.** Its rows are the original rows together with their Gal(M/K)-conjugates, so the number of rows is at most 6 · 4 with a fixed number of entries. The coefficients e₀, …, e_q and g′ are a fixed number of M-unknowns. The number of D-memberships is fixed.
- **T_t of Definition 3.12.** Here t = 2[M:K] ≤ 8, so it is a fixed number of copies of C.
- **The fixed relations.** Denef's definition of ℤ in ℤ[ζ₃], the DPRM polynomial for e = p^m and the four-square conditions are fixed relations on indices. Each integer index is one point.
- **The set D of Lemma A.3.** A membership u ∈ D costs n unknowns y₁, …, y_n, plus one ψ-membership for each coefficient of G(Y, T) = N_{M/ℚ}(1 + a(Y)a(T)) as a polynomial in T. There are at most binom(2n, n) such coefficients, the monomials of degree ≤ n in n variables. It also costs one valuation-ring condition at each ramified place.
- **Pole conditions and the place w.** These are valuation-ring conditions, which are counted in ω.

Summing gives the bound. ∎

**Corollary 2.** Suppose a single Pheidas predicate ψ* works over every number field, as in Theorem 2 of the companion package, so that u_ψ is absolute. Then ℤ is Diophantine in every K with at most

  c·binom(8d, 4d) + c₂·ω(K)

unknowns, and ω(K) = O(d + log|D_K|). Within this construction the dependence on K has exactly two sources:

- the norm polynomial of Lemma A.3, which is exponential in d;
- the per-place valuation-ring conditions, which are logarithmic in |D_K|.

There are no others. The marks, the elliptic module, the multiplier k, the threshold m₀ and the class-group data all cost a bounded number of unknowns.

**Corollary 3 (what an absolute N needs).** Suppose:

- (a) for every number field F there is a Diophantine D_F ⊆ F with O_F ⊆ D_F, no negative odd valuation outside a finite set, and at most u unknowns, with u absolute;
- (b) for every finite set of places W of F, ∩_{v∈W} O_v is Diophantine with at most u′ unknowns, with u′ absolute.

Then there is an absolute N such that HTP_N(K) is undecidable, indeed Σ⁰₁-complete, for every number field K.

*Proof.* Replace the D of Lemma A.3 by D_F, and replace the per-place conditions by one semilocal condition for each kind of exceptional set. Theorem 1's count becomes absolute. Then use the 11-unknown universal equation over ℤ (Sun) together with one definition of ℤ per integer unknown. ∎

Hypothesis (b) is the kind of statement proved with quaternion-norm traces by Poonen (over ℚ) and Park (over number fields). We have not checked their unknown counts, so (b) is stated as a hypothesis. Hypothesis (a) is the real gap. Every known way of reaching all of O_F from a predicate that contains only ℤ costs at least d unknowns, whether by integral bases, monic polynomials, traces or norms. HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField and its report record the same obstruction for rings of integers.

## 2. Kills

- **An absolute N through the construction of 2612.08971.** Killed at Lemma A.3: the norm polynomial needs binom(2n, n) predicate memberships.
- **Merging the memberships of Lemma A.3 into one.** Sums and products of elements without negative odd valuations can acquire them: two elements of valuation −2 can sum to valuation −1. So memberships cannot be merged by forming combinations.
- **Using x-coordinates of a fixed integral Weierstrass curve as D.** They satisfy (Ph2) over every field, but they do not contain O_F, and enlarging the curve family needs integral coefficients, which is circular.
- **Beating 15d + 39.** Not achieved. This route is exponential in d.

## 3. Status of the question

Open: one N for all K; a d-independent count; any lower bound on unknown counts across number fields. NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields bounds only sizes, not unknowns.

## References

M. Bhargava, A. Burungale, arXiv 2612.08971 (§3, §4, Lemma A.3, Lemma 3.10). J. Denef (1975). R. Rumely (1980). B. Poonen (2009); J. Park (2013) (semilocal rings via quaternion algebras). Z.-W. Sun (eleven unknowns over ℤ). Repository: TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField; HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField; NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields.
