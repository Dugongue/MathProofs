# Proofs

## 0. Setting and conventions

K is a number field and X/K is smooth and geometrically connected. (M, ∇) is a vector bundle with integrable connection on X. Spread out over R = O_K[1/N]: X_R smooth, M_R locally free, ∇ defined over R. For a maximal ideal 𝔭 of R with residue characteristic p, the p-curvature is ψ_𝔭(D) = ∇_D^p − ∇_{D^{[p]}}. It is an O-linear, p-linear map in the derivation D on X ⊗ R/𝔭. Changing the model changes ψ_𝔭 only at finitely many 𝔭.

* **H(M)**: ψ_𝔭 = 0 for all but finitely many 𝔭.
* **F(M)**: there is a finite étale Y → X_{K̄} on which M becomes trivial (has a basis of horizontal sections). Equivalently (Deligne's Riemann–Hilbert correspondence), M is regular singular and its monodromy representation ρ_M : π₁(X^an) → GL_n(ℂ) has finite image.
* **GK**: H(M) ⇒ F(M) for all such (X, M, ∇).

Two classical facts are used.
* (Katz) H(M) ⇒ M is regular singular with rational exponents.
* (Easy direction) F(M) ⇒ H(M). On Y the horizontal basis reduces to a horizontal basis modulo almost all 𝔭, so ψ = 0 on Y mod 𝔭. Since Y → X is étale, derivations lift and ψ_X pulls back to ψ_Y, so ψ = 0 on X mod 𝔭.

**Lemma 0 (étale pushforward).** Let h : W → V be finite étale (over R, with good reduction at 𝔭). Then ψ_{h_*M}(D) = h_*(ψ_M(h^*D)) for D a derivation on V mod 𝔭. In particular ψ_{h_*M} = 0 iff ψ_M = 0.

*Proof.* Since h is étale, T_W = h^*T_V, and a derivation D on V lifts uniquely to h^*D on W. Uniqueness of lifts gives (h^*D)^{[p]} = h^*(D^{[p]}). The connection on h_*M is (h_*∇)_D = ∇_{h^*D} on sections over h^{−1}(open). Hence ψ_{h_*M}(D) = ∇_{h^*D}^p − ∇_{(h^*D)^{[p]}} = ψ_M(h^*D). The vectors h^*D span T_W at every point, so ψ_M = 0 iff all ψ_M(h^*D) = 0. ∎

## 1. Hierarchy position (Row 1)

*ψ_𝔭 = 0 is decidable.* Cover X_R by finitely many affine opens with étale coordinates x_1, …, x_d. By p-linearity it suffices to check ψ_𝔭(∂_j) = 0 for each j. This is a finite polynomial computation over R/𝔭. So H(M) is ∃N ∀𝔭 ∤ N [decidable], which is Σ⁰₂.

*F(M) is Σ⁰₁.* Search over finite étale covers Y → X defined over number fields (given by equations, étaleness checkable) and over tuples of sections of M on Y. Accept when they are horizontal and form a basis, which is decidable. For curves, F(M) is decidable: by a cyclic vector, M is given by a linear operator over K(x), and Singer's algorithm decides whether such an operator has a full set of algebraic solutions.

Hence a GK instance ¬H ∨ F is Π⁰₂, and GK, a universal quantifier over finite data, is a Π⁰₂ sentence. ∎

## 2. Barrier (Row 2)

F ⊆ H holds. GK says H ⊆ F, so under GK we have H = F. On curves F is decidable, so H would be decidable. Hence a proof that {M : H(M)} is undecidable, let alone Σ⁰₂- or Σ¹₁-hard, refutes GK. This is Proposition 8 of AbelianGaloisTowersAndTheHierarchyOfInverseGaloisProblems in the present setting. Compiling a single instance into a Witt-vector or O(ℂ²) system produces an instance of the same truth value and the same difficulty. ∎

## 3. Reduction to ℙ¹ ∖ {0, 1, ∞} over ℚ (Row 3)

Write GK(𝒞) for GK restricted to a class 𝒞 of triples (X, M, ∇). Let U = ℙ¹ ∖ {0, 1, ∞}.

**Step A: from varieties to curves.** Assume GK for smooth curves over number fields. Let (X, M) satisfy H(M), with X of dimension ≥ 2. By Katz, M is regular singular. Embed X in projective space. By the Lefschetz theorem for fundamental groups of smooth quasi-projective varieties (Hamm–Lê; Goresky–MacPherson), there is a nonempty Zariski open set of complete-intersection curve sections C ⊂ X for which π₁(C^an) → π₁(X^an) is surjective. This open set has points over ℚ̄, so we may take C defined over a finite extension K′ of K. Restriction preserves the hypothesis: ψ_{M|C} is the restriction of ψ_M to tangent vectors of C, and the primes of K′ over almost all primes of K are almost all primes of K′. So H(M|_C) holds, and GK for curves gives F(M|_C). Then ρ_M has the same image as ρ_{M|C}, which is finite. Since M is regular singular, F(M) follows by Deligne's Riemann–Hilbert correspondence.

**Step B: from curves to U over number fields.** Let C be a smooth curve over K with H(M). Let C̄ be its smooth compactification and Σ = C̄ ∖ C.
1. By Belyi there is f : C̄ → ℙ¹, defined over a number field, that is unramified outside f^{−1}{0, 1, ∞}. Let Σ′ = {0, 1, ∞} ∪ f(Σ), a finite subset of ℙ¹(ℚ̄).
2. By Belyi's theorem for ℙ¹ (the first step of Belyi's proof), there is g : ℙ¹ → ℙ¹, defined over ℚ, with g(Σ′) ⊂ {0, 1, ∞}, unramified outside g^{−1}{0, 1, ∞}. Put V′ = ℙ¹ ∖ g^{−1}{0, 1, ∞} ⊂ ℙ¹ ∖ Σ′. Then g : V′ → U is finite étale.
3. Put W = f^{−1}(V′). It is contained in C, because f(Σ) ⊂ Σ′ is disjoint from V′. It is dense open in C, and f : W → V′ is finite étale, since f is unramified outside f^{−1}{0, 1, ∞} ⊂ f^{−1}(Σ′).
So h = g ∘ f : W → U_{K″} is finite étale, with W ⊂ C dense open, everything defined over a number field K″ ⊃ K.

*Restriction to W.* H(M) ⇒ H(M|_W). Conversely, if F(M|_W) holds, then ρ_{M|W} has finite image. Since π₁(W^an) → π₁(C^an) is surjective (W is the complement of finitely many points), ρ_M has the same finite image. M is regular singular by Katz, so F(M) holds by Deligne.

*Pushforward along h.* By Lemma 0 (at the almost all primes where h has étale good reduction), H(M|_W) ⇒ H(h_*M). Conversely, suppose F(h_*M) holds, with trivialising cover Z → U_{K̄}. Since h is finite étale, W ×_U W contains the diagonal as an open and closed component. Hence the unit M|_W → h^*h_*M is split by a horizontal projector P. Pull back to Z′ = Z ×_U W → W, on which h^*h_*M is trivial with horizontal basis e_1, …, e_m. The sections P(e_i) are horizontal and span M|_{Z′}. So M|_W is trivialised on a finite étale cover of W. (Shrink Z′ to a connected component.)

**Step C: from U over K″ to U over ℚ.** Let γ : U_{K″} → U_ℚ be the base-change map. It is finite étale of degree [K″ : ℚ], and γ_*M is a bundle with connection on U_ℚ. For p unramified in K″, K″ ⊗ 𝔽_p = ∏_{𝔭 | p} O/𝔭, and ψ_p(γ_*M) = ⊕_{𝔭 | p} ψ_𝔭(M). So H(M) (almost all 𝔭) ⇔ H(γ_*M) (almost all p). Over K̄, γ_*M ⊗ K̄ = ⊕_{σ : K″ → K̄} M^σ, so F(γ_*M) implies F of each summand, in particular F(M).

Combining A, B and C: GK(U_ℚ) implies GK for all smooth varieties over number fields. The converse is trivial.

**Step D: operators.** Given (M, ∇) on U_ℚ, a cyclic vector exists over ℚ(x), so on a dense open U′ ⊂ U, M ≅ D/DL for an operator L ∈ ℚ(x)[d/dx] with companion connection. Both H and F are insensitive to shrinking U (as in Step B), so GK(U_ℚ) ⇔ GK for all L ∈ ℚ(x)[d/dx]. ∎

## 4. Rank one in genus zero (Row 4)

**Lemma 4.1.** Let ∇ = d + ω on 𝒪 over an open U ⊂ ℙ¹_L (L a number field), with ω = Σ_i a_i dx/(x − x_i) regular singular, the x_i finite and distinct. For primes 𝔓 of L at which all a_i, x_i are integral, the x_i are distinct mod 𝔓, and p = char ≥ 3:

ψ_𝔓(∂) ≡ Σ_i (a_i^p − a_i) (x − x_i)^{−p} mod 𝔓.

In particular ψ_𝔓 = 0 iff a_i^p ≡ a_i mod 𝔓 for every i.

*Proof.* In rank one with ∇_∂ = ∂ + g, characteristic p gives (∂ + g)^p = ∂^p + g^p + ∂^{p−1}(g) (Jacobson's formula in the commutative case). Since ∂^p acts as the derivation ∂^{[p]} = 0 on 𝔽_q[x], ψ(∂) = g^p + ∂^{p−1}(g). With g = Σ a_i/(x − x_i): g^p = Σ a_i^p (x − x_i)^{−p}, because the p-th power map is additive. Also ∂^{p−1}(x − x_i)^{−1} = (−1)^{p−1}(p−1)! (x − x_i)^{−p} ≡ −(x − x_i)^{−p} by Wilson. The functions (x − x_i)^{−p} with distinct x_i mod 𝔓 are linearly independent over the residue field. ∎

A pole at ∞ is handled by a Möbius change of coordinate.

**Lemma 4.2 (irregular rank one).** If ω has a pole of order m ≥ 2 at some point, then ψ_𝔓 ≠ 0 for almost all 𝔓.

*Proof.* Let t be a local coordinate at the point (after a finite extension) and g = c t^{−m} + (higher terms), c ≠ 0. Mod 𝔓 with c a 𝔓-unit, g^p has a pole of exact order pm, while ∂^{p−1}(g) has pole order ≤ m + p − 1 < pm (since (p−1)(m−1) > 0). So ψ(∂_t) has a pole of order pm. ∎

**Proposition 4a (density one over K ≠ ℚ fails).** Let K = ℚ(i) and ∇ = d − i dx/x on 𝒪 over 𝔾_m. For every prime 𝔭 of K of degree one (p ≡ 1 mod 4), i mod 𝔭 lies in 𝔽_p, so (−i)^p ≡ −i and ψ_𝔭 = 0 by Lemma 4.1. Degree-one primes have Dirichlet density 1 among primes of K. The solution x^{i} has monodromy multiplier e^{2πi·i} = e^{−2π}, of infinite order, so F fails. Pushed forward to ℚ (Step C), this gives a rank-two connection on 𝔾_{m,ℚ} with ψ_p = 0 exactly for p ≡ 1 mod 4 (for inert p, i^p = −i ≢ i), a set of density 1/2. ∎

**Proposition 4b (density one over ℚ suffices in rank one, genus zero).** Let ∇ = d + ω be a rank-one connection on an open U ⊂ ℙ¹_ℚ, and suppose ψ_p = 0 for a set P of rational primes of Dirichlet density 1. Then F(∇) holds.

*Proof.* By Lemma 4.2, ω is regular singular at every point. A rational 1-form with only simple poles on ℙ¹ is Σ a_i dx/(x − x_i) (after moving ∞ into U, or including ∞ as a pole by a coordinate change). Let L be the Galois closure of the field generated by the a_i and x_i, with G = Gal(L/ℚ). Over ℚ, ψ_p = 0 means ψ_𝔓 = 0 for every 𝔓 | p of L. Fix σ ∈ G with conjugacy class C. By Chebotarev, the primes with Frobenius class C have Dirichlet density |C|/|G| > 0. Since P has density 1, infinitely many p ∈ P are unramified in L with Frobenius class C. For such p choose 𝔓 | p with Frob_𝔓 = σ. Then a_i^p ≡ σ(a_i) mod 𝔓, and Lemma 4.1 gives σ(a_i) ≡ a_i mod 𝔓. Infinitely many primes 𝔓 divide σ(a_i) − a_i, so σ(a_i) = a_i. Since σ was arbitrary, a_i ∈ ℚ. Then the horizontal sections Π (x − x_i)^{−a_i} are algebraic, the connection is regular singular with finite monodromy, and F holds. ∎

## 5. The Witt-vector test (Row 5)

Let L = x(1 − x)∂² + (1 − 2x)∂ − 1/4 (Legendre / Picard–Fuchs). With θ = x∂, xL = θ² − x(θ + 1/2)², and the holomorphic solution at 0 is F(x) = Σ binom(2n,n)² (x/16)ⁿ. Hence F(16x) = Σ binom(2n,n)² xⁿ ∈ 1 + xℤ[[x]].

*Witt side.* The big Witt vectors of ℤ are identified with 1 + xℤ[[x]] (as sets, via (a_n) ↦ Π(1 − a_n xⁿ)^{−1}). By Dwork's lemma, a series f ∈ 1 + xℚ_p[[x]] lies in 1 + xℤ_p[[x]] iff f(x^p)/f(x)^p ∈ 1 + p x ℤ_p[[x]]. So F(16x) satisfies Dwork's congruences at every prime: it is "Witt-integral everywhere".

*p-curvature side.* Write the companion system in the basis (y, θy): θ Y = A(x) Y with A(x) ∈ M₂(ℤ[1/2][x, 1/(1−x)]) and A(0) = N = [[0, 1], [0, 0]] (exponents 0, 0 at x = 0). Since θ^{[p]} = θ in characteristic p (θ^p xⁿ = n^p xⁿ = n xⁿ), ψ_p(θ) = ∇_θ^p − ∇_θ. Now ∇_θ preserves x·M, and on the fibre M/xM it acts by A(0) = N. So ψ_p(θ) mod x = N^p − N = −N ≠ 0 for every odd p. Since ψ_p(θ) = x^p ψ_p(∂) by p-linearity, ψ_p ≠ 0 for all odd p. ∎

Consequences.
* Integrality of a full solution in W(ℤ) at every prime does not force ψ_p = 0 for even one prime p > 2.
* The Legendre connection is a Gauss–Manin connection. It carries a Frobenius structure at every good prime (Dwork's Frobenius for the Legendre family, equivalently crystalline Frobenius), and its monodromy is infinite (the unipotent N). A Frobenius structure forces nilpotent, not vanishing, p-curvature (Katz). So any criterion phrased purely through Frobenius lifts or Witt-vector integrality is compatible with infinite monodromy, and cannot imply the conclusion of GK. This is the precise sense in which the Witt-vector hook detects nilpotence rather than vanishing.

## 6. Sanity test

The reductions of §3 are equivalences, built from operations (restriction to dense opens, finite étale pushforward, base change) that preserve both H and F. They make no claim about GK itself. Proposition 4b uses only Chebotarev and the explicit Lemma 4.1. Run over a field K ≠ ℚ with primes of K, the same argument would need Frobenius classes of degree-one primes of K, which lie only in the trivial subgroup of Gal(L/K). That is exactly where Proposition 4a breaks it, consistent with the known need for "almost all" in GK.
