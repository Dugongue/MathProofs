# Proofs

Setting: K a number field, A = E_1 × ⋯ × E_g with each E_i given by a Weierstrass equation over K, P = (P_1, …, P_g) ∈ A(K), and V ⊆ A closed over K, given by equations. Fix the symmetric ample divisor D = Σ_i pr_i^*(O_{E_i}) and let ĥ be its canonical height: ĥ(Q) = Σ_i ĥ_{E_i}(Q_i). It is a positive semidefinite quadratic form on A(K̄) ⊗ ℝ, vanishing exactly on torsion. ĥ(x + my) = ĥ(x) + 2m⟨x, y⟩ + m²ĥ(y). For E_i we normalise ĥ_{E_i} so that |h(x(Q)) − 2ĥ_{E_i}(Q)| ≤ c_i with c_i explicit (Silverman's bounds on the difference between naive and canonical heights; cited by name, not opened). Canonical heights and pairings are computable to any precision (Silverman's algorithm; cited by name).

Throughout, H = Zariski closure of ℤP, B = H°, N = [H : B]. So NP ∈ B(K), and ℤ·NP is Zariski dense in B.

## Lemma 0 (computability of B, N, R_V)

*Claim.* From (A, P, V) one can compute equations for B, the integer N, and R_V = {r mod N : rP + B ⊆ V}.

*Proof.* Group the factors into K̄-isogeny classes. For each class choose a representative E and compute bases of Hom(E_i, E) for the E_i in the class. These groups are free of rank 1, 2 or 4 and are computable: isogenies between elliptic curves are computable from modular polynomials, with the degree bounded by the Masser–Wüstholz isogeny estimate (cited by name). Let K' be a finite extension over which all these homomorphisms are defined.

For each class, consider the relation module M_E = {(φ_i) ∈ ∏ Hom(E_i, E) : Σ φ_i(P_i) ∈ E(K̄)_tors}. This is a subgroup of a free ℤ-module of finite rank, and it is computable:
- membership is decidable, because torsion points of E(K') are computable;
- the rank of M_E equals (number of generators) minus the rank of the Néron–Tate Gram matrix of the points φ_{i,k}(P_i), where φ_{i,k} runs over the basis elements. Run the following in parallel: enumerate elements of M_E, and certify nonvanishing of minors of the Gram matrix by interval arithmetic. This terminates as soon as the found relations have rank equal to (number of generators) − (largest certified nonzero minor size);
- the saturation is a finite check. An element of (M_E^{found} ⊗ ℚ) ∩ ℤ^{…} modulo M_E^{found} lies in a finite group, and each candidate is tested for membership.

Abelian subvarieties of A are intersections of identity components of kernels of homomorphisms A → E, taken over the class representatives (Poincaré reducibility for products of elliptic curves). The smallest abelian subvariety containing a multiple of P is therefore B = (⋂_E ⋂_{(φ_i) ∈ M_E} ker(Σ_i φ_i ∘ pr_i))°. Its equations are computable by elimination.

N is the least positive integer with NP ∈ B. Membership is decidable, and N is bounded by the exponent of the finite group H/B, which divides the number of components of ⋂ ker(…). That number is computable. Finally, rP + B ⊆ V is an algebraic containment between explicitly given varieties, decidable by Gröbner bases. ∎

## Theorem 1 (structure)

*Claim.* Z(P, V) = {n : n mod N ∈ R_V} ∪ F with F finite.

*Proof.* If P is torsion, Z(P, V) is a finite union of residue classes, B = 0 and the claim is immediate. Otherwise, by Faltings' theorem (Mordell–Lang for abelian varieties), V(K) ∩ ℤP is a finite union of cosets γ + Γ' with Γ' a subgroup of ℤP. Such a subgroup is 0 or ℤbP. So Z(P, V) is a finite union of residue classes a + bℤ and singletons.

Let a + bℤ ⊆ Z(P, V) with b ≥ 1. Then aP + ℤbP ⊆ V, so the Zariski closure aP + H_b ⊆ V, where H_b is the Zariski closure of ℤbP. H_b has finite index in H, so H_b° = B, and aP + B ⊆ V, so a mod N ∈ R_V. Every n ≡ a (mod N) satisfies nP ∈ aP + ℤNP ⊆ aP + B ⊆ V.

Conversely, if r ∈ R_V and n ≡ r (mod N), then nP ∈ rP + B ⊆ V.

So the union of the infinite progressions in Z(P, V) is exactly {n : n mod N ∈ R_V}. The remainder F is finite. Each class mod N meets ℕ in an infinite set, so Z⁺(P, V) is infinite iff R_V ≠ ∅, which is decidable by Lemma 0.

Turing-equivalences. ESk-Loc computes the others trivially. Conversely, given an oracle for ESk, compute F as follows. Enumerate n = 0, ±1, ±2, … and record zeros outside the AP part. After each new zero n_0 is found, ask the oracle whether the instance shifted past the current extremes still has a zero outside R_V. The shifted instances are ESk instances for (P, V − mP) and (−P, V − mP), and the AP part can be removed by intersecting V with the complement classes: replace P by NP and V by V − rP for each r ∉ R_V. This loop stops after |F| + 1 queries. ∎

## Theorem 2 (unconditional decidable classes)

(b) Assume (rP + B) ∩ V is finite for every r ∉ R_V. These finitely many algebraic points Q_{r,1}, …, Q_{r,k_r} are computable by elimination. For n = r + Nm we need m·NP = Q − rP for some Q among them. Taking heights:

  m²ĥ(NP) + 2m⟨rP, NP⟩ + ĥ(rP) = ĥ(Q),

with ĥ(NP) > 0. This bounds |m| explicitly; each candidate is then tested exactly. If P is torsion everything is finite. The residues r ∈ R_V contribute full classes.

(a) If δ(P) ≤ 1, then for r ∉ R_V the variety (rP + B) ∩ V is a proper closed subset of the irreducible curve rP + B (or of a point), hence finite. Apply (b).

(c) Height dominance. Let F = Σ_{j=0}^{d} c_j(X_2, …, X_g) X_1^j with c_d = 1, vanishing on x(V), where x : A ⇢ 𝔸^g is the coordinatewise x-coordinate. Let d_i = deg_{X_i}F and suppose δ := ĥ(P_1) − Σ_{i≥2} d_i ĥ(P_i) > 0. Then P_1 is non-torsion. Let n ∈ Z(P, V) with nP_i ≠ O for all i (the n with some nP_i = O form a finite union of classes or a finite set, handled separately). Put y_i = x(nP_i) and α = y_1. Then α is a root of the monic polynomial Σ_j c_j(y_2, …, y_g)T^j.

Height of a root. If α is a root of a_0 + ⋯ + a_e T^e with a_e ≠ 0, then at each place w, max(1, |α|_w) ≤ 2^{ε_w} max_j |a_j|_w / |a_e|_w, where ε_w = 1 if w is archimedean and 0 otherwise. This is Cauchy's bound and its ultrametric version. Summing with the local degrees and using the product formula for a_e:

  h(α) ≤ h([a_0 : ⋯ : a_e]) + log 2.

Height of the coefficients. Each c_j(y) is a sum of at most M monomials (M = number of monomials of F) with |·|_w ≤ |F|_w ∏_{i≥2} max(1, |y_i|_w)^{d_i}. So

  h([c_0(y) : ⋯ : c_d(y)]) ≤ h(F) + log M + Σ_{i≥2} d_i h(y_i),

where h(F) is the height of the coefficient vector of F. Since c_d = 1, the projective height here bounds the affine one.

Combining with |h(x(Q)) − 2ĥ(Q)| ≤ c_i:

  2n²ĥ(P_1) − c_1 ≤ h(F) + log M + log 2 + Σ_{i≥2} d_i(2n²ĥ(P_i) + c_i),

so n² ≤ C/(2δ) with C = h(F) + log M + log 2 + c_1 + Σ d_i c_i. Every zero lies in an explicit finite range; test each exactly.

Remark (non-monic F). If c_d is not constant, the same argument shows that n with c_e(y) ≠ 0 for some e ≥ 1 (with the leading nonzero coefficient used) satisfy the bound. The remaining n satisfy c_j(y_2, …, y_g) = 0 for all j ≥ 1, an instance on E_2 × ⋯ × E_g. So Z(P, V) ⊆ [−n_0, n_0] ∪ Z(P', V'') with explicit n_0. ∎

## Theorem 3 (effective count)

Choose a place v of K above an odd prime p, unramified in K, at which A has good reduction and which lies outside the denominators of P and of the equations of V. Let k_v be the residue field, A_1 the kernel of reduction, and M = N·|A(k_v)|. Then MP ∈ A_1(K_v) ∩ B. Since v is unramified and p is odd, the formal logarithm log_v : A_1(K_v) → (pO_v)^g and the exponential are inverse isomorphisms (standard formal-group facts). Let λ = log_v(MP) ∈ Lie(B) ⊗ K_v.

Fix r ∉ R_V mod M; residues r ∈ R_V are AP classes. If rP̃ ∉ Ṽ, no n ≡ r (mod M) is a zero. Otherwise choose local equations f_1, …, f_s of V near the point rP̃, regular on the residue disc. Then g_{r,j}(x) = f_j(rP + exp_v(xλ)) is a power series in x whose coefficients tend to 0 (the coefficient of x^k has valuation ≥ k − (k−1)/(p−1) − const). So g_{r,j} lies in the Tate algebra and is analytic on ℤ_p.

Not all g_{r,j} vanish identically: otherwise (r + Mℤ)P ⊆ V, contradicting r ∉ R_V by Theorem 1. Which ones vanish identically is decidable: g_{r,j} ≡ 0 iff f_j vanishes on the Zariski closure of (r + Mℤ)P, which is rP + B up to the finite component bookkeeping, an algebraic test. Pick j with g_{r,j} ≢ 0 and let S_r be its Strassmann index, the largest k with |a_k| = max_i |a_i|.

S_r is computable without testing any coefficient for zero. Since g ≢ 0, approximate the coefficients until some a_{k_0} is certified nonzero. The tail decay gives an explicit K with |a_k| < |a_{k_0}| for k > K. For k ≤ K, decide |a_k| = max or |a_k| < max: equality is certified at a finite precision, and strict inequality too once the precision exceeds the valuation of the maximum. Every integer zero n = r + Mx of V gives a zero x ∈ ℤ ⊆ ℤ_p of g_{r,j}. So |F| ≤ Σ_r S_r.

Limit computability: enumerate F by search; the guess "F = found so far" changes at most Σ_r S_r times. ∎

## Theorem 4 (conditional decidability)

**(i) ESk_ℤ under CAML.** Search for n ∈ ℤ with nP ∈ V. In parallel, search for a finite set W of places v ∉ S with ⋂_{v∈W} U_v = ∅, where U_v = {ν ∈ ℤ̂ : νP̃ ∈ Ṽ(k_v)}. U_v depends only on ν mod m_v = ord(P̃ in A(k_v)), so emptiness of the intersection is a finite check modulo lcm(m_v).

If such W exists, then Z(P, V) = ∅, unconditionally, since integers lie in every U_v. If Z(P, V) = ∅, then CAML gives Ẑ_V = ⋂_v U_v = ∅. The U_v are closed in the compact space ℤ̂, so finitely many already have empty intersection. One of the two searches halts.

**(ii) ESk-Loc under CAML + PELI.** Compute B, N and R_V (Lemma 0). A *certificate* consists of:
- a place v as in Theorem 3;
- a modulus L with M | L;
- a finite list of integers n_1, …, n_t with n_iP ∈ V and n_i mod N ∉ R_V;
- for every class r mod L with r mod N ∉ R_V, one of the following:
  - (α) a finite set W of places with (r + Lℤ̂) ∩ ⋂_{w∈W} U_w = ∅;
  - (γ) a local equation f with g(x) = f((r + Lx)P) ≢ 0 and Strassmann index 0 on ℤ_p;
  - (β) some n_i with x_i := (n_i − r)/L ∈ ℤ_p (that is, n_i ≡ r modulo the p-part of L; n_i need not lie in the integer class), a local equation f with g(x) = f((r + Lx)P) ≢ 0, and an integer μ, such that:
    - (β1) the Taylor coefficients G_j of g at x_i = (n_i − r)/L vanish identically as algebraic forms for j < μ;
    - (β2) G_μ(λ_L) ≠ 0, certified p-adically;
    - (β3) the Strassmann index of g on ℤ_p equals μ.

*Taylor coefficients.* Let D_1, …, D_b be the invariant vector fields on B dual to a K-basis of Lie B. Since B is commutative, f(n_iP + exp_v(z)) = Σ_α (D^α f)(n_iP) z^α/α! for z in Lie B ⊗ K_v near 0. The values (D^α f)(n_iP) are algebraic numbers. With z = (x − x_i)λ_L, where λ_L = log_v(LP) = (L/M)λ, the coefficient of (x − x_i)^j is

  G_j(λ_L) = Σ_{|α|=j} (D^α f)(n_iP) λ_L^α/α!,

a homogeneous form of degree j in λ_L with algebraic coefficients. "G_j ≡ 0 as a form" is an exact algebraic check.

*Soundness (unconditional).* By (β1) and (β2), g has a zero of multiplicity exactly μ at x_i. By (β3) and Strassmann, g has at most μ zeros on ℤ_p, counted with multiplicity. So x_i is its only zero, and the class r + Lℤ contains no element of Z(P, V) other than n_i, and none at all if n_i ∉ r + Lℤ. (This is needed after refining L by prime-to-p factors: the subclasses of a p-adic ball around n_i share that ball.)
- In class (γ), g has no zeros on ℤ_p, so V has no zeros in the class.
- In class (α), no integer of the class lies in ⋂_{w∈W} U_w, and every zero of V does.
- AP classes are known.

So Z(P, V) = AP part ∪ {n_1, …, n_t}, and ESk is answered by inspection.

*Completeness (under CAML + PELI).* Fix r ∉ R_V mod M, a local equation f with g_r(x) = f((r + Mx)P) ≢ 0, and let y_1, …, y_s ∈ ℤ_p be its zeros. They are finitely many. By CAML and Theorem 1, Ẑ_V = cl(AP part) ∪ F, and cl(AP part) = ⋃_{ρ∈R_V}(ρ + Nℤ̂). Write ℤ̂ = ℤ_p × ℤ̂^{(p)}.

1. *y = y_k is not the parameter of an element of F* (y ∉ ℤ, or y ∈ ℤ but n = r + My ∉ Z(P, V)). Let K_y = {ν ∈ r + Mℤ̂ : ν_p = r + My}. If ν ∈ K_y ∩ Ẑ_V, then either ν ∈ F, so ν is an integer with p-component r + My, so ν = r + My ∈ F, which is excluded; or ν ∈ ρ + Nℤ̂ with ρ ∈ R_V, which forces r ≡ ρ (mod N) since N | M, also excluded. So K_y ∩ Ẑ_V = ∅.
   K_y = {pt} × (compact) is compact, and ℤ̂ ∖ Ẑ_V is open. By the tube lemma there is e with (r + M(y + p^eℤ_p)) × ℤ̂^{(p)}-part ⊆ ℤ̂ ∖ Ẑ_V. This set is compact and Ẑ_V = ⋂ U_w, so finitely many U_w already miss it.
   Splitting by the moduli m_w, this set is a finite union of classes r' + Lℤ̂ of type (α).
2. *y = y_k is the parameter of n_0 ∈ F.* By PELI applied to (B, MP), whose ℤ-span is dense in B, G_j(λ_L) = 0 iff G_j ≡ 0 as a form. So the multiplicity of g at x_0 is the first j with G_j ≢ 0, and (β1) and (β2) hold with that μ. On the class n_0 + Mp^eℤ, the rescaled function is x ↦ g_r(y_0 + p^e x) = Σ_{j≥μ} c_j p^{ej} x^j, where c_j are the Taylor coefficients of g_r at y_0. They are bounded, |c_j| ≤ ‖g_r‖ (re-expansion of a Tate series about a point of ℤ_p), and c_μ ≠ 0. For e large, |c_j| p^{−ej} < |c_μ| p^{−eμ} for all j > μ, so the Strassmann index of the rescaled function is exactly μ. That gives (β3) for the class n_0 + Mp^eℤ, with L-parametrisation x ↦ n_0 + Mp^e x and the same μ (homogeneity: λ_L is a nonzero multiple of λ).
3. *Points of ℤ_p away from the zeros.* Each has a ball on which |g_r| is constant and nonzero; the corresponding classes are of type (γ).

ℤ_p is compact, so finitely many balls from 1–3 cover it. Taking L to be the lcm of all moduli used and splitting accordingly (every type is stable under refinement of the class) gives a certificate. Enumerating certificates, the search halts. ∎

(iii) was shown in the soundness part. The hypotheses enter only through the existence of a certificate.

## Corollary 5 (endomorphism orbits)

Let φ ∈ End(A) and Γ = ℤ[φ]P, a finitely generated subgroup of A(K'). Faltings gives V ∩ Γ = finite union of cosets, and {n : φⁿ(P) ∈ V} is the preimage of this set under n ↦ φⁿ(P). For φ = [m], φⁿ(P) = mⁿP ∈ ℤP, so {n : mⁿP ∈ V} = {n : mⁿ ∈ Z(P, V)}. Membership of mⁿ in a residue class mod N is eventually periodic in n and computable. Membership in F is checked by finite search once F is known. So this set is computable from ESk-Loc. ∎

## Remarks on the hypotheses

- CAML, ⊇ direction: always true, since integers in Z(P, V) lie in every U_v and Ẑ_V is closed.
- CAML for V a point Q: if Q ∈ ν·P in ∏_v A(k_v) and the reduction map A(K) ⊗ ℤ̂ → ∏ A(k_v) is injective, then Q ⊗ 1 = ν(P ⊗ 1) in A(K) ⊗ ℤ̂. Comparing coordinates on a basis of the free part gives ν ∈ ℚ ∩ ℤ̂ = ℤ, and then Q = νP. (In any case, the point case of ESk is decidable unconditionally by Theorem 2(b).)
- PELI: when dim B = 1, a homogeneous form of degree j in one variable is cλ^j, and λ ≠ 0. For dim B = 2 it already implies transcendence of ratios of p-adic elliptic logarithms, which is open.
