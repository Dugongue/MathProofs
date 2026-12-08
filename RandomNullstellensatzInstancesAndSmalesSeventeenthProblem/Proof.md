# Random Nullstellensatz instances, Smale's 17th problem, and random degree-bounded Hilbert's tenth problem over C[z]

Written proof, not independently audited.

## 0. Problems, encodings, distributions

**HN** (Hilbert's Nullstellensatz problem): given f_1, …, f_s ∈ Z[x_1, …, x_N], is there x ∈ C^N with all f_i(x) = 0? **∃R**: the same question over R. **DegBd-H10(C[z])**: given F_1, …, F_s ∈ Z[z, x_1, …, x_m] and D (unary), is there x ∈ C[z]^m with deg x_j ≤ D and all F_i(z, x(z)) = 0? The companion package DegreeBoundedHilbertTenthOverPolynomialRings proves DegBd-H10(C[z]) ≡_p HN (coefficient extraction), and ManinBilinearProblemOverFieldsAndFunctionRings proves that Manin's bilinear problem over C (and over every nonzero commutative C-algebra) is ≡_p HN for every nonzero B.

A **shape** is the list of discrete data: (N; d_1, …, d_s) for HN, (m; d_i, e_i; D) for DegBd-H10(C[z]), where d_i is the total degree in x and e_i the degree in z. We use three distributions on instances of a fixed shape.

- **Height box H** (integer model): every coefficient of every monomial allowed by the shape (x^α with |α| ≤ d_i, resp. z^k x^α with k ≤ e_i, |α| ≤ d_i) independent and uniform in {−H, …, H}. "Density" means the limit H → ∞ at fixed shape. Coefficients are written in binary; the input length is Θ(M log H) with M the number of allowed monomials (dense encoding).
- **Kostlan** (complex Gaussian, affine form): f_i(x) = Σ_{|α| ≤ d_i} a_{i,α} (d_i! / ((d_i − |α|)! α!))^{1/2} x^α, with a_{i,α} independent standard complex Gaussians. Equivalently f_i(x) = F_i(1, x) with F_i a unitarily invariant (Bombieri–Weyl) Gaussian form of degree d_i in N + 1 variables. Used in the Blum–Shub–Smale (BSS) model of computation over R or C.
- **Real Gaussian / real box**: as above with real coefficients.

Algorithm notions (always for a fixed distribution): a **coarse** algorithm answers every instance and errs on a set of density → 0; an **errorless heuristic** answers YES/NO correctly or abstains, abstaining with probability → 0 (or ≤ δ in time poly(n, 1/δ)); **average polynomial time** (Levin) means an always-correct algorithm with E[T^ε] = O(n) for some ε > 0; **generic-case decidable** means an errorless algorithm that answers on a density-1 set.

## 1. Zero–one law over C, volume law over R

**Theorem 1.1 (PROVED).** Fix any shape of any of the three problems over C (HN, DegBd-H10(C[z]), Manin's bilinear problem over C with a fixed B and a fixed number of rows and unknowns). Let S_H be the fraction of instances in the height box H that are solvable. Then lim_{H→∞} S_H exists and equals 0 or 1; moreover |S_H − lim| ≤ c(shape)/H.

*Proof.* The coefficient vector ranges over Z^M ⊂ C^M. The set Sol ⊂ C^M of coefficient vectors with a solution is the projection of the incidence variety {(coefficients, solution)} (for DegBd-H10, after coefficient extraction, a solution is a point of C^{m(D+1)}); by Chevalley's theorem it is constructible and defined over Q. A constructible set either is Zariski dense, in which case it contains a dense Zariski-open set U = C^M ∖ V(g) with g ∈ Z[coefficients] nonzero, or it is contained in a proper hypersurface V(g). In both cases the exceptional integer points lie on V(g), and by the Schwartz–Zippel lemma at most deg(g)·(2H+1)^{M−1} of the (2H+1)^M box points lie on V(g). ∎

So at fixed shape the generic answer is a single bit b(shape), and the constant algorithm "answer b(shape)" is coarse with error O(1/H). The content of average-case questions over C is therefore (i) computing b(shape) when the shape is part of the input, and (ii) errorless algorithms. Over R the picture is different:

**Theorem 1.2 (PROVED).** For a fixed shape of ∃R (real solvability of integer systems), lim_{H→∞} S_H exists and equals vol(Sol_R ∩ [−1, 1]^M)/2^M, where Sol_R ⊂ R^M is the semialgebraic set of solvable real coefficient vectors.

*Proof.* Sol_R is semialgebraic (Tarski–Seidenberg) and invariant under multiplication of the coefficient vector of each f_i by a positive real, so it is a cone. Hence Sol_R ∩ [−H, H]^M = H·T with T = Sol_R ∩ [−1, 1]^M a bounded semialgebraic set. Davenport's lattice point lemma (H. Davenport, *On a principle of Lipschitz*, J. London Math. Soc. 26 (1951)) applies to bounded semialgebraic sets, because the number of connected components of the intersection of T with any axis-parallel linear subspace is bounded in terms of the shape: #(Z^M ∩ H·T) = vol(T)H^M + O(H^{M−1}). ∎

Section 4 shows that over R the limit can lie strictly between 0 and 1.

## 2. The density dichotomy for HN

**Theorem 2.1 (PROVED; KNOWN in substance).** Shape (N; d_1, …, d_s) with all d_i ≥ 1, height box H.
(a) If s ≤ N: P[unsolvable] ≤ (Σ_{i ≤ s} Π_{j ≤ s, j ≠ i} d_j)/(2H+1).
(b) If s > N: P[solvable] ≤ (Σ_{i ≤ N+1} Π_{j ≤ N+1, j ≠ i} d_j)/(2H+1).
The same statements hold almost surely under the Kostlan distribution and any distribution with a density.

*Proof.* (a) Put x_{s+1} = … = x_N = 0. The restricted system g_i(x_1, …, x_s) has homogenisations G_i of degree d_i in (x_0, …, x_s): s forms in s + 1 variables, so they have a common zero in P^s. Let R be the resultant of the top-degree parts g_i^{top}(x_1, …, x_s) (s forms in s variables); it is a polynomial in the coefficients, homogeneous of degree Π_{j ≠ i} d_j in the coefficients of the i-th form, and R(x_1^{d_1}, …, x_s^{d_s}) = ±1, so R ≢ 0. If R ≠ 0, no common zero of the G_i lies on x_0 = 0, so the common zero is affine and f is solvable. Schwartz–Zippel bounds P[R = 0].
(b) Let R' be the resultant of the homogenisations F_1, …, F_{N+1} (N + 1 forms in N + 1 variables). It is nonzero at F_i = x_i^{d_i} (i ≤ N), F_{N+1} = x_0^{d_{N+1}}, i.e. f_i = x_i^{d_i}, f_{N+1} = 1. If R' ≠ 0 the F_i have no common projective zero, in particular no affine one. ∎

So b(shape) = [s ≤ N] for dense HN, and "answer YES iff s ≤ N" is a linear-time coarse algorithm. The error bound is useful only when H exceeds the Bezout-type numerator; in an encoding where the shape grows with the input and H stays bounded, Theorem 2.1 says nothing.

## 3. What Smale's 17th problem gives, made exact

**KNOWN (Smale's 17th problem).** For square projective systems (N homogeneous equations in N + 1 variables) under the Bombieri–Weyl Gaussian distribution, an approximate zero in the sense of Smale can be computed in average time polynomial in the dense input size L in the BSS model: C. Beltrán and L. M. Pardo, *Smale's 17th problem: average polynomial time to compute affine and projective solutions*, J. AMS 22 (2009) (randomised); P. Bürgisser and F. Cucker, *On a problem posed by Steve Smale*, Ann. Math. 174 (2011) (deterministic, L^{O(log log L)}, and smoothed analysis); P. Lairez, *A deterministic algorithm to compute approximate roots of polynomial systems in polynomial average time*, Found. Comput. Math. 17 (2017); P. Lairez, *Rigid continuation paths I*, J. AMS 33 (2020) (quasi-linear). A finite-precision version for bounded degree: I. Briquel, F. Cucker, J. Peña, V. Roshchina, arXiv:1205.0869.

This is a *search* result for systems that are always solvable projectively. For the *decision* problem HN the generic answer is trivial (Theorem 2.1), so the decision content is entirely in errorless certification.

**Theorem 3.1 (PROVED from KNOWN).** Under the Kostlan distribution, in the BSS model over C, HN restricted to shapes with s ≤ N has an always-correct algorithm running in average polynomial time; it answers YES with a certified affine zero for all inputs outside a measure-zero set, and on that set falls back to an exponential-time exact method.

*Proof.* Restrict to x_{s+1} = … = x_N = 0. The restriction of a Bombieri–Weyl form to a coordinate subspace is a Bombieri–Weyl form in fewer variables (the surviving monomials keep their multinomial variances), so the restricted system is a Kostlan square system in P^s, of dense size at most the input size. Run Lairez's deterministic algorithm to get an approximate zero ζ̃ ∈ P^s with associated zero ζ. Certify, with Smale's α-test (the quantity α = βγ, with γ bounded above by the higher-derivative estimate γ ≤ D^{3/2}μ_norm/2 of Shub–Smale and μ_norm bounded above by a Frobenius norm computable with field operations), a ball around ζ̃ containing ζ and not meeting x_0 = 0. Then ζ is affine and the answer YES is correct. The certification fails only when ζ is at infinity, which happens on the measure-zero set where the top-degree resultant of Theorem 2.1(a) vanishes, or when finitely many extra Newton steps are needed; the expected number of Newton steps for certification is bounded by the expected log of the condition number, which is polynomial (Bürgisser–Cucker, *Condition*, Ch. 17–18). On the measure-zero set use any exact algorithm (e.g. Gröbner bases); measure zero does not change the expectation. ∎

**Theorem 3.2 (PROVED; linearisation, technique KNOWN).** Shape with all d_i = d and s ≥ μ := C(N + d, d) (the number of monomials of degree ≤ d). There is an errorless deterministic polynomial-time algorithm (bit model, height box; also BSS, Kostlan) that answers NO correctly on all but a fraction ≤ μ/(2H+1) of instances and abstains otherwise.

*Proof.* Write the system as C·v(x) = 0 with C ∈ Z^{s × μ} the coefficient matrix and v(x) the vector of monomials, whose entry for the monomial 1 equals 1. If rank C = μ then C·v = 0 forces v = 0, impossible; answer NO. Otherwise abstain. Rank μ fails only if a fixed μ × μ minor (degree μ in the coefficients, nonzero at a permutation-like matrix) vanishes. ∎

**Theorem 3.3 (Nullstellensatz degree of random overdetermined systems; PROVED, KNOWN in substance — Macaulay).** Let s = N + 1 and f generic (outside a proper Zariski-closed set; in particular with probability 1 − O(1/H) in the height box). Then the least t such that 1 = Σ g_i f_i with max_i(deg g_i + d_i) ≤ t is exactly t* = Σ_{i=1}^{N+1}(d_i − 1) + 1. The Macaulay linear system at degree t* has Σ_i C(N + t* − d_i, N) unknowns; for all d_i = d ≥ 2 this is ≥ C(Nd, N) ≥ d^N, exponential in N while the dense input size is poly(N) for fixed d.

*Proof.* Homogenising, a certificate of degree t exists iff x_0^t ∈ I_t, I = (F_1, …, F_{N+1}) with F_i the homogenisations (homogenisation is a linear bijection between affine polynomials of degree ≤ d_i and forms of degree d_i, so the F_i are generic forms). Generic F form a regular sequence (Theorem 2.1(b) resultant ≠ 0), so A = C[x_0, …, x_N]/I is an Artinian complete intersection with Hilbert function positive exactly in degrees 0, …, σ, σ = Σ(d_i − 1), and A_{σ+1} = 0. Thus x_0^{σ+1} ∈ I and t* ≤ σ + 1. For the lower bound it suffices that x_0^σ ∉ I (then x_0^t ∉ I for all t ≤ σ). The set {F : x_0^σ ∈ (F)_σ} is Zariski closed. If it contained all F, then by GL_{N+1}-equivariance ℓ^σ ∈ (F)_σ for every linear form ℓ and every F; since σ-th powers of linear forms span all forms of degree σ in characteristic 0, A_σ = 0, contradicting σ being the socle degree. So x_0^σ ∉ I for generic F. ∎

So the linear-algebra (Nullstellensatz/Macaulay) route to errorless NO answers is polynomial exactly when the certificate degree is O(1), i.e. in the regime of Theorem 3.2, and exponential at s = N + 1. In between, the degree of regularity of generic overdetermined systems is governed by Fröberg's conjecture (open in general).

**OPEN 3.4.** (a) An errorless algorithm in average polynomial time for HN on the height box (or Kostlan) with N < s < C(N + d, d). (b) For s ≤ N on the *height box*: Theorem 3.1 needs E[μ_2(f)²] (mean square condition number over the zeros) to be polynomially bounded for integer coefficients; this is not known (the Gaussian analyses do not apply to a lattice-supported distribution). The real analogue of (a) has a sum-of-squares refutation threshold m ≳ n·(n/d)^{D−1} with a matching low-degree lower bound (J.-T. Hsieh and P. K. Kothari, *Algorithmic thresholds for refuting random polynomial systems*, arXiv:2110.08677), which is the closest known result.

## 4. Real systems: the density is not 0–1

**Theorem 4.1 (PROVED).** Dense real shape (N; d_1, …, d_s), height box or real Gaussian.
(a) s > N: density of real-solvable instances is 0 (Theorem 2.1(b): no complex zero).
(b) s ≤ N and every d_i odd: density 1, with the bound of Theorem 2.1(a).
(c) s ≤ N and some d_i even: the limit density (Theorem 1.2) lies strictly between 0 and 1.

*Proof.* (b) Restrict to x_{s+1} = … = x_N = 0 as in 2.1(a). The homogenisations G_i have odd degree, so G = (G_1, …, G_s): S^s → R^s is an odd map; by the Borsuk–Ulam theorem it has a zero on S^s. If the top-degree resultant R of 2.1(a) is nonzero, the top forms have no common nonzero complex (hence real) zero, so the zero has x_0 ≠ 0 and gives a real affine solution.
(c) Lower bound: near any system with a real zero at which the Jacobian has rank s (e.g. f_i = x_i + c·x_i^{d_i}, zero at the origin, Jacobian of rank s), real solvability persists under small perturbation of the coefficients (implicit function theorem). So Sol_R has nonempty interior; being a cone, T = Sol_R ∩ [−1,1]^M has positive volume. Upper bound: let d_1 be even and f_1^0 = 1 + x_1^{d_1} + … + x_N^{d_1}. For any perturbation p of degree ≤ d_1 with coefficients bounded by ε, |p(x)| ≤ εC_N(1 + Σ x_j^{d_1}) (each monomial of degree ≤ d_1 is bounded by 1 + Σ x_j^{d_1} up to a constant), so f_1^0 + p > 0 on R^N for ε < 1/C_N. Hence the complement of Sol_R also has nonempty interior and positive volume in the cube. ∎

**Consequence.** For ∃R on random dense systems, no trivial rule is coarse: any coarse algorithm must actually decide real solvability on sets of positive density. Known algorithms for real feasibility on random inputs (Cucker–Krick–Malajovich–Wschebor, *A numerical algorithm for zero counting* I–III; Bürgisser–Cucker–Lairez, *Computing the homology of basic semialgebraic sets in weak exponential time*, J. ACM 66 (2019)) run in (condition-dependent) exponential time; average polynomial time for real feasibility of random dense systems is **OPEN**.

By the D = 0 slice (the instance (f, 0) of DegBd-H10(R[z]) is f itself), Theorems 4.1 and 2.1 are literally statements about DegBd-H10(R[z]) and DegBd-H10(C[z]) on that slice.

## 5. Native random instances of degree-bounded H10 over C[z]

Height box on F_1, …, F_s ∈ Z[z, x] with deg_x F_i ≤ d_i (total, d_i ≥ 1), deg_z F_i ≤ e_i, and a fixed D. This distribution is *not* the pullback of the dense HN distribution: the extracted system is structured.

**Theorem 5.1 (PROVED).**
(a) If m ≥ Σ_i (e_i + 1), the density of solvable instances is 1 (already with constant solutions, any D ≥ 0).
(b) If e_i ≥ D − 1 for all i, m < Σ_i (e_i + 1) and m(D + 1) < Σ_i (e_i + d_i D + 1), the density of solvable instances is 0.

*Proof.* (a) x ∈ C^m is a constant solution iff the polynomials P_{i,k}(x) = [z^k]F_i(z, x), k ≤ e_i, all vanish. The P_{i,k} are independent dense random polynomials of degree d_i in m unknowns (distinct (i, k) use disjoint sets of coefficients). Apply Theorem 2.1(a) with Σ(e_i + 1) ≤ m equations.
(b) For x ∈ C[z]^m with max deg x_j = δ ≤ D, the linear map ev_x: F_i ↦ F_i(z, x(z)) from the coefficient space P_i to C[z]_{≤ e_i + d_iδ} is surjective: if δ = 0 the terms z^k (k ≤ e_i) already span C[z]_{≤ e_i}; if δ ≥ 1 pick x_j of exact degree δ, then z^k x_j^l (k ≤ e_i, l ≤ d_i) have leading degrees k + lδ, which cover every integer in [0, e_i + d_iδ] because e_i + 1 ≥ δ, so they span by triangularity. Let I_δ = {(F, x) : deg x = δ exactly (max over j), F(z, x) = 0}. Its fibre over each such x is a linear subspace of codimension Σ_i(e_i + d_iδ + 1), and the x of degree δ form a variety of dimension m(δ + 1). So dim I_δ = dim P + m(δ+1) − Σ_i(e_i + d_iδ + 1) < dim P for every 0 ≤ δ ≤ D (the difference is affine in δ, negative at δ = 0 and δ = D). Hence the projection of ∪_δ I_δ to P lies in a proper closed subset, and Theorem 1.1 gives density 0. ∎

**OPEN 5.2 (the Tsen–Lang gap).** The remaining shapes have m < Σ(e_i + 1) ≤ m + D(m − Σ d_i), which forces m > Σ_i d_i. There the expected dimension of degree-≤ D solutions is nonnegative but solvability for generic F needs the incidence projection to be dominant, which counting does not give. For F without z (e_i = 0) these are polynomial curves of degree D on a general affine variety, i.e. rational curves meeting the hyperplane at infinity in one point with full contact; existence for low-degree general hypersurfaces is a strong-approximation question over C(z) of the kind treated by Q. Chen and Y. Zhu (A¹-curves and strong approximation over function fields). Linear example (d = 1, s = 1, m ≥ 2): a(z)·x + b(z) = 0 is solvable with deg x ≤ max(e − 1, 0) whenever gcd(a_1, …, a_m) = 1 (Sylvester), which holds generically; so b = 1 there.

## 6. Self-check

- Theorem 1.1 uses only that the solvable set is constructible over Q at fixed shape; for DegBd-H10 this is the coefficient extraction with D fixed. If D is part of the input, the union over D is not constructible and the theorem is applied at each D separately.
- Theorem 2.1: the top-degree resultant of the restricted system is a nonzero polynomial even though the restriction kills some coefficients: its arguments are the coefficients of monomials in x_1, …, x_s only, which are free.
- Theorem 3.1: the reduction keeps the Kostlan distribution only because it restricts to a coordinate subspace; a random linear section would also work by unitary invariance.
- Theorem 4.1(c): the open set of solvable systems needs some real zero with Jacobian of rank s; such systems with exact degrees d_i exist (take f_i = x_i + c·x_i^{d_i} with c small, restricted zero at 0).
- Theorem 5.1(b) requires e_i ≥ D − 1; without it ev_x can drop rank on high-degree x and the count fails.
- Weakest step: Theorem 3.1's certification and expected-cost bookkeeping, which is assembled from the cited literature (α-theory and Lairez's algorithm) rather than re-derived line by line.
