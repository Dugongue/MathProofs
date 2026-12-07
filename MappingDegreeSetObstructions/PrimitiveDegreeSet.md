# An infinite primitive mapping degree set

Status: written proof, self-checked, not refereed. Quoted results are classical: Thom representability in low dimensions, surgery below the middle dimension, Kurosh, Bass–Serre ping-pong, Euler characteristics of groups, Mahler's theorem on Thue–Mahler equations, and the nilpotent-generation lemma.

**Theorem.** There are closed oriented 4-manifolds M and N with

  D(M, N) = {0} ∪ { u³ + 2v³ : u, v ∈ Z, gcd(u, v) = 1 }.

This set is infinite and *primitive*: no integer a with |a| ≥ 2 satisfies a·D ⊆ D.

So the question isolated in [README](README.md) has a positive answer. Infinite primitive degree sets exist, and the proposed refutation of the c.e. conjecture through {0} ∪ {primes} is closed. The target N is inflexible and weakly flexible, as Lemma P requires.

## 1. The pieces

- **U** is the 3 × 3 unipotent Jordan block, and L = U − I.
- **Target piece A.** A is the mapping torus of U on T³. It is the filiform nilmanifold, with Γ = π₁A = Z ⋉_U Z³ and Lie algebra f₄ = R X₁ ⋉ J, where J = span(X₂, X₃, X₄) and ad X₁ is a single Jordan block on J.
- **Source group.** Γ_g = Z ⋉_{U⊕U} (Z³ ⊕ Z³), a torsion-free nilpotent lattice of Hirsch length 7. There are two inclusions ι₂, ι₃: Γ → Γ_g, given by t ↦ t and v ↦ (v, 0), respectively (0, v).
- **Source piece X.** X is a closed oriented 4-manifold with π₁X ≅ Γ_g whose classifying map sends [X] to ξ = ι₂*[A] + 2 ι₃*[A] ∈ H₄(Γ_g; Z).
  - To build X, start from A # A # A mapping to K(Γ_g, 1) by ι₂, ι₃, ι₃.
  - Add S¹ × S³ summands to make the map π₁-surjective.
  - Kill the kernel by surgery on embedded circles. Γ_g is finitely presented, so finitely many surgeries suffice. The surgeries are bordisms over K(Γ_g, 1), so the image class is still ξ.
- **Second pair.** B = T⁴. X' is a closed oriented 4-manifold with π₁X' ≅ Z⁵ and [X'] ↦ [T⁴ ⊂ T⁵]. It is built the same way from T⁴ # (S¹ × S³) by surgery that kills the commutators.
- **The answer.** M = X # X' and N = A # T⁴.

## 2. π₁-surjective degrees X → A

**Lemma 1.** Every surjection Φ: Γ_g → Γ has the form t ↦ t^α j with α = ±1 and j ∈ Z³, and (v, w) ↦ Pv + Rw with PU = U^α P and RU = U^α R.

Proof.
- K = Φ(Z⁶) is an abelian normal subgroup of Γ with cyclic quotient.
- An element of f₄ with nonzero X₁-component has a 2-dimensional centralizer. So abelian subgroups of Γ have Hirsch length ≤ 3, and K has infinite index. Hence Γ/K ≅ Z and K has Hirsch length 3.
- The Malcev completion of K is then a 3-dimensional abelian ideal. The only one is J, so K ⊆ Γ ∩ exp J = Z³.
- Surjectivity forces Φ(t) = t^{±1} j. Equivariance gives the conditions on P and R. ∎

**Lemma 2.** D_surj(X, A) = {0} ∪ { u³ + 2v³ : gcd(u, v) = 1 }.

Proof.
- Since A = K(Γ, 1), deg Φ = ⟨Φ*[A]*, ξ⟩ = deg(Φι₂) + 2 deg(Φι₃). Each Φι_i is a self-map of the mapping torus A covering degree α on the base, with fibre map P or R, so deg(Φι_i) = α det(P_i).
- **Case α = 1.** A matrix commuting with U is δI + pL + rL², with determinant δ³. Here δ is the induced scalar on Z³/LZ³ ≅ Z.
- **Case α = −1.** U and U⁻¹ are conjugate over Z by some S₀. To see this, write U⁻¹ = I + L'' with L'' = −L + L². In the Z-basis e₁, −e₂ + e₃, e₃, the matrix L'' is the standard shift. Then P = S₀P' with P' commuting with U.
- In both cases deg Φ = ±(u³ + 2v³), where u and v are the scalars of P' and R' on Z³/LZ³.
- Γ^{ab} ≅ Z². Φ is surjective iff Φ^{ab} is (nilpotent target), iff α = ±1 and gcd(u, v) = 1.
- Every value occurs: take α = 1, j = 0, P = uI, R = vI.
- The value set is closed under sign, since F(−u, −v) = −F(u, v). ∎

Also D(X', A) = {0}, because a homomorphism Z⁵ → Γ has abelian image, of infinite index. And D(X, T⁴) = {0}, because b₁(Γ_g) = 3 < 4. Finally D_surj(X', T⁴) = Z: a 4 × 5 integer matrix with columns diag(k, 1, 1, 1) and e₁ has first minor k, and all its maximal minors have gcd 1.

## 3. No non-split maps: the degree set of the connected sum

**Proposition 3.** Let A and B be closed nilmanifolds of dimension n ≥ 3, and let X, X' be closed oriented n-manifolds with nilpotent fundamental groups. Assume D(X', A) = {0}. Then

  D(X # X', A # B) = D_surj(X, A) ∩ D_surj(X', B).

Proof of ⊇. This is TransferRigidity, Lemma 2 (left inclusion).
- Make each π₁-surjective map single-ball by tubing. Take a regular value; its preimage ball is finitely many balls.
- Join the balls by tubes along arcs whose image loops are null-homotopic. Such arcs exist by π₁-surjectivity, using general position since n ≥ 3.
- Push the tubes into the target ball. Then glue the two maps along degree-m maps S^{n−1} → S^{n−1}, which are homotopic.

Proof of ⊆.
- Let f have degree d ≠ 0. Write G₁ = π₁A and G₂ = π₁B. Then π₁(X # X') = π₁X * π₁X' and π₁(A # B) = G₁ * G₂.
- By Kurosh, each of the nilpotent images I_X and I_{X'} is conjugate into G₁ or into G₂, or is cyclic.
- The pinch maps p_A and p_B have degree 1. Since π_{n−1}(A) = 0, the degree of p_A ∘ f is the sum of the degrees of the two summand maps into A. A summand whose image is cyclic, or conjugate into G₂, maps to A with cyclic π₁-image, so it contributes 0. The same holds for B.
- So d ≠ 0 needs one summand on each side. The crossed case would give d ∈ D(X', A) = {0}. Hence I_X = P^{g₁} with P ≤ G₁, and I_{X'} = Q^{g₂} with Q ≤ G₂.
- The image H = ⟨P^{g₁}, Q^{g₂}⟩ has finite index k, because d ≠ 0. On the Bass–Serre tree, which has trivial edge stabilizers, the two subgroups fix distinct vertices. So H ≅ P * Q by ping-pong.
- Euler characteristics: χ(P) = χ(Q) = χ(G₁) = χ(G₂) = 0, since all are torsion-free nilpotent. So χ(H) = −1, while χ(G₁ * G₂) = −1 and χ(H) = −k. Hence k = 1.
- Then P maps onto G₁^{ab}, so P = G₁ by the nilpotent-generation lemma; likewise Q = G₂.
- So the X-summand is π₁-surjective onto A, and d = deg_A(X) ∈ D_surj(X, A). Likewise d ∈ D_surj(X', B). ∎

With X, X', A and B = T⁴ from §1, Proposition 3 and Lemma 2 give

  D(X # X', A # T⁴) = D_surj(X, A) ∩ Z = {0} ∪ { u³ + 2v³ : gcd(u, v) = 1 }.

Applied with X = A and X' = T⁴, Proposition 3 also gives D(A # T⁴, A # T⁴) = {0, ±1}, since a surjective endomorphism of a nilpotent lattice is an isomorphism. So N is inflexible, as Lemma P predicts.

## 4. Primitive and infinite

This is Lemma TM of [ValueSets.md](ValueSets.md). F = x³ + 2y³ has three distinct linear factors over C.
- **Infinite.** By Thue, each nonzero value is taken by only finitely many primitive (u, v).
- **Primitive.** Suppose a·D ⊆ D with |a| ≥ 2. Since 1 = F(1, 0) ∈ D, every a^k is a value F(u_k, v_k) with gcd(u_k, v_k) = 1. These are infinitely many primitive solutions of F(x, y) = ±∏ p_i^{e_i}, over the primes p_i dividing a. Mahler's theorem forbids this. ∎

## 5. What this changes

- The isolated question is answered: infinite primitive degree sets exist. The mechanism is number-theoretic. Degrees of π₁-surjective maps between nilpotent-π₁ pieces are values of integer polynomials on integer points of homomorphism varieties, subject to a coprimality condition. Proposition 3 makes these the whole degree set of a connected sum.
- **Lead for the c.e. conjecture** (open). By Proposition 3, D(X # X', A # B) is an intersection of two sets of the form {polynomial value at an integral point of a Hom-variety, with a coprimality condition}. If the varieties Hom(Γ_X, Γ_A), together with the degree polynomial, are Diophantine-universal, then Proposition 3 would realize every c.e. set containing 0 (by MRDP). The theorem above is one instance, with u³ + 2v³. Two things are missing: universality of nilpotent hom-varieties under the surjectivity condition, and control of the pairing ⟨Φ*[A]*, ξ⟩. Both are unproved here.
