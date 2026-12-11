# Proofs

## 0. Setting

A *linear recurrence sequence* (LRS) u of order d over ℚ satisfies u_{n+d} = c_{d−1}u_{n+d−1} + … + c₀u_n with c_i ∈ ℚ and c₀ ≠ 0. Its characteristic roots λ₁, …, λ_s are algebraic, and u_n = Σ_j P_j(n) λ_j^n with polynomial P_j. u is *nondegenerate* if no ratio λ_i/λ_j (i ≠ j) is a root of unity. The zero set is Z(u) = {n ∈ ℕ : u_n = 0}. The Skolem problem asks: is Z(u) ≠ ∅?

*Enriched problem.* Following the fidelity hierarchy of reductions, take instances u and solution space S(u) = Z(u). This is a discrete simplicial set, levels c.e. uniformly in u. Truncation conventions: τ≤−1 = inhabited or not, τ≤0 = π₀, and so on. A *tier-n invariant* is a function of the equivalence class of τ≤n S(u). The *labelled* version gives S(u) the structure of a set over ℕ, the inclusion Z(u) ⊆ ℕ, and takes invariants of the isomorphism class of that object of Set/ℕ.

Standard facts used:
- (SML) Skolem–Mahler–Lech: Z(u) is a finite union of arithmetic progressions and a finite set. Equivalently, there is L such that each subsequence u^{[r]}_n := u_{r+Ln} (0 ≤ r < L) is identically zero or has finitely many zeros. L and the set R₀ of r with u^{[r]} ≡ 0 are computable (Berstel–Mignotte 1976). Indeed L can be taken as the lcm of the orders of the roots of unity among the ratios λ_i/λ_j; each u^{[r]} is then zero or nondegenerate, and u^{[r]} ≡ 0 is checked on d consecutive terms.
- (Interp) p-adic interpolation, the p-adic proof of SML (Skolem, Mahler, Lech; cited, not opened). Let p be a prime not dividing the denominators of the c_i, nor c₀, nor the discriminant data needed so that the λ_j are units in a finite unramified extension. Then there is a computable L_p, a multiple of L, such that for each r there is a power series f_r(y) = Σ_m b_{r,m} y^m with b_{r,m} → 0 p-adically and f_r(n) = u_{r+L_p n} for all n ∈ ℕ. For an LRS of the form a·2^n + b with p odd, take L_p a multiple of ord_p(2), ℓ := log_p(2^{L_p}), and f_r(y) = a·2^r·exp(yℓ) + b.
- (Str) Strassmann: if f = Σ b_m y^m with b_m → 0, f ≢ 0, and N is the largest index with |b_N| = max_m |b_m|, then f has at most N zeros in ℤ_p. N is unchanged by any perturbation of the coefficients of sup-norm < max|b_m|.

## 1. Theorem 1 (tier collapse)

(a) S(u) is 0-truncated, so τ≤n S(u) = S(u) for all n ≥ 0. Two discrete sets are equivalent iff they have the same cardinality. So unlabelled tier-n invariants (n ≥ 0) are exactly the functions of |Z(u)| ∈ ℕ ∪ {ℵ₀}. The Skolem predicate is tier −1. "Locating" the zeros is a labelled tier-0 invariant.

(b) The following three functions are Turing-equivalent, each relative to each, uniformly on the class of all rational LRS:
- Sk(u) = [Z(u) ≠ ∅];
- Cnt(u) = |Z(u)|;
- Loc(u) = (L, R₀, Z(u) ∖ ⋃_{r∈R₀}(r + Lℕ)), the last component as a finite set.

*Proof.*
- Loc computes Cnt and Sk trivially. Cnt computes Loc: compute L and R₀ by (SML). For r ∉ R₀, the class contributes finitely many zeros, and Cnt(u^{[r]}) is their number. Search u^{[r]}_0, u^{[r]}_1, … until that many zeros are found.
- Sk computes Loc. For r ∉ R₀, enumerate zeros of u^{[r]}. After the zeros z₁ < … < z_j have been found (j ≥ 0, z₀ := −1), query Sk on the shifted LRS n ↦ u^{[r]}_{n+z_j+1}, which is again a rational LRS of the same order. Stop at the first answer "no". This terminates because Z(u^{[r]}) is finite. ∎

So the whole difficulty sits at tier −1, and tiers −1, 0 and labelled 0 are computably the same problem. This is the LRS instance of Theorem C of `DynamicalMordellLangArithmeticalPositionAndEffectivity` (point-hitting ⇔ effective DML on classes closed under powers and shifts). The same collapse therefore holds for point return sets of any dynamical class on which DML is known.

## 2. Theorem 2 (the p-adic bridge is lax tier-0)

Let p and L_p be as in (Interp). The map n ↦ (r, y) with n = r + L_p y gives an injection

  ι_u : Z(u) ↪ ⊔_{r<L_p} Z_{ℤ_p}(f_r),

and the target is finite in each class r ∉ R₀. By (Str), the computable number N_p(u) := Σ_{r∉R₀} N(f_r) satisfies

  N_p(u) ≥ #⊔_{r∉R₀} Z_{ℤ_p}(f_r) ≥ |Z(u) ∖ infinite part|.

So the bridge transfers infiniteness exactly (classes in R₀) and gives a tier-0 *upper bound* on the finite part. It is not a fidelity-0 reduction in the sense of a bijection on π₀: the injection ι_u is in general not onto, because of *spurious zeros* in ℤ_p ∖ ℕ. By Theorem 1(b), knowing the number of spurious zeros, or knowing which zeros are spurious, is equivalent to deciding Skolem. N(f_r) is locally constant in the coefficients (Str). ∎

## 3. Theorem 3 (profinite discontinuity of the Skolem predicate)

Fix the characteristic polynomial (x − 2)(x − 1). An LRS with this polynomial is determined by (u₀, u₁) ∈ ℚ². Give these the topology induced from ∏_{p odd} ℚ_p², the product topology over all odd primes. For each N let

  M_N := lcm{ ord_{p^N}(2) : p odd prime, p ≤ N },

so 2^{M_N} ≡ 1 (mod p^N) for every odd p ≤ N.

Define
- v_n = 2^{n+1} − 1, with Z(v) = ∅;
- u^{(N)}_n = 2^{n−M_N+1} − 1, a rational LRS with zero at n = M_N − 1, so Z(u^{(N)}) = {M_N − 1} ≠ ∅;
- w_n = 2^n − 1, with Z(w) = {0};
- t^{(N)}_n = 2^{n+M_N} − 1, with Z(t^{(N)}) = ∅.

Then u^{(N)} → v and t^{(N)} → w, coordinatewise in every ℚ_p (p odd): u^{(N)}_n − v_n = 2^{n+1}(2^{−M_N} − 1), and v_p(2^{M_N} − 1) ≥ N for p ≤ N. Similarly t^{(N)}_n − w_n = 2^n(2^{M_N} − 1).

*Consequences.*
- (3a) The Skolem predicate restricted to this two-parameter family of nondegenerate order-2 LRS is discontinuous at v (yes-instances converge to a no-instance) and at w (no-instances converge to a yes-instance), for the P-adic topology for every nonempty set P of odd primes, and for the product over all odd primes.
- (3b) *Zero data agree.* Fix an odd p and L_p = ord_p(2), which is prime to p. For v, the interpolating functions are f_r(y) = 2^{r+1}exp(yℓ) − 1. A zero requires 2^{r+1} ≡ 1 (mod p), so r = L_p − 1. There the unique zero is y = −1, and it is simple because f_r′ = ℓ·2^{r+1}exp(yℓ) ≠ 0. For u^{(N)}, since M_N ≡ 0 (mod L_p) once p ≤ N, the same class r = L_p − 1 carries the unique simple zero y_N = M_N/L_p − 1. We have y_N → −1 in ℤ_p, since v_p(M_N) → ∞. So for large N the two zero configurations have:
  - the same residue class;
  - the same Strassmann count (1, and 0 in the other classes);
  - the same isomorphism type of zero scheme, Spec ℤ_p as a closed subscheme of 𝔸¹_{ℤ_p} given by y − y₀, with a single ℚ_p-rational simple point, trivial Galois action, and one 𝔽_p-point on the special fibre;
  - positions agreeing modulo p^{v_p(M_N)}.
  The normalised power series f_r themselves converge coefficientwise.
- (3c) *Type-2 no-go.* Let 𝒜 be any algorithm that receives, for finitely many odd primes p ∈ P, a p-adic name (a sequence of approximations) of the zero configuration of u at p. Such a configuration consists of L_p, the set R₀, and the interpolating series f_r, or their Weierstrass polynomials, to arbitrary precision. Then 𝒜 does not decide Skolem, even on the family above. *Proof:* such an algorithm computes a continuous function of its input (every type-2 computable function is continuous), and the zero configuration depends continuously on (u₀, u₁) in the P-adic topology. This contradicts (3a). ∎

*Remark.* The obstruction is the density of ℕ in ∏_{p∈P} ℤ_p (indeed in ℤ̂). Position in ℕ is a nowhere-continuous function of p-adic data. Once the archimedean place is added, ℕ is discrete and positions become localisable. In this family, |u^{(N)}_n| is bounded below for n > M_N.

## 4. Theorem 4 (geometric enrichment is translation-blind)

Let λ, μ be nonzero integers ≠ ±1 that are multiplicatively independent, for example λ = 2, μ = 3, and let c ∈ ℚ^×. Put u^c_n = λ^n − c μ^n, a nondegenerate order-2 LRS. Then n ∈ Z(u^c) iff the point (λ^n, μ^n) ∈ 𝔾_m²(ℚ) lies on H_c = {y₁ = c y₂}. The geometric solution object is the pair (𝔾_m², H_c). The ℚ-automorphism (y₁, y₂) ↦ (c y₁, y₂) of 𝔾_m² carries H₁ onto H_c. So every invariant of (𝔾_m², H_c) up to ℚ-automorphism is independent of c. This includes:
- the étale homotopy type of H_c and of the complement;
- Galois action on geometric points;
- ℓ-adic cohomology with Frobenius;
- motive and point counts over every finite field;
- the structured (Galois-equivariant) truncations at every level.

But Z(u^c) ≠ ∅ iff c ∈ (λ/μ)^ℕ, which depends on c. The deciding datum is the position of the orbit point relative to H_c. It is measured by the Weil height (h(c) = n·h(λ/μ) locates n), which combines archimedean and non-archimedean absolute values. ∎

## 5. Interpretation

- (i) *Ceiling of known methods.* By Theorem 2 the p-adic method computes a lax tier-0 invariant, an upper bound. By Theorem 3 nothing computed continuously from p-adic data at finitely many places, or from all finite places in the product topology, can decide Skolem, even in order 2.
- (ii) *Where decidability comes from.* The known decidable cases, orders ≤ 4 (Mignotte–Shorey–Tijdeman; Vereshchagin; cited, not opened), use Baker-type lower bounds for linear forms in logarithms to produce a computable bound B(u) ≥ max Z(u). On any class, "Skolem decidable" ⇔ "a computable such bound exists" (given B, check n ≤ B; conversely, Theorem 1(b)). This is localisation, an archimedean/height datum. It is not a truncation-level invariant of any solution object.
- (iii) *Higher tiers.* Since S(u) is discrete, tiers ≥ 0 coincide (Theorem 1). Structured enrichments do not help:
  - the formal zero scheme with Galois and Frobenius structure (Theorem 3b);
  - the torus geometry (Theorem 4).
  Both are constant on pairs with opposite Skolem answers. The fidelity hierarchy therefore gives a NO-GO for p-adic, profinite and geometry-structured bridges, and no positive traction on the Skolem problem.
- (iv) *Point DML.* By Theorem D of the companion DML package (linear point-hitting with arbitrary targets ≡ Skolem), all of the above applies to point DML for linear maps. By its Theorem C, the tier collapse applies to every class where DML is known, for example étale maps with the Bell–Ghioca–Tucker interpolation. The only place the hierarchy could become non-trivial is positive-dimensional sources, S(n) = fⁿ(Z) ∩ V. There, by J. Bell (arXiv 2610.22123, as recorded in the companion package), tier −1 is already Σ⁰₁-complete for a fixed map.
