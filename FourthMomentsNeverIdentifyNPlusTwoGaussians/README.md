# Moments through degree four never identify n+2 Gaussians in n variables

## Headline

Moments through degree four never identify a generic mixture of k ≥ n+2 Gaussians in n variables. An explicit involution reflects the covariances and keeps every moment of degree at most four, and it does so even when the weights and means are known. At k = n+2 the moment map is still generically finite (Graham's dimension theorem for n ≥ 944, our certificates for 7 ≤ n ≤ 15). So this is a range in every large dimension where the mixture is determined up to finitely many choices but not uniquely, and the generic fibre has even cardinality. Combined with the repository result FourthMomentGaussianMixtures, the largest k identified from order-four moments lies between n − √(6n) + O(1) and n + 1.

Honest placement: about #30–#40, below the top 20. The theorem is complete, elementary and new as far as I can check. It answers the inhomogeneous degree-four case of Blomenhofer's Question 1.1 for every k ≥ n+2, and it separates rational from algebraic identifiability in ARS Problem 23 at order four. The exact threshold, though, is still open on a window of width about √(6n). Closing that window would be a top-20 result. The obstruction is described in Open Question 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Covariance reflection: if f ⟂ (w_j) and f ⟂ (w_j μ_j) in the w-weighted sense, then Σ_j ↦ Σ_j − (2/τ) f_j Π keeps all moments through degree 4. It is an involution, and weights and means are unchanged. | PROVED |
| 2 | For every n ≥ 1 and k ≥ n+2, a generic complex mixture and every real positive mixture in a nonempty open set have a different mixture (not a relabelling) with the same moments through degree 4. This holds even with weights and means fixed. | PROVED |
| 3 | Window: the largest k with generic rational identifiability from moments ≤ 4, call it k₄(n), satisfies n+1−h*(n) ≤ k₄(n) ≤ n+1, where h*(n) = min{h ≥ 3 : (h+1)(h+2) ≥ 6(n−h)} = √(6n) + O(1). | PROVED (lower bound quoted from the repository note) |
| 4 | Algebraic but not rational identifiability at k = n+2: the generic fibre is finite and its number of mixtures, up to relabelling, is even and at least 2. | PROVED for 7 ≤ n ≤ 15 (exact Jacobian certificates) and for n ≥ 944 (Graham, Thm 1(1)). CONDITIONAL on Graham's zero-defect prediction at k = n+2 for 16 ≤ n ≤ 943 |
| 5 | Targets (B) (latent-class models via border subrank) and (C) (ML degree from the permanent and determinant results) | No theorem. Explained below |

### Setting and notation

A complex k-mixture is a list (w_j, μ_j, Σ_j), j = 1..k, with w_j ≠ 0, Σ w_j = 1, μ_j ∈ ℂⁿ and Σ_j complex symmetric. For x ∈ ℂⁿ put a_j = μ_j·x and q_j = xᵀΣ_j x. The directional moment forms of the mixture are

 m₁ = Σ w_j a_j, m₂ = Σ w_j (a_j² + q_j), m₃ = Σ w_j (a_j³ + 3a_j q_j), m₄ = Σ w_j (a_j⁴ + 6a_j² q_j + 3q_j²).

For real positive mixtures (w_j > 0, Σ_j ≻ 0) these are E[(x·X)^d]. By polarization the forms m₁, …, m₄ carry exactly the information in all moment tensors of order at most 4. "Moments through order four" means (m₁, m₂, m₃, m₄). Put S_j = q_j + a_j², which is the second raw moment form of component j and the quadric of the matrix Σ_j + μ_jμ_jᵀ. Then

 m₂ = Σ w_j S_j, m₃ = Σ w_j (3a_j S_j − 2a_j³), m₄ = Σ w_j (3S_j² − 2a_j⁴). (0)

Rational (generic) identifiability for (n, k) means that a Zariski-generic complex mixture is the only k-mixture with its moments through order four, up to relabelling. For real parameters the analogous requirement is outside a proper algebraic subset. Algebraic identifiability means that the generic fibre is finite (Amendola–Ranestad–Sturmfels).

### 1. The reflection (PROVED)

**Theorem 1.** Let (w_j, μ_j, Σ_j) be a k-mixture over ℂ. Let f ∈ ℂᵏ satisfy

 Σ_j w_j f_j = 0, Σ_j w_j f_j μ_j = 0 ∈ ℂⁿ, τ := Σ_j w_j f_j² ≠ 0.

Put Π = Σ_j w_j f_j (Σ_j + μ_jμ_jᵀ), a symmetric n×n matrix, and

 Σ'_j = Σ_j − (2/τ) f_j Π  (j = 1..k).

Then (w_j, μ_j, Σ'_j) has the same moments through order four as (w_j, μ_j, Σ_j). The map ι: Σ ↦ Σ' is an involution: with the same f, applying it twice gives back Σ.

*Proof.* Let G = −(2/τ)·xᵀΠx, a quadric, and Π(x) = xᵀΠx = Σ_j w_j f_j S_j. The new raw quadrics are S'_j = S_j + f_j G and the a_j are unchanged. Using (0):

- m₂ changes by G·Σ w_j f_j = 0.
- m₃ changes by 3G·Σ_j w_j f_j a_j = 3G·(Σ_j w_j f_j μ_j)·x = 0.
- m₄ changes by 3Σ_j w_j[(S_j + f_jG)² − S_j²] = 3G[2Σ_j w_j f_j S_j + τG] = 3G[2Π(x) − 2Π(x)] = 0.

m₁ is untouched. For the involution, the conditions on f involve only w and μ, which are unchanged. The new matrix is Π' = Σ w_j f_j(S_j + f_jG) = Π + τ·(−2Π/τ) = −Π, so the second application adds (2/τ)f_jΠ back. ∎

Remarks. (i) Over ℝ with w_j > 0 and real f ≠ 0, τ > 0 automatically. (ii) The space F(w, μ) = {f : Σw_jf_j = 0, Σw_jf_jμ_j = 0} is the kernel of the (n+1)×k matrix with columns w_j(1, μ_j). Its dimension is at least k−n−1, with equality exactly when the means affinely span ℂⁿ. (iii) Let f range over a w-orthonormal basis of F (dimension m = k−n−1), and replace the reflection by an orthogonal transformation of the vector (Σ_j w_j f^a_j S_j)_a. The same computation then gives an O(m)-action on covariance tuples preserving the moments. Its Lie algebra is the family of skew matrices A with AL = 0 in Graham's Lemma 3, which accounts for the defect binom(k−n−1, 2). At k = n+2, where m = 1, that Lie algebra is zero and the defect vanishes, but O(1) = {±1} survives. Theorem 1 is precisely this surviving discrete symmetry. It is invisible to every tangent-space (Terracini or Jacobian) computation.

### 2. Non-identifiability for every k ≥ n+2 (PROVED)

**Theorem 2.** Let n ≥ 1 and k ≥ n+2.

(a) There is a nonempty Zariski-open set U of complex parameters such that for every x ∈ U the mixture ι(x) of Theorem 1 has the same moments through order four as x and is not a relabelling of x. Hence (n, k) is not rationally identifiable from moments through order four, and the weights and means are the same for the two mixtures.

(b) For real parameters, the set of real positive mixtures (positive weights, distinct means, positive-definite covariances) having a different real positive mixture with the same weights, the same means and the same moments through order four contains a nonempty Euclidean-open set. In particular it has positive Lebesgue measure.

*Proof.* (a) Let U₀ be the set where the first n+1 columns w_j(1, μ_j), j ≤ n+1, are linearly independent. On U₀, Cramer's rule gives a vector f(x) ∈ F(w, μ) with f_{n+2} = 1, f_j = 0 for j > n+2, and f_1, …, f_{n+1} rational in the parameters. Let U be the subset of U₀ where τ(f) ≠ 0, Π ≠ 0 and the means are pairwise distinct. These are open conditions, and U is nonempty: take real positive weights and real means in general position, so τ > 0, then change Σ_{n+2} alone, which changes Π by w_{n+2}·ΔΣ_{n+2} and makes Π ≠ 0.

Suppose ι(x) = σ·x for a relabelling σ. Equal means force σ = id, since the means are distinct. Then f_jΠ = 0 for all j, and f_{n+2} = 1 gives Π = 0, a contradiction. Theorem 1 gives equality of the moments.

(b) Fix real positive weights and real means affinely spanning ℝⁿ with pairwise distinct entries, and a real f ≠ 0 in F (dim F = k−n−1 ≥ 1). Choose real symmetric E_j with Π_E := Σ_j w_j f_j(E_j + μ_jμ_jᵀ) ≠ 0, for instance by varying one E_{j₀} with f_{j₀} ≠ 0. For t ∈ ℝ put Σ_j = tI + E_j. Since Σ_j w_j f_j = 0, the matrix Π for (w, μ, Σ) equals Π_E and does not depend on t. For t large, both Σ_j = tI + E_j and Σ'_j = tI + E_j − (2/τ)f_jΠ_E are positive definite. Near this point, f can be taken continuous (Cramer's rule, since the rank of the constraint matrix is constant n+1). Positivity, distinct means and Π ≠ 0 are all open conditions. The partner differs from any relabelling as in (a). ∎

*Smallest illustration (n = 1, k = 3).* With weights 1/3 each and means −1, 0, 1 we get f = (1, −2, 1). Then (1/3)[N(−1,1) + N(0,1) + N(1,1)] and (1/3)[N(−1,1/3) + N(0,7/3) + N(1,1/3)] have equal moments of orders 1 to 4: 0, 5/3, 0, 23/3. (In one variable this is forced anyway by parameter count. The content of Theorem 2 lies in the range n ≥ 7, where (n+2)·binom(n+2,2) − 1 ≤ binom(n+4,4) − 1.)

### 3. The identifiability window at order four (PROVED, quoting one input)

**Corollary 3.** Let k₄(n) be the largest k such that a generic k-mixture in n variables is rationally identifiable from its moments through order four. Then

 n + 1 − h*(n) ≤ k₄(n) ≤ n + 1, where h*(n) = min{h ≥ 3 : (h+1)(h+2) ≥ 6(n − h)}.

Moreover, every k ≥ n+2 is non-identifiable, not only k = k₄(n)+1.

*Proof.* The upper bound is Theorem 2(a). For the lower bound, the repository note FourthMomentGaussianMixtures (main theorem, §2, together with its Appendix for the equality case) proves generic identifiability up to permutation whenever h = n − k + 1 ≥ 3 and (h+1)(h+2) ≥ 6(k−1). With k = n+1−h this reads (h+1)(h+2) ≥ 6(n−h). Taking h = h*(n) gives the bound. ∎

Examples: n = 10 gives 6 ≤ k₄ ≤ 11; n = 100 gives 80 ≤ k₄ ≤ 101; asymptotically n − √(6n) + O(1) ≤ k₄(n) ≤ n+1. By contrast, parameter counting allows algebraic identifiability up to k ≈ n²/12. Graham's theorem shows that algebraic identifiability really holds for k ≤ n+2 and fails for k ≥ n+3 when n ≥ 944.

### 4. Finite but not unique at k = n+2; even fibre degree

**Theorem 4.** Let n ≥ 7 and k = n+2, and assume:

(N) the unnormalized order-four moment map (w, μ, Σ) ↦ Σ_j w_j(1, m₁, …, m₄)_j has generic Jacobian rank k·binom(n+2, 2).

Then the generic fibre of the normalized moment map is finite and nonempty, and the number of mixtures in it, counted up to relabelling, is even and at least 2.

Hypothesis (N) holds:
- for n ≥ 944, by Graham, *Gaussian mixture moment varieties through order four*, Theorem 1(1). Here k = n+2 is admissible because (n+2)·binom(n+2,2) ≤ binom(n+4,4) for n ≥ 7, and the defect there is binom(1,2) = 0;
- for 7 ≤ n ≤ 15, by the exact certificates listed under Enumeration-only data. A nonzero maximal minor mod p at an integer point is a nonzero integer, so the generic rank over ℚ, and hence over ℂ, is full.

It remains a hypothesis (ARS Conjecture 21 territory) for 16 ≤ n ≤ 943.

*Proof.* (N) means the moment map is generically finite onto its image (the image has the dimension of the source). Let Z be the proper closed set of parameters outside the set U of Theorem 2(a). Its image has dimension < dim U, so a generic point y of the image has its whole fibre inside U. The involution ι of Theorem 1 maps the fibre over y into itself and commutes with relabelling, because a relabelling permutes f compatibly. By Theorem 2(a) it has no fixed point on the set of fibre points modulo relabelling. A fixed-point-free involution on a finite set forces even cardinality, and the fibre is nonempty. ∎

So at k = n+2 algebraic identifiability holds but rational identifiability fails, for an explicit and uniform reason, in every dimension where (N) is known. In ARS Problem 23 terms: let D(k,n) be the least order that gives algebraic identifiability and D_rat(k,n) the least order that gives rational identifiability. Then D(n+2, n) = 4 < 5 ≤ D_rat(n+2, n). Blomenhofer's degree-six theorem gives D_rat ≤ 6 in his range.

### 5. Targets (B) and (C): no theorem

(B) Border subrank and latent-class models. A latent-class tensor with r classes and linearly independent conditional distributions in every mode is a GL-restriction of the scaled unit tensor diag(π). So its subrank is at least r, with equality when r is the rank. Generic border subrank (repository package ExactGenericBorderSubrank), however, measures degenerations of a *generic* tensor to I_r through limits of invertible base changes. These are not stochastic maps and have no likelihood meaning. Identifiability of Sec_r(Segre) (Kruskal; Allman–Matias–Rhodes; Chiantini–Ottaviani–Vannieuwenhoven) concerns rank decompositions, not degenerations. I found no statement in which the exact value Q(n₁, …, n_d) settles a named identifiability or dimension question for a statistical model. Forcing a dictionary would produce exactly the kind of re-statement the ranking excludes.

(C) Permanent and determinant border rank results (repository notes SixRowPermanentExact and DeterminantBorderRank). These concern the ranks of single fixed tensors. ML degree concerns critical points of likelihood on a model variety. I found no model whose ML degree or real identifiability is controlled by those exact ranks.

## What is new relative to the sources

1. Theorem 1. Closest known: Graham, Lemma 3 (2612.00437), and Blomenhofer §4.1 (arXiv 2307.03850) give only the infinitesimal (Koszul and skew) ambiguities. Those vanish at k = n+2. The finite reflection, its involutive nature, and its validity with weights and means held fixed are new as far as I can find.
2. Theorem 2. Closest known: Blomenhofer, §4.1, proves non-identifiability from homogeneous degree-four moments for every k ≥ 2. The inhomogeneous data m₁…m₄ do identify k ≤ n − √(6n) + O(1) (repository note FourthMomentGaussianMixtures), so his argument does not transfer. Graham proves positive-dimensional fibres only for k ≥ n+3. The case k = n+2 is new, as is the real positive-measure statement for every k ≥ n+2.
3. Corollary 3. Combines Theorem 2 with the repository note. It is the first two-sided bound on the order-four rational identifiability threshold.
4. Theorem 4. Closest known: Graham, Theorem 1 (dimension only), and ARS Table 2 (dimensions only). The evenness of the generic fibre and the separation of algebraic from rational identifiability at k = n+2 are new.

## Enumeration-only data

Program: reflect_check.cpp (C++17, arithmetic mod p = 2147483629, random parameters).

- Mode 1 checks Theorem 1: moments through order 4 agree and the covariances change. Verified for (n, k) = (1,3), (2,4), (3,5), (4,6), (5,9), (7,9).
- Mode 2 computes the Jacobian rank of the unnormalized moment map. The certificate file cert_k_n_plus_2.txt holds the n = 11–15 lines; the earlier n = 7–10 runs used the same program.

| n | k | k·m | ambient | rank | Graham's prediction |
|---|---|---|---|---|---|
| 5 | 6 | 126 | 126 | 126 | 126 |
| 6 | 7 | 196 | 210 | 196 | 196 |
| 6 | 8 | 224 | 210 | 210 | 210 |
| 7 | 8 | 288 | 330 | 288 | 288 |
| 7 | 9 | 324 | 330 | 324 | 324 |
| 8 | 10 | 450 | 495 | 450 | 450 |
| 8 | 11 | 495 | 495 | 494 | 494 (ARS: defect 1) |
| 9 | 11 | 605 | 715 | 605 | 605 |
| 9 | 12 | 660 | 715 | 659 | 659 (ARS: defect 1) |
| 10 | 12 | 792 | 1001 | 792 | 792 |
| 11 | 13 | 1014 | 1365 | 1014 | 1014 |
| 12 | 14 | 1274 | 1820 | 1274 | 1274 |
| 13 | 15 | 1575 | 2380 | 1575 | 1575 |
| 14 | 16 | 1920 | 3060 | 1920 | 1920 |
| 15 | 17 | 2312 | 3876 | 2312 | 2312 |

The k = n+2 rows for 7 ≤ n ≤ 15 certify hypothesis (N). Note also (5, 6): k = n+1 is a "perfect" case there (parameters = ambient = 125 after normalization) with a dominant finite map. Rational identifiability at (5, 6) would require degree one. This was not computed.

## Open questions

1. Is a generic (n+1)-mixture in n variables identified by its moments through order four, for n large? More generally, determine k₄(n) on the window n − √(6n) + O(1) < k ≤ n+1. The obstruction is as follows. For k ≤ n+1 there is no linear kernel F, so Theorem 1 has nothing to act on. Even with known weights and means, the cubic constraint leaves the Koszul freedom D ↦ D + Ωx (Ω a skew matrix of linear forms), and the quartic must cut it down. Pinning the mean subspace when the cubic's Fano scheme of (n−k+1)-planes is positive-dimensional needs the quartic test of the repository note's Appendix uniformly over a family of planes. A dimension count suggests this extends the lower bound only to about n − 1.86√n.
2. At k = n+2, is the generic fibre exactly {x, ι(x)}?
3. Prove (N), equivalently zero defect at k = n+2, for 16 ≤ n ≤ 943.
4. For k ≥ n+3, is the generic fibre exactly the O(k−n−1)-orbit of Remark (iii)? This would give ARS Conjecture 21 in full together with the fibre structure. For homogeneous squares it is close to Ottaviani's conjecture on sums of squares.

## Credits

- C. Améndola, K. Ranestad, B. Sturmfels, *Algebraic identifiability of Gaussian mixtures*, IMRN 2018 (arXiv 1612.01129): definitions, Problem 23, Conjecture 21, Table 2.
- C. Améndola, J.-C. Faugère, B. Sturmfels, *Moment varieties of Gaussian mixtures*, J. Algebr. Stat. 2016.
- A. Taveira Blomenhofer, *Gaussian mixture identifiability from degree 6 moments* (arXiv 2307.03850): Question 1.1, §4.1, degree-six identifiability.
- A. Taveira Blomenhofer, A. Casarotti, M. Michałek, A. Oneto, *Identifiability for mixtures of centered Gaussians and sums of powers of quadratics* (arXiv 2204.09356): context.
- P. Graham, *Gaussian mixture moment varieties through order four* (hexagon 2612.00437, unrefereed): Theorem 1 and Lemma 3, used for (N) when n ≥ 944.
- P. Graham, *Gaussian mixture length at order three equals one plus slice rank* (hexagon 2612.00466): order-three picture (ARS Conjecture 18).
- Repository note FourthMomentGaussianMixtures (main theorem and Appendix), together with M. Hochster and D. Laksov, *The linear syzygies of generic forms* (Comm. Algebra 1987), which that note uses.
- Kruskal; Allman, Matias, Rhodes; Chiantini, Ottaviani, Vannieuwenhoven: identifiability of latent-class models, consulted for (B).
