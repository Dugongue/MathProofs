# Proofs — ShafarevichSetsOfCurvesCountsAndListingComplexity

Given the 41 announced statements (Alpöge, Dec 2026; proofs not public), statements 18 (`EffectiveShafarevich.lean`), 34 (`ClassGroupsAndFields.lean`) and, in §6, 16 (`EffectiveMordellSharp.lean`, `AllDegrees.Siegel`). Everything else is unconditional.

Definitional note. The Lean files define genus through Kähler differentials on a hand-built `SmoothCurve` structure, and good reduction through a smooth proper model over the valuation subring. We use the standard notions. They agree with these definitions for smooth projective geometrically integral curves over number fields. This check is a reading of the definitions, not proved here.

## 0. Counting elements of bounded height

**Lemma 0.** Let K be a number field of degree d and B ≥ 0. Then #{x ∈ K : h(x) ≤ B} ≤ d²·2^{(d+1)(d+2)}·e^{d(d+1)B}, where h is the absolute logarithmic Weil height.

*Proof.* Let x ∈ K have degree e (so e | d), and let P ∈ Z[X] be its primitive minimal polynomial. The Mahler measure satisfies M(P) = e^{e·h(x)} ≤ e^{eB}, and every coefficient satisfies |a_j| ≤ C(e, j)·M(P) ≤ 2^e e^{eB}. There are at most (2·2^e e^{eB} + 1)^{e+1} ≤ (2^{e+2} e^{eB})^{e+1} such integer polynomials, and each has at most e roots. Summing over e ≤ d, and using that the term with e = d is the largest, gives at most d·d·(2^{d+2} e^{dB})^{d+1}. ∎

## 1. The polynomial upper bound (given 18)

Statement 18 says: for every number field F, every finite set S of primes of O_F and every smooth projective geometrically integral curve C/F of genus g ≥ 2 with good reduction outside S, there are generators z = (z₁, z₂) of the function field F(C) and an irreducible G ∈ F[x, y] with G(z) = 0, total degree ≤ 8g − 8 and Σ_m h(coeff_m G) ≤ ack(28, g + d + 5)·cs(F, S).

**Theorem 1.** #Sh_K(g, S) ≤ (2d²·2^{(d+1)(d+2)})^M · exp(M d(d+1) A cs(K, S)), with M = (8g−7)(4g−3) and A = ack(28, g + d + 5).

*Proof.* (i) G determines C. The kernel of F[x, y] → F(C), (x, y) ↦ z, is a prime ideal containing the irreducible G. Since F(C) has transcendence degree 1, the kernel has height 1, so it equals (G). Hence F(C) ≅ Frac(F[x, y]/(G)), and C is the unique smooth projective model of this field. So the map C ↦ G is injective once one G is chosen for each class.

(ii) Count of G. Each coefficient c of G satisfies h(c) ≤ B := A·cs, because heights are ≥ 0 and their sum is ≤ B. A polynomial of total degree ≤ 8g−8 has M = (8g−7)(8g−6)/2 = (8g−7)(4g−3) coefficient slots. Each slot holds 0 or an element of height ≤ B. By Lemma 0 there are at most d²·2^{(d+1)(d+2)}e^{d(d+1)B} + 1 ≤ 2d²·2^{(d+1)(d+2)}e^{d(d+1)B} choices per slot. Raising to the power M gives the bound. ∎

Over Q: d = 1, cs = 1 + log N_S, and each slot has at most 2·2⁶·e^{2B} = 128 e^{2B} choices. So #Sh_Q(g, S) ≤ 128^M e^{2MA}·N_S^{2MA} with A = ack(28, g + 6).

**Remark 1.1 (non-elementary in g).** The exponent 2M·ack(28, g+6) dominates ack(28, ·), and ack(28, ·) is not elementary: it lies in the Grzegorczyk class E^{28} but not in E^{27}, while the elementary functions are E^3. For fixed g it is a constant. This is the only place where the Ackermann constant of statement 18 enters.

## 2. The twist lower bound (unconditional)

Let n = 2g+1, g ≥ 2. For λ ∈ Q^× let C_λ be the smooth projective genus-g hyperelliptic curve y² = x^n − λ.

**Lemma 2.1 (good reduction).** If p is odd, p ∤ n and v_p(λ) = 0, then C_λ has good reduction at p.

*Proof.* Take the usual two-chart model over Z_(p): y² = x^n − λ, glued along x = 1/z, y = w/z^{g+1} to w² = z(1 − λz^n). Mod p, x^n − λ̄ is separable (p ∤ n, λ̄ ≠ 0) and p ≠ 2, so the first chart is smooth. In the second chart, ∂/∂z of z(1 − λz^n) equals 1 at z = 0, so the point at infinity is smooth too. The glued scheme is proper and smooth over Z_(p). ∎

**Lemma 2.2 (twists).** Let α^{2n} = λ. Then φ(x, y) = (x/α², y/α^n) is an isomorphism C_λ → C_1 over Q(α). The associated cocycle is ξ_σ = φ^σ∘φ^{−1} = a(ζ_σ), where ζ_σ = α/σ(α) ∈ μ_{2n} and a(ζ)(x, y) = (ζ²x, ζ^n y). The map a : μ_{2n} → Aut(C̄_1) is Galois-equivariant and injective, since ζ² = 1 and ζ^n = 1 with n odd force ζ = 1.

*Proof.* (y/α^n)² = (x^n − λ)/λ = (x/α²)^n − 1, so φ is an isomorphism. The cocycle is a direct computation, and the class of ζ_σ is the Kummer class of λ in H¹(G_Q, μ_{2n}) = Q^×/Q^{×2n}. ∎

**Lemma 2.3 (fibres).** Let B ⊂ A be finite G-groups and ι : H¹(G, B) → H¹(G, A). Each fibre of ι has at most |A| elements.

*Proof.* Fix a cocycle b. If [b'] lies in the fibre of ι[b], then b'_σ = a^{−1} b_σ σ(a) for some a ∈ A. Given b, the cocycle b' is determined by a. Choosing one representative per class, distinct classes need distinct a. ∎

**Theorem 2.** Let S contain 2 and every prime dividing 2g+1, with s = |S|. Then #Sh_Q(g, S) ≥ 2(4g+2)^s/(84(g−1)).

*Proof.* Z_S^× = {±1} × ∏_{p∈S} p^Z. An element ±∏ p^{e_p} is a 2n-th power in Q only if the sign is + and every e_p ≡ 0 mod 2n. So Z_S^×/(Z_S^×)^{2n}, of order 2(2n)^s, injects into Q^×/Q^{×2n} = H¹(G_Q, μ_{2n}). For λ ∈ Z_S^×, Lemma 2.1 shows C_λ ∈ Sh_Q(g, S). Twists of C_1 correspond bijectively to H¹(G_Q, Aut(C̄_1)) (Serre, Galois cohomology III §1), and C_λ is the twist by a_*(class of λ) (Lemma 2.2). By Lemma 2.3 and Hurwitz's bound |Aut(C̄_1)| ≤ 84(g−1), at least 2(2n)^s/(84(g−1)) of the C_λ are pairwise non-isomorphic over Q. ∎

*Asymptotics.* For S = {p ≤ y} we have log N_S = θ(y) ~ y and s = π(y) ~ log N_S/log log N_S. So (4g+2)^s = N_S^{(log(4g+2)+o(1))/log log N_S}.

## 3. The hyperelliptic count (given 34)

Statement 34 (`UnramifiedOutsideWith`, with the fiveExponentials or towerConst constant): for every D, every k and every m > 0, the number of number fields of degree D whose ramified primes all divide m is at most C(D, k)·m^{1/(k+1)}.

Let 2 ∈ S, and let C/Q be hyperelliptic of genus g with good reduction outside S. Let ι be the hyperelliptic involution, which is defined over Q, and let W ⊂ C(Q̄) be its 2g+2 fixed points.

**Lemma 3.1.** Let p ∉ S, so p is odd. Then the inertia group I_p fixes W pointwise. For every prime 𝔓 above p in M₀ = Q(W), the images of the points of W on the quotient conic have pairwise distinct reductions.

*Proof (standard).* Let 𝒞/Z_(p) be the smooth proper model. It is the minimal regular model, so ι extends to 𝒞. The fixed-point scheme of an involution of order prime to p on a smooth relative curve is finite étale over the base: fixed points of tame automorphisms are smooth, and the degree 2g+2 is locally constant. Hence the points of W are defined over an unramified extension of Q_p and reduce to 2g+2 distinct points. The quotient 𝒞/ι is a smooth conic over Z_(p), and the branch points stay distinct there. ∎

So M₀ is Galois over Q, unramified outside S, of degree D ≤ (2g+2)!. Order W as w₁, …, w_{2g+2} and identify the conic with P¹ over M₀; it has M₀-points. The cross-ratios λ_k = cr(w₁, w₂; w₃, w_k), for 4 ≤ k ≤ 2g+2, lie in M₀. By Lemma 3.1, λ_k and 1 − λ_k are units at every prime of M₀ outside S. The tuple (λ_k) determines C̄ up to isomorphism: sending w₁, w₂, w₃ to ∞, 0, 1 gives y² = x(x−1)∏_{k≥4}(x − λ_k).

**Count of geometric classes.** Beukers–Schlickewei (cited by name, not opened): x + y = 1 has at most 2^{8(r+1)} solutions with (x, y) in a subgroup of rank r of (C^×)². Here the subgroup is (O^×_{M₀,S})², of rank ≤ 2(D(s+1) − 1). So each λ_k has at most 2^{16D(s+1)} values, and the tuple has at most 2^{16D(s+1)(2g−1)}. By 34, the number of M₀ is at most Σ_{D ≤ (2g+2)!} C(D, k) N_S^{1/(k+1)}.

**Count of twists.** Fix, in each geometric class, one Q-model C₀ with good reduction outside S. Let C be another such model, and φ : C_{Q̄} → C_{0,Q̄} an isomorphism.

- *The cocycle is unramified outside S.* Let p ∉ S and τ ∈ I_p. Over the ring of integers of a finite extension of Q_p, φ extends uniquely to the smooth proper models: both are minimal regular models, and minimal models are unique. φ^τ extends as well and has the same reduction, because τ acts trivially on F̄_p. For genus ≥ 2 the automorphism scheme of the smooth model is finite and unramified, so an automorphism that reduces to the identity is the identity. Hence ξ_τ = φ^τ φ^{−1} = id. The same argument shows that I_p acts trivially on Aut(C̄₀).
- *Counting.* ρ(σ) = (ξ_σ, σ|_{M₁}) is a homomorphism G_Q → Aut(C̄₀) ⋊ Gal(M₁/Q), where M₁ is the field of definition of Aut(C̄₀). Its image has order ≤ T_g := 84(g−1)·(84(g−1))!. ρ is unramified outside S, so its kernel field M_ξ is Galois, unramified outside S, of degree ≤ T_g. Given M_ξ, ρ is one of at most T_g^{T_g} maps. So the number of twists is ≤ T_g^{T_g}·Σ_{D' ≤ T_g} C(D', k) N_S^{1/(k+1)}.

**Theorem 3.** #Sh^hyp_Q(g, S) ≤ C'(g, k)·N_S^{2/(k+1)}·2^{16(2g+2)!(2g−1)(s+1)}. Robin's bound gives s = ω(N_S) ≤ 1.3841·log N_S/log log N_S for N_S ≥ 3, so the last factor is N_S^{O_g(1/log log N_S)}. Hence #Sh^hyp_Q(g, S) ≤ C(g, ε) N_S^ε for every ε > 0. ∎

**Unconditional form.** A field of degree D unramified outside S has v_p(D_M) ≤ D − 1 + D·v_p(D) (Serre, *Local Fields* III §6, cited by name). So |D_M| ≤ N_S^{D−1}·D^{Ds}. Schmidt's bound (≪_D X^{(D+2)/4} fields of degree D with |D_M| ≤ X, cited by name) then replaces 34 and gives #Sh^hyp_Q(g, S) ≤ C_g N_S^{κ_g}·N_S^{o(1)}, with κ_g = ((2g+2)!)² + T_g² as a crude admissible value.

Genus 2: every genus-2 curve is hyperelliptic, so #Sh_Q(2, S) ≤ C(ε) N_S^ε given 34. With Theorem 2 (n = 5): #Sh_Q(2, S) ≥ 10^s/42.

## 4. Window

Theorems 2 and 3 give §4 of the README directly.

## 5. Listing

Fix g and let n be the input length of S. By Theorem 1 over Q, the candidate polynomials G number at most 128^M e^{2MA}(e^{n})^{2MA} = 2^{O_g(n)}. Each candidate is processed as follows: check irreducibility and genus (algorithms for plane curves); decide good reduction at the finitely many primes outside S dividing a discriminant of a model (decidable: regular or stable models, cited as standard, cost not analysed here); remove duplicates up to Q-isomorphism (decidable). Lower bound: the output has #Sh_Q(g, S) entries. For S = {p ≤ y}, n ≍ y and s = π(y) ≍ n/log n, so the output size is ≥ (4g+2)^{c n/log n}/(42(g−1)) = 2^{Ω_g(n/log n)}. ∎

## 6. Hyperelliptic listing is elementary; general case

The proof of §3 is an algorithm. It enumerates the fields M₀ and M_ξ, solves the unit equations in each, and enumerates the twists. Given 16, the unit equation λ + μ = 1 in S_{M₀}-units is the set of S-integral points of u·v·(1−u) = 1 (genus 0, three points at infinity, total degree 3, coefficient height 0). So `AllDegrees.Siegel` gives h(λ) ≤ 3^{2^{420}}·(Σ_{𝔭∈S_{M₀}} log N𝔭/D + log|D_{M₀}|/D + (1 + log D)^{2^{55}}). This is polynomial in log N_S. Field enumeration below a discriminant bound is elementary. So the whole hyperelliptic listing is elementary in (g, N_S). Without 16, Baker-type bounds (Győry–Yu) already give elementary bounds; this is the known effective hyperelliptic Shafarevich theorem (von Känel). No analogous reduction to unit equations is known for non-hyperelliptic curves. Statement 18 is the only route derivable from the 41 statements, and it carries ack(28, g + 6) in the exponent. ∎

## Self-check

- Theorem 1 needs only one model per class, so models of non-minimal height do no harm.
- The heights in 18 are absolute (logHeight₁ / finrank), matching Lemma 0.
- In Theorem 2, the injectivity of Z_S^×/(Z_S^×)^{2n} into Q^×/Q^{×2n} uses unique factorisation in Q. Hurwitz's bound needs characteristic 0, which holds.
- In Theorem 3, the factor 2^{O(s)} is N_S^{o(1)} only because s ≪ log N_S/log log N_S. For S consisting of a few huge primes it is O(1) anyway.
