# Exact differentiability order of a^m b^n = z^j: proofs

Informal written proof, not independently audited.

## 0. Setting and statement

C^k(C) is the ring of k times continuously differentiable complex-valued functions on C = R² (k = 0 means continuous). Fix coprime m, n ≥ 2 and j ≥ 1. The *differentiability order* of the equation

 (B) a^m b^n = z^j

is ord(m, n, j) := sup{k ≥ 0 : (B) has a solution a, b ∈ C^k(C)} ∈ {−1, 0, 1, …, ∞} (−1 if there is no continuous solution).

If j ∈ mN + nN, say j = mu + nv, then a = z^u, b = z^v is a polynomial solution and ord = ∞. The package `DifferentiableSolutionsOneComplexVariable` shows ord < ∞ when j ∉ mN + nN (a *gap*), and gives ⌈j/(m+n)⌉ − 1 ≤ ord < j. This package computes ord exactly.

For a gap j put

 s_a := the least s ≥ 1 with j + ms ≡ 0 (mod n),  s_b := the least s ≥ 1 with j + ns ≡ 0 (mod m)

(both exist since gcd(m, n) = 1), and

 κ_0 := ⌈j/(m+n)⌉ − 1,  κ_a := ⌈(j − m s_a)/n⌉ − 1,  κ_b := ⌈(j − n s_b)/m⌉ − 1.

**Theorem.** For a gap j, ord(m, n, j) = max(κ_0, κ_a, κ_b). The same number is the maximal k for which (B) has a C^k solution germ at 0. Equivalently, for k ≥ 0, (B) has a C^k solution iff

 (m + n)k < j, or m s_a + n k < j, or n s_b + m k < j.

Note κ_0 ≥ 0 (j ≥ 1), so a continuous solution always exists, and negative values of κ_a, κ_b never matter.

## 1. Lower bound: explicit solutions

Polar coordinates z = ρe^{iθ}. For real γ > 0 and integer ℓ, the function h = ρ^γ e^{iℓθ} (h(0) = 0) is smooth on C ∖ 0 and homogeneous of degree γ; every partial derivative of order i ≤ ⌈γ⌉ − 1 is homogeneous of degree γ − i > 0, smooth off 0, hence continuous at 0 with value 0. So h ∈ C^{⌈γ⌉−1}(C).

(L0) Choose integers p, q with mp + nq = j and put γ = j/(m+n), a = ρ^γ e^{ipθ}, b = ρ^γ e^{iqθ}. Then a^m b^n = ρ^j e^{ijθ} = z^j, and a, b ∈ C^{κ_0}.

(La) Put a = z̄^{s_a} and b = ρ^β e^{iqθ} with β = (j − m s_a)/n and q = (j + m s_a)/n, an integer by the choice of s_a. If β > 0: a^m b^n = ρ^{m s_a} e^{−i m s_a θ} · ρ^{j − m s_a} e^{i(j + m s_a)θ} = z^j, with a a polynomial and b ∈ C^{⌈β⌉−1} = C^{κ_a}. (If β ≤ 0 then κ_a < 0 and there is nothing to show.)

(Lb) Symmetrically b = z̄^{s_b}, a = ρ^{(j − n s_b)/m} e^{i(j + n s_b)θ/m}, giving C^{κ_b}.

So ord ≥ max(κ_0, κ_a, κ_b), with global solutions.

## 2. A winding lemma

**Lemma W.** Let f be C^k on a disc around 0, with f(w) ≠ 0 for w ≠ 0, and let F_d be the lowest non-zero homogeneous part of its Taylor polynomial of order k (so d ≤ k; F_d a homogeneous polynomial of degree d in z, z̄). Then the winding number q of f around small circles about 0 satisfies |q| ≤ d.

*Proof.* Write f = F_d + F_{d+1} + ⋯ + F_k + R, where R is the Taylor remainder: for every l ≤ k, D^l R(w) = o(|w|^{k−l}) (D^l R is the order-(k−l) remainder of D^l f). Put G(θ) = F_d(e^{iθ}), a non-zero trigonometric polynomial with frequencies in [−d, d]. For ε > 0 let f_ε(θ) = ε^{−d} f(εe^{iθ}). Each θ-derivative of order l ≤ k of R(εe^{iθ}) is a combination of terms ε^{l′}·(D^{l′}R)(εe^{iθ}) times bounded factors (l′ ≤ l), hence o(ε^k); and ε^{−d}ε^iF_i(e^{iθ}) = O(ε) in every C^l norm for i > d. Hence f_ε → G in C^k(S¹) as ε → 0 (using k ≥ d).

Over C, F_d(z, z̄) is a product of linear forms α_i z + β_i z̄ (i = 1, …, d) times a constant; the factor with |α_i| = |β_i| vanishes at two antipodal angles, simply, and the other factors do not vanish on S¹. So every zero θ_0 of G has multiplicity ν(θ_0) ≤ d, with G(θ) = (θ − θ_0)^ν(c_0 + O(θ − θ_0)), c_0 ≠ 0. Choose φ ∈ R such that (i) Re(e^{iφ}c_0) ≠ 0 at each of the finitely many zeros of G and (ii) π/2 − φ is a regular value mod π of arg G on the complement of the zeros (Sard; finitely many conditions to avoid, plus a null set). Then g := Re(e^{iφ}G) is a non-zero real trigonometric polynomial of degree ≤ d, all of whose zeros have multiplicity ≤ d (≤ k), and it has at most 2d zeros counted with multiplicity.

Let u_ε := Re(e^{iφ}f_ε) → g in C^k(S¹). Near a zero θ_0 of g of multiplicity μ ≤ k, g^{(μ)}(θ_0) ≠ 0, so u_ε^{(μ)} ≠ 0 on a fixed neighbourhood for small ε, and by Rolle u_ε has at most μ zeros there; away from the zeros of g, u_ε ≠ 0 for small ε. So for small ε, u_ε has at most 2d zeros on S¹. The closed curve θ ↦ e^{iφ}f(εe^{iθ}) in C ∖ 0 has winding number q and meets the imaginary axis at most 2d times; a closed curve with winding q meets every line through 0 at least 2|q| times. So |q| ≤ d. ∎

## 3. Upper bound

Let a, b be C^k on a disc around 0 with a^m b^n = z^j, j a gap. Then a, b do not vanish on the punctured disc. Let p, q be the winding numbers of a, b around 0; then mp + nq = j.

Let T_a, T_b be the Taylor polynomials of order k, and d_a, d_b the degrees of their lowest non-zero homogeneous parts F_a, F_b (∞ if the polynomial is 0).

*Case 1: d_a, d_b ≤ k.* Then a^m b^n = F_a^m F_b^n + o(ρ^D) with D = m d_a + n d_b, and F_a^m F_b^n is a non-zero homogeneous polynomial of degree D. Comparing with z^j (homogeneous of degree j): if D < j the polynomial would be o(ρ^D), hence 0; if D > j then z^j = o(ρ^j); both impossible. So D = j and F_a^m F_b^n = z^j in C[z, z̄], a polynomial ring in two variables. By unique factorisation F_a = c z^{d_a}, F_b = c′ z^{d_b}, so j = m d_a + n d_b ∈ mN + nN: contradiction. Case 1 is impossible.

*Case 2: d_a = d_b = ∞.* Then a = o(ρ^k), b = o(ρ^k), so ρ^j = |a|^m|b|^n = o(ρ^{(m+n)k}), forcing (m + n)k < j.

*Case 3: d_a = ∞, d_b = d ≤ k* (the symmetric case is identical). Then |a| = o(ρ^k) and |b| ≤ Cρ^d, so ρ^j ≤ o(1)·ρ^{mk + nd}, forcing mk + nd < j. By Lemma W, |q| ≤ d. From mp + nq = j: nq ≡ j (mod m). Let r ∈ {0, …, m − 1} be the residue of q mod m. r ≠ 0: if m | q then m | j = mp + nq, and j = m·(j/m) ∈ mN would not be a gap. Next, nr > j: if j ≥ nr then j − nr is a non-negative multiple of m (since j ≡ nr mod m), so j ∈ mN + nN. Hence nr > j. If q > 0 then q ≥ r, and nd ≥ nq ≥ nr > j, contradicting mk + nd < j. So q < 0 and q ≡ r (mod m) give |q| ≥ m − r. Finally m − r is a positive s with j + ns ≡ j + nm − nr ≡ j − nq ≡ mp ≡ 0 (mod m), so m − r ≥ s_b. Hence d ≥ |q| ≥ s_b and mk + n s_b < j.

In the symmetric case (d_b = ∞, d_a ≤ k) we get nk + m s_a < j.

So a C^k germ solution exists only if (m+n)k < j or m s_a + nk < j or n s_b + mk < j, i.e. k ≤ max(κ_0, κ_a, κ_b). Together with §1 this proves the Theorem. ∎

## 4. Examples and consequences

1. j = 1 (any m, n): κ_0 = 0 and κ_a, κ_b < 0, so ord = 0. This recovers `DifferentiableSolutionsOneComplexVariable`, Proposition E.
2. Frobenius number j = g = mn − m − n: j ≡ −m (mod n) gives s_a = 1 and κ_a = ⌈m − 1 − 2m/n⌉ − 1; j ≡ −n (mod m) gives s_b = 1 and κ_b = ⌈n − 1 − 2n/m⌉ − 1. For m = 2k + 2, n = 2k + 3 (k ≥ 1): 2m/n ∈ (1, 2) and 2n/m ∈ (2, 3), so κ_a = κ_b = 2k − 1, while κ_0 = ⌈(4k² + 6k + 1)/(4k + 5)⌉ − 1 = k. So the separating equation a^{2k+2} b^{2k+3} = z^{4k²+6k+1} of the earlier package has exact order max(k, 2k − 1): it already has a C^{2k−1} solution (with a = z̄ polynomial), and none of class C^{2k} (k ≥ 1). For k = 0 (m = 2, n = 3, j = 1) the order is 0.
3. Optimal solutions always have one of two shapes: both factors homogeneous of the same degree j/(m+n), or one factor the antiholomorphic monomial z̄^s (s = s_a or s_b) and the other homogeneous.
4. ord(m, n, j) is an explicit computable function; in particular the "differentiability order" of every binomial system a^m b^n = z^j is decided, a special case of open question 3 of the earlier package (computable bound K_P) and of the computability of C^k branch classes at an atypical point.

## 5. Weakest steps

1. Lemma W uses C^k convergence f_ε → G on the circle and the choice of φ; the multiplicity bound ν ≤ d for zeros of G comes from the factorisation of a binary form over C.
2. Case 1 uses unique factorisation in C[z, z̄] regarded as a polynomial ring in two independent variables (the restriction to w = z̄ is injective on polynomials).

## 6. References

- J. J. Sylvester, gaps of two-generator numerical semigroups.
- Repository package `DifferentiableSolutionsOneComplexVariable` (threshold, separation, the bounds improved here).
