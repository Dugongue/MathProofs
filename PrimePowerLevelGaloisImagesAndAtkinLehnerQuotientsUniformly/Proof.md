# Proofs

Conventions as in UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree, whose Theorem 1 we cite as (UCI-1):

(UCI-1) Given 33 + 23: if E is non-CM over L, [L:Q] ≤ d, every L-rational cyclic subgroup of E has order dividing N_0(d). N_0(d) is non-decreasing in d.

ρ_k: G_K → Aut(E[ℓ^k]) ≅ GL_2(Z/ℓ^k) is the mod ℓ^k representation.

## 1. Theorem 1 (Borel)

The image ρ_k(G_K) lies in a Borel subgroup iff it fixes a line, i.e. a cyclic subgroup of order ℓ^k of E[ℓ^k]. That is a K-rational cyclic subgroup of order ℓ^k. By (UCI-1), ℓ^k ∣ N_0(d). ∎

## 2. Theorem 2 (split Cartan and its normaliser)

Suppose ρ_k(G_K) is contained in the diagonal subgroup with respect to a basis (P, Q) of E[ℓ^k]. Then C_1 = ⟨P⟩ and C_2 = ⟨Q⟩ are K-rational, cyclic of order ℓ^k, and C_1 ∩ C_2 = 0.

Let π_i: E → E/C_i be the quotient isogenies, defined over K, and π̂_1: E/C_1 → E the dual of π_1, also defined over K, with π̂_1 ∘ π_1 = [ℓ^k]. Put χ = π_2 ∘ π̂_1: E/C_1 → E/C_2. It is defined over K, of degree ℓ^{2k}, and ker χ = π̂_1^{-1}(C_2).

*Claim: ker χ is cyclic.* ker χ is an ℓ-group inside (E/C_1)[ℓ^{2k}]. Such a group is non-cyclic iff it contains (E/C_1)[ℓ], so it suffices to show (E/C_1)[ℓ] ⊄ ker χ, i.e. π̂_1((E/C_1)[ℓ]) ⊄ C_2. Choose S ∈ E with ℓS = P. Then ℓ·π_1(S) = π_1(P) = 0, so R = π_1(S) ∈ (E/C_1)[ℓ], and

  π̂_1(R) = π̂_1π_1(S) = ℓ^k S = ℓ^{k−1}P,

a nonzero element of C_1. Since C_1 ∩ C_2 = 0, it is not in C_2. This proves the claim.

E/C_1 is non-CM, being isogenous to E. So (UCI-1) applied to E/C_1 over K gives ℓ^{2k} ∣ N_0(d).

*Normaliser.* If ρ_k(G_K) lies in the normaliser of that diagonal subgroup, then G_K permutes the two lines {C_1, C_2}. The stabiliser of C_1 is a subgroup of index ≤ 2, fixing a field K′ with [K′:Q] ≤ 2d. Over K′ both C_i are rational, and the previous paragraph gives ℓ^{2k} ∣ N_0(2d). ∎

## 3. Corollary 3

*Moduli.* For H ⊂ GL_2(Z/M) containing −I, a non-cuspidal K-point of X_H with j ∉ {0, 1728} comes from an E/K with ρ_{E,M}(G_K) contained in a conjugate of H. Changing the model of E by a quadratic twist multiplies ρ by ±1 ∈ H. This is the standard moduli interpretation, cited by name, not opened. The CM j-invariants 0 and 1728 are excluded by the non-CM hypothesis.

- X_split(ℓ^k) = X_{C_s(ℓ^k)} and X_split^+(ℓ^k) = X_{N_s(ℓ^k)}: apply Theorem 2.
- X_0^+(N) = X_0(N)/w_N. The fibre of X_0(N) → X_0^+(N) over a K-point consists of at most 2 geometric points, permuted by G_K, so each is defined over an extension K′ with [K′:K] ≤ 2. A non-CM non-cuspidal lift gives, by UCI §4, N ∣ N_0(2d).
- X_0^*(N), the quotient by the group W of all 2^{ω(N)} Atkin–Lehner involutions: fibres have at most 2^{ω(N)} points, so lifts are defined over [K′:Q] ≤ 2^{ω(N)}d, and N ∣ N_0(2^{ω(N)}d). ∎

## 4. Corollary 4

Take K = Q in Corollary 3: every exceptional level N of X_0^+(N)(Q) divides N_0(2), a single explicit integer. For X_0^*(N) with ω(N) = w, N ∣ N_0(2^w). ∎

## 5. Proposition 5 (unconditional)

Let O be the ring of integers of a quadratic extension of Q_ℓ, with E[ℓ^k] ≅ O/ℓ^kO as G_K-modules. Let A ⊂ End(E[ℓ^k]) be the Z/ℓ^k-span of the image, and assume A ⊇ O/ℓ^kO acting by multiplication. This holds if the image contains C_ns(ℓ^k) = (O/ℓ^k)^× for O unramified: every element of O/ℓ^k is a sum of two units, since the residue field F_{ℓ²} has at least 4 elements.

Then every G_K-stable subgroup of E[ℓ^k] is an O-submodule, i.e. π^iO/ℓ^kO for a uniformiser π, 0 ≤ i ≤ e·k, where e is the ramification index. As an abelian group π^iO/ℓ^kO ≅ O/π^m with m = ek − i.

- **Unramified** (π = ℓ): O/ℓ^m ≅ (Z/ℓ^m)². It is cyclic only for m = 0. So E has no K-rational cyclic subgroup of order ℓ, and the only K-rational subgroups are E[ℓ^i], with E/E[ℓ^i] ≅ E.
- **Ramified** (π² ∈ ℓO^×): O/π^m ≅ Z/ℓ^{⌈m/2⌉} × Z/ℓ^{⌊m/2⌋}. It is cyclic only for m ≤ 1. So the only nonzero K-rational cyclic subgroup is C_1 = π^{2k−1}O/ℓ^kO of order ℓ, and there is none of order ℓ². For the composite E → E/C_1 → (E/C_1)/C_1′ by the next rational ℓ-subgroup, the kernel corresponds to π^{2k−2}O/ℓ^kO = E[ℓ], so the composite is [ℓ] and returns to E.

In both cases the K-rational ℓ-power isogeny class of E (kernels inside E[ℓ^k]) has at most two members up to isomorphism. So the chain construction of UCI produces at most two points on any fixed modular curve, and the uniform count (statement 23) gives no bound on k. Statement 33 concerns ℓ > P(d) only. Hence the joint argument cannot reach these types at small ℓ. ∎

## 6. Self-check

- Theorem 2 needs C_1 ∩ C_2 = 0, which holds for the two eigenlines of a split Cartan.
- The cyclicity criterion used: a finite subgroup G of E[ℓ^∞] ≅ (Q_ℓ/Z_ℓ)² is cyclic iff G[ℓ] has order ≤ ℓ iff G ⊉ E[ℓ].
- Corollary 4 is a finiteness statement with an E^11 bound. It does not decide which N ∣ N_0(2) actually occur.
