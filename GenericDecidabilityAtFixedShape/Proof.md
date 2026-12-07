# Proofs

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Audit changes are marked "Corrected:".

## 0. Setting

A *shape* fixes finitely many coefficient slots; its instances are the integer points c ∈ Z^N of the coefficient space A^N. The height box is B_H = [−H, H]^N ∩ Z^N. A problem P ⊆ Z^N is *generically decidable at this shape* if there is a correct partial algorithm (halting only with the right answer) whose domain D satisfies |D ∩ B_H| / |B_H| → 1.

**Schwartz–Zippel count.** If E ⊊ A^N is Zariski-closed and defined over Q, choose a nonzero G ∈ Q[c] of degree e vanishing on E; then |E ∩ B_H| ≤ e (2H+1)^{N−1}, so the proportion is ≤ e/(2H+1) = O(1/H).

## 1. Hilbert's tenth problem at a fixed universal shape

Let V_{n,d} be the polynomials in Z[x_1, …, x_n] of total degree ≤ d; write f = F_d + (lower terms), F_d the degree-d form (possibly 0).

**Universality at degree 4.** Jones (1982) gives a universal equation of degree 4 in 58 unknowns ranging over N. Replace each unknown by a sum of four squares of integer unknowns (equations x = a² + b² + c² + e², degree 2), introduce a new integer unknown for each product of two variables occurring in the degree-4 polynomial (degree-2 equations u = xy), so that everything becomes a finite system of quadratic equations q_1 = … = q_t = 0 over Z; then Σ q_j² = 0 is a single degree-4 equation over Z with the same solvability, in some fixed number n_0 of unknowns, with the parameter (the instance of the universal set) entering through constant terms. Adding unused unknowns gives universality for every n ≥ n_0 and every d ≥ 4. So H10 restricted to V_{n,d} is undecidable for n ≥ n_0, d ≥ 4.

**Quoted theorem (Birch; inhomogeneous form, Schmidt; cf. van Ittersum).** Let f ∈ Z[x_1..x_n] have degree d ≥ 2 and top form F = F_d, and let V* = { x ∈ C^n : ∇F(x) = 0 }. If n − dim V* > (d−1)2^d, then for any box 𝔅 ⊆ R^n the number of x ∈ Z^n ∩ P𝔅 with f(x) = 0 is 𝔖(f) J_𝔅(F) P^{n−d} + o(P^{n−d}), where the singular series 𝔖(f) = Π_p σ_p(f) converges absolutely, σ_p(f) > 0 whenever f has a nonsingular zero in Z_p^n, and J_𝔅(F) > 0 whenever 𝔅 contains a nonsingular real zero of F in its interior.

**Theorem 1.** Let d ≥ 4 and n ≥ max(n_0, (d−1)2^d + 1). There is a proper Zariski-closed E ⊊ A^N (N = dim V_{n,d}) and an algorithm deciding solvability over Z of every f ∈ V_{n,d}(Z) \ E. Consequently H10 on V_{n,d} is undecidable but decidable on a proportion 1 − O(1/H) of B_H.

*Proof.* Let E = E_1 ∪ E_2 with E_1 = { Disc(F_d) = 0 } (contains the f with F_d singular, in particular deg f < d) and E_2 = the Zariski closure of Σ = { f : ∃ x ∈ C^n, f(x) = 0, ∇f(x) = 0 }.

*E_2 is proper.* In the incidence set { (f, x) : f(x) = 0, ∂_1 f(x) = … = ∂_n f(x) = 0 }, for fixed x the n + 1 conditions are linear in the coefficients of f and independent: f(x) involves the constant coefficient with coefficient 1, while ∂_i f(x) involves the coefficient of x_i with coefficient 1 and no constant coefficient. So the incidence set has dimension N − (n+1) + n = N − 1 and its projection Σ has closure of dimension ≤ N − 1. E_1 is a hypersurface (the discriminant of degree-d forms is a nonzero polynomial).

*Algorithm off E.* Let f ∉ E. Then F = F_d is nonsingular (V* = {0}) and the affine hypersurface f = 0 is smooth over C.
(i) If F is definite (decidable by real quantifier elimination), then |f(x)| ≥ c|x|^d − C|x|^{d−1} − C for explicit c > 0, C, so all real zeros lie in an explicit ball; search it.
(ii) Otherwise F has a nonzero real zero ξ. Since F is nonsingular, ∇F(ξ) ≠ 0 (nonsingularity over C includes real points). [If d is even and F is semidefinite but not definite, its nonzero real zeros are minima, hence singular — impossible; so for nonsingular F "not definite" means F has a nonsingular real zero.] Choose a small box 𝔅 around ξ; J_𝔅(F) > 0. Since dim V* = 0 and n > (d−1)2^d, the quoted theorem applies: if 𝔖(f) > 0 then f has integer zeros (indeed ≫ P^{n−d} of them). Since f = 0 is smooth, every Z_p-zero is nonsingular, so 𝔖(f) > 0 iff f has a Z_p-zero for every p (each σ_p > 0, and the product converges absolutely, so no factor tends to 0 — here we use that σ_p > 0 for each p together with absolute convergence, which gives a positive product). Conversely an integer zero gives Z_p-zeros. So f is solvable over Z iff it is solvable over every Z_p.
(iii) Local solvability is decidable: let Δ_f ≠ 0 be an integer such that for p ∤ Δ_f both F mod p is nonsingular and f = 0 is smooth over F_p (Δ_f exists by the smoothness over Q and is computable, e.g. from an explicit Nullstellensatz certificate 1 ∈ (f, ∂f) and 1 ∈ (∂F)-saturation). For p ∤ Δ_f, the projective closure of f = 0 is smooth with smooth hyperplane section at infinity, and the Lang–Weil estimate with explicit constants gives #{x ∈ F_p^n : f(x) = 0} = p^{n−1} + O_{n,d}(p^{n−3/2}) > 0 for p > p_0(n,d) explicit (geometric irreducibility of f = 0 is arranged by enlarging E, see below); any such point is smooth and Hensel-lifts. So only the finitely many primes p | Δ_f or p ≤ p_0(n,d) need checking, and solvability over Z_p of a single polynomial is decidable (decidability of the theory of Q_p, Ax–Kochen–Ershov; or directly by Hensel's lemma with a bound on the needed precision for smooth f). ∎

(Geometric irreducibility of f = 0 holds off a further proper closed set, which we add to E; in fact a nonsingular top form with n ≥ 3 already forces it, but we do not need this.)

**Remark.** The hard instances of a universal shape therefore all lie in E: polynomials whose top form is singular (Jones-type universal polynomials have dim V* ≥ n − (d−1)2^d) or whose zero set is singular. The undecidability of H10(Z) is, in the height ordering at fixed shape, carried by a thin algebraic set.

## 2. Product systems at fixed shape

Shape (s, r, n): an instance is (A, b, λ_1, μ_1, ν_1, …, λ_n, μ_n, ν_n) with A ∈ Z^{r×s}, b ∈ Z^r and λ_i, μ_i, ν_i affine forms on Z^s with integer coefficients; it is a yes-instance if ∃ x ∈ Z^s with Ax = b and λ_i(x)μ_i(x) = ν_i(x) for all i. Write L for the 3n × s matrix of linear parts of the forms, and k = s − r.

**Theorem 2(a).** If k ≥ 3n, let E_a = { rank A < r } ∪ { rank [A; L] < r + 3n } (a proper closed set: product of two maximal minors). Off E_a solvability is decidable.

*Proof.* Decide Ax = b over Z by Smith normal form; if unsolvable, answer no. Otherwise Λ = x_0 + K, K = ker_Z A of rank k. The affine map Φ(x) = (λ_i(x), μ_i(x), ν_i(x))_i sends Λ onto Φ(x_0) + L(K), and rank L(K) = rank[A; L] − rank A = 3n, so M := L(K) has finite index D in Z^{3n} (computable), and D Z^{3n} ⊆ M. The question is whether some (a, b, c) ∈ Φ(x_0) + M has c_i = a_i b_i. Membership in Φ(x_0) + M depends only on the residue mod D, and (a_i, b_i, a_i b_i) mod D depends only on (a, b) mod D. So the instance is solvable iff some (a, b) ∈ (Z/D)^{2n} has (a, b, ab) ∈ (Φ(x_0) + M)/DZ^{3n}: a finite check. ∎

**Theorem 2(b,c).** If k < n, there is a proper closed E_b such that every instance off E_b has no complex solution; if k = n, there is a proper closed E_c such that every instance off E_c has finitely many complex solutions. In both cases solvability is decidable off the exceptional set.

*Proof.* Incidence I = { (c, x) : Ax = b, λ_i(x)μ_i(x) = ν_i(x) } ⊆ A^N × C^s. For fixed x the r + n conditions are independent in c: the j-th linear equation involves b_j with coefficient −1, the i-th product equation involves the constant term of ν_i with coefficient −1, and these slots are distinct. So dim I = N + s − r − n = N + k − n. If k < n the projection to A^N is not dominant; let E_b be the closure of its image. If k = n, the generic fibre is finite (or empty); let E_c be the closure of the set of instances with a positive-dimensional fibre (a proper closed set by upper semicontinuity of fibre dimension on I). Algorithm: compute a Gröbner basis of the instance's ideal over Q; if it is (1) answer no; if the ideal is zero-dimensional, compute its finitely many solutions as algebraic points and test whether any is integral. Both tests terminate on every instance off E_b resp. E_c. ∎

**Undecidability in each regime.** Conditional on Sun's system, some H_99 instance family I(a) (input a in a right-hand side) is universal, with shape (s_0, r_0, 99). Adding unused unknowns raises s; adding pairs (new unknown z, equation z = 0) raises s and r together. So H_99 is undecidable at every shape (s, r, 99) with r ≥ r_0 and s − r ≥ s_0 − r_0 =: k_0, in particular in the regime k ≥ 3n of Theorem 2(a). The same holds for every n ≥ 99 (unused products z·z = z' with z = z' = 0).

Corrected (audit 2026-12-07): the qualitative statement needs no conditional input. Jones's universal equation (or any DPRM universal polynomial) gives a universal family U(a, x) = 0. Skolem's reduction rewrites it as a system with one product per multiplication: auxiliary unknowns, linear equations, and products of the form z = x·y. The right-hand side a enters a linear equation. This yields an unconditional universal H_{n_1} family for some explicit, but large, n_1. The padding argument above then makes H_n undecidable at every shape (s, r, n) with n ≥ n_1, r ≥ r_0 and k ≥ k_0. Sun's system (arXiv 2609.01594, an unrefereed preprint) is needed only for the specific value 99. That value is this project's count from Sun's 47-unknown quadratic system; Sun does not state it, and another project package derives 107. So "conditional on Sun" should read "unconditional for some n_1; n_1 = 99 by the project's count from Sun's preprint".

**Middle band.** For n < k < 3n, neither argument applies. For k = n + 1 the generic instance cuts out an affine curve (a complete intersection of n product quadrics restricted to a k-dimensional affine space); deciding its integer points is effective Siegel for such curves, open in general. We do not claim generic decidability there (Conjecture B).

## 3. The undecidability locus

Let P ⊆ Z^N be a problem on the integer points of A^N_Q. Call a Zariski-closed Z ⊆ A^N (defined over Q) *sufficient* if P is decidable on Z^N \ Z (with membership in Z tested by evaluating fixed defining equations).

**Theorem 3.** (i) There is a unique smallest sufficient closed set UL(P). (ii) UL(P) = ∅ iff P is decidable. (iii) If UL(P) ≠ A^N then P is generically decidable with O(1/H) exceptions in height boxes. (iv) If Y is irreducible closed and P restricted to Y(Z) \ Y′ is undecidable for every proper closed Y′ ⊊ Y, then Y ⊆ UL(P). In particular every line ℓ with P undecidable on ℓ(Z) lies in UL(P).

*Proof.* (i) If Z_1, Z_2 are sufficient, so is Z_1 ∩ Z_2: test which of Z_1, Z_2 an instance avoids and use that algorithm. A* is sufficient. By Noetherianity the family of sufficient sets has a minimal element Z_0; for any sufficient Z, Z_0 ∩ Z is sufficient and ⊆ Z_0, so equals Z_0, i.e. Z_0 ⊆ Z. (ii), (iii): definitions and the Schwartz–Zippel count. (iv) Y ∩ UL is closed in Y; if it were proper, P would be decidable on Y(Z) \ (Y ∩ UL). For a line, proper closed subsets are finite and finite modifications do not change decidability. ∎

**Theorem 4.** Let P = H10 on V_{n,d}, d ≥ 2, and assume P undecidable. Then:
(a) UL is a cone: c·UL ⊆ UL for all c ∈ C.
(b) UL is invariant under f(x) ↦ f(gx + v) for all g ∈ SL_n^±(C) (det g = ±1) and v ∈ C^n.
(c) If g ∈ V_{n,d}(Z) has undecidable value set { a : ∃x g(x) = a }, then the line { g − a } ⊆ UL; and if g depends essentially on exactly m of the variables (after an integral unimodular change of variables), then dim UL ≥ m + 2.
(d) Under the hypotheses of Theorem 1, UL ⊆ E = {Disc F_d = 0} ∪ E_2 ∪ (the closed set added for geometric irreducibility).

*Proof.* (a) For c ∈ Z \ {0} the map f ↦ cf preserves solvability. If Z is sufficient, then so is c^{−1}Z := { f : cf ∈ Z } (decide f via cf). By minimality UL ⊆ c^{−1}UL, i.e. c·UL ⊆ UL for all nonzero integers c. For u ∈ UL the set { t : tu ∈ UL } is closed in A¹ and contains Z \ {0}, hence is all of A¹.
(b) For γ in the integral affine group G(Z) = GL_n(Z) ⋉ Z^n, substitution is a linear automorphism of A^N preserving Z^N and solvability; so γ(UL) is sufficient and γ(UL) ⊇ UL; applying γ^{−1}, γ(UL) = UL. The set { γ ∈ G(C) : γ(UL) ⊆ UL } is Zariski-closed and contains G(Z), whose Zariski closure is SL_n^± ⋉ G_a^n (Borel density for SL_n(Z); Z^n is dense in C^n).
(c) The value problem along the line is undecidable, so Theorem 3(iv) applies. By (a), (b), UL contains V = { c·(g(x+t) − a) : c, a ∈ C, t ∈ C^n }. Its tangent space at g contains 1, ∂_1 g, …, ∂_n g and g. Suppose Σ v_i ∂_i g = κ (constant) with v ≠ 0; the space of such (v, κ) is defined over Q, so v can be taken primitive integral, and after a unimodular change of variables v = e_1, so g = κ x_1 + h(x_2..x_n). If κ ≠ 0 the value set is κZ + h(Z^{n−1}), a union of residue classes mod κ, decidable — excluded. If κ = 0, x_1 is inessential. Hence in m essential variables, 1, ∂_1 g, …, ∂_m g are linearly independent, and g is not in their span (degree ≥ 2 while the ∂_i g and 1 have lower degree, using d ≥ 2 and g of degree ≥ 2 — a polynomial of degree ≤ 1 has decidable value set). So dim V ≥ m + 2.
(d) Theorem 1 shows E is sufficient. ∎

**Proposition 5.** Finite sets of instances are decidable, so an irreducible family carrying undecidability has dimension ≥ 1. Dimension 1 is attained: for H10(Z) by the constant-term lines { g − a } (Theorem 5 of the package EncodingSpectraOfUndecidableProblems, or any polynomial with undecidable value set); for H_n by right-hand-side lines (cond. Sun); for degree sets by the one-parameter family d at one fixed pair (M, N). ∎

## 4. Conjectures

**Conjecture A.** For n > (d−1)2^d: UL(n, d) ⊆ { f : dim Sing(F_d) ≥ n − (d−1)2^d }.
Evidence: off the right side, Birch applies whenever F_d has a nonsingular real zero or is definite; the only uncovered case is F_d semidefinite with real zeros (all singular) and small singular locus, where J = 0 and the count is of lower order. Falsifiable by an undecidable family inside that semidefinite region.

**Conjecture B.** For every n and every shape, H_n is generically decidable in height boxes.

Corrected (audit 2026-12-07): the companion package ProductSystemsFixedShapeBand proves generic decidability for k ≥ 2n + 1 (integral Hasse principle via fibration and Ekedahl's sieve) and for k = n + 1 (Runge). Conjecture B therefore remains open only for n + 2 ≤ k ≤ 2n. For n = 2 that is k = 4, which is covered only if H_2 is decidable, and that rests on an unaudited project argument.
Evidence: Theorem 2 covers k ≤ n and k ≥ 3n; in the band, product quadrics have rank ≤ 2 and the generic instance is a complete intersection to which circle-method results for systems of split quadrics may apply when k is close to 3n. It would fail if some middle-band shape had UL = A^N.

## 5. Weakest steps

1. The quoted inhomogeneous Birch theorem: we rely on the statement that the hypothesis is on the top form only and that σ_p > 0 follows from a nonsingular p-adic zero. We did not re-derive it.
2. The explicit constants in the Lang–Weil/Deligne step and in the p-adic decision procedure are not written out; only their existence and computability are used.
3. The Zariski closure of GL_n(Z) ⋉ Z^n is used only to state (b) over C; (c) needs only translations and scalings, where density is elementary.
