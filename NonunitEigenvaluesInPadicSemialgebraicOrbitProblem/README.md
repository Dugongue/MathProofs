# Nonunit eigenvalues in the p-adic semialgebraic orbit problem

**Status.** Written proof. The logarithmic-rank-one case below is unconditional, including p=2. The arbitrary-rank extension uses two stated OpenAI manuscript results. We address one shared time variable and explain the limits for multiple visits in §5.

## 1. Result

At each of finitely many fixed primes p take finitely many matrices with algebraic entries, diagonalizable over ℚ_p. Specify algebraic constants by equations and isolating balls. Allow arbitrary valuations of the eigenvalues, including both positive and negative valuations in one matrix. For nonzero eigenvalues λ write u(λ)=p^(−v_p(λ))λ. Take the multiplicative rank modulo torsion of all the u(λ) at that prime.

At each prime prescribe a semialgebraic condition in the entries of the powers M^n, with a common integer n≥0. One example is ∃y∈S with M^n y∈T, for semialgebraic source and target. Local witnesses at different primes may be different.

**Theorem.** If each local rank is at most one, it is decidable whether there exists such an n and whether there are infinitely many. For arbitrary rank at odd primes the same holds assuming the effective truncated Vojta and full p-adic Schanuel statements cited below. In both versions every infinite answer set contains an infinite arithmetic progression. A Presburger constraint on n is allowed.

This treats the one-visit part of the nonunit question in *PadicMultipleReachabilityMeetsFourExponentials*. The p-adic absolute values alone do not give the rank condition. We use the units obtained after removing the powers of p.

## 2. Separating slopes

Eliminate local quantifiers first by Macintyre's theorem, keeping the matrix entries as parameters. Use polynomial equality and membership in the nonzero h-th powers as atoms, allowing Boolean combinations. Treat n=0 separately. Diagonalization expresses each polynomial tested for n≥1 as

    F(n) = Σ_s p^(sn) f_s(n),        f_s(n)=Σ_j c_{sj} u_{sj}^n,

where s is an integer and all u_{sj} are algebraic p-units. Terms from zero eigenvalues have disappeared. Split n into finitely many progressions to remove all multiplicative torsion in the unit groups. In detail take a common step L divisible by the torsion orders and all exponents h in the tests. Increase L to put every L-th unit power in 1+pℤ_p for odd p or 1+4ℤ₂ at 2. Write n=b+Lt with 1≤b≤L and t≥0, incorporating the factors depending on b into the coefficients. Refine for any Presburger condition and handle finite exceptions separately. At each p choose a multiplicative basis w=(w₁,…,w_r) of the group of L-th unit powers by number-field unit algorithms. The resulting functions are

    F(b+Lt) = Σ_s p^(sLt) f_s(w₁^t,…,w_r^t)

with algebraic Laurent polynomials f_s. Discard identically zero polynomials. If none remain, every test on this F is constant.

We need the following separation property for each nonzero f and each rational η>0:

    beyond a computable threshold,  f(w^t)≠0 and v_p(f(w^t)) ≤ ηt.

The next sections prove it. Assuming it for now, take the smallest remaining slope s₀. Each later f_s has valuation bounded below by the minimum coefficient valuation. Taking η=L/2 shows that for all sufficiently large t each later term divided by the leading one has valuation greater than 2v_p(h) for every relevant h. The sum is nonzero, and its ratio to the leading term is an h-th power by Hensel's lemma. Since h divides L, even the factor p^(s₀Lt) can be discarded in power tests. Thus on a computable tail all equality tests are settled, and all remaining atoms depend only on the nonzero unit-block values f_{s₀}(w^t).

## 3. Unconditional separation at rank one

Rank zero gives constants. In rank one factor each nonzero Laurent polynomial over a number field as c X^a ∏_j(X−β_j), absorbing zero roots into a. The chosen w is nontorsion. Each equality w^t=β_j occurs at most once and its possible exponent can be computed from multiplicative relations. Off these exceptions a root with nonzero valuation contributes a constant valuation. For each unit root, [Yu's effective p-adic logarithmic-form bound](https://doi.org/10.1515/FORUM.2007.009) applied to w^t β_j^{-1}−1 bounds the valuation by an effective O(log(2+t)) with fixed algebraic data. Summing proves the separation property. This uses one-variable factorization only after removing the slope. No rank-two S-unit estimate is required.

## 4. Arbitrary rank via a logarithmic differential

Assume [OpenAI family 383, effective truncated Vojta, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). We give the height details because an unspecified exceptional set would not yield a decision procedure.

For multiplicatively independent w, a proper closed subset of the split torus contains w^t for only effectively many t. Indeed the effective torus-intersection lemma in §2 of *Arbitrary logarithmic rank for p-adic multiple reachability* computes the inverse image as a finite union of lattice cosets. A nontrivial progression would be dense in the torus since no nonzero character takes w to a root of unity. The lemma uses only Theorem A, via dimension induction after dividing out connected stabilizers. Thus we can avoid any finite list of computable proper closed subsets on an effective tail.

Work over a number field K for the data with chosen place above p. Resolve the boundary of (ℙ¹)^r together with the zero locus of f, obtaining a smooth projective X and a reduced normal-crossing divisor D consisting of the full inverse image of the union. Use a resolution that is an isomorphism off this union. For L₀=K_X+D the pullback

    s = dlog X₁ ∧ ⋯ ∧ dlog X_r

is a nonzero section. Near the boundary the logarithmic derivatives have at most logarithmic poles. Above the open torus the form is regular, so as a section of L₀ it vanishes on every component of D there.

Choose a sufficiently positive H with H and H+L₀ globally generated. In generators for H+L₀ include all products of s with the chosen generators of H. Off s=0 the height h_{L₀} in this presentation is the sum of nonnegative local terms. Each is the normalized logarithm of the ratio of the maximum norm of all generators of H+L₀ to the maximum over just the products with s. The product formula gives the stated sum. Enlarge S to include all archimedean places, places above p, places where coordinates of w are nonunits and bad-model primes. Outside S the reduction of w^t is in the torus. At any contact with D, the section s therefore vanishes in reduction, so that place contributes at least its truncated contact weight to h_{L₀}. All exclusions can be made effective by spreading out the equations, ideal containments on the torus, generation data and morphisms.

Let Δ_p denote the normalized local term at our chosen place. Theorem A with an ample height h_A, degree bound one and positive rational ε now gives, outside an effective proper exceptional set,

    Δ_p ≤ h_{L₀} − N_S^(1)(D) ≤ ε h_A + C + log|disc K|/[K:ℚ].

We record why this controls v_p(f) effectively. Write δ for the unnormalized base-p logarithm of the same local norm ratio. It is Δ_p times a known positive constant. On the inverse image of the compact set of unit coordinates, every zero of f lies where s vanishes. Locally trivialize the bundles. A sufficiently high power of the local equation of s is divisible by the local pullback of f on the inverse image of the torus, by the radical ideal criterion. On finitely many compact local pieces the regular quotient is bounded, and the maxima of the two generating systems in their trivializations are bounded above and away from zero. Hence for positive integers M,B,

    v_p(f) ≤ M δ + B

off the two zero loci, for some M,B. Such a pair can be found by enumeration and semialgebraic decision over the local field: use the maximum norm ratios raised to integral powers and the fixed threshold p^B. Thus this comparison requires no ineffective analytic constant.

On a dense chart the lift to X is given by rational functions of w^t. Using any projective embedding for A, elementary polynomial height inequalities give h_A ≤ c(t+1) with computable c, since h(w_i^t)=t h(w_i). Exclude the chart complement and the images of the proper exceptional loci using the first paragraph of this section. Take ε small enough that the coefficient of t in the resulting bound for v_p(f) is below η/2. Absorbing the remaining constants on a computable tail proves separation.

## 5. Deciding the tail

In rank one the map t↦w^t extends to a homeomorphism from ℤ_p onto 1+p^{v_p(w−1)}ℤ_p, including p=2 with our choice of fourth-power neighbourhood. This follows from the logarithm and exponential isometries. Check existence of a point in that ball satisfying the remaining semialgebraic Boolean combination and nonvanishing of all tested leading polynomials by ordinary p-adic elimination. Rank zero is direct.

At arbitrary rank and odd p use [OpenAI family 382, full p-adic Schanuel](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex) with [Mariaule's Theorem 4.3](https://arxiv.org/abs/1408.0900). Each coordinate is exp(pz_i t) with z_i the unique element of ℤ_p satisfying exp(pz_i)=w_i. This gives the required local test in the decidable exponential structure.

The surviving condition in t is open at each prime because all the tested polynomial values are required nonzero and power classes are open and closed in the multiplicative group. If it is nonempty at every prime, CRT yields an arithmetic progression of integer t throughout the product of some local balls. Remove its finite prefix below the separation threshold. If some local set is empty, no t on the tail works. Check every finite prefix by exact semialgebraic tests.

For fixed algebraic starting points, ordered visits to any finite list of targets follow by finding the earliest admissible visit after the preceding one, using the same tail decision with a lower bound. This greedy choice cannot preclude a later visit. The argument does not decide unrestricted multiple nonunit visits from a common unknown starting point. In the one-time source formula a different starting point is allowed at each successful time.
