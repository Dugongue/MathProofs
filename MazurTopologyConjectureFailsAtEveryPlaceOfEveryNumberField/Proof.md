# Mazur's topology conjecture fails at every place of every number field: proofs

Status: written proof, not independently audited.

## 0. Conjectures, conventions, inputs

K is a number field, v a place of K, K_v the completion. For a K-variety X, X(K_v) carries the v-adic (Euclidean if v is archimedean) topology. Following Mazur (Exp. Math. 1 (1992); Astérisque 228 (1995)), Cornelissen–Zahidi (math/0006140) and the package DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility:

- **M(K, v)** (v archimedean, real or complex): for every K-variety X, the closure of X(K) in X(K_v) has finitely many connected components.
- **M_sp(K, v)**: the same for smooth projective geometrically integral X with X(K) Zariski dense.
- **CZ(K, v)** (v finite): for every K-variety X, the closure of X(K) in X(K_v) is a finite union of K_v-analytic submanifolds (each a countable union suffices for the negation below).

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4).
- **(P)** Poonen, J. Eur. Math. Soc. 11 (2009), Theorem 1.3 (stated for an arbitrary number field k; checked at source in the package MazurConjectureFailsForSmoothProjectiveVarieties): for X projective over k and U ⊆ X open there are a regular projective Y and π: Y → X with π(Y(k)) = U(k).
- **(Dec)** MazurConjectureFailsForSmoothProjectiveVarieties, Lemmas 4.1–4.3: a projective variety Y over a field of characteristic 0 has finitely many smooth projective geometrically integral X_j with X_j(k) Zariski dense and morphisms h_j: X_j → Y with Y(k) = ∪ h_j(X_j(k)). The proofs use only resolution of singularities in characteristic 0 and the Galois action on geometric components, and hold verbatim over K.
- **(Cantor)** The same package, §2: a computable set S ⊆ ℚ with the following property. For B ⊆ S and v ∈ {∞} ∪ {primes}, the accumulation points of B in ℙ¹(ℚ_v) are i_v(D(B)), where i_v is a homeomorphism of Cantor space onto a closed set K_v ⊆ ℚ_v with empty interior, and D(B) is closed; if D(B) contains a cylinder and B = B_1 ∪ ⋯ ∪ B_r, some D(B_i) contains a cylinder (Lemmas 2.1–2.5).

## 1. A set of integers or rationals realised by a smooth projective family over K

**Lemma 1.1.** Let T ⊆ ℚ be computably enumerable. There are finitely many smooth projective geometrically integral K-varieties X_1, …, X_s, each with X_j(K) Zariski dense, and morphisms g_j: X_j → ℙ¹_K with ∪_j g_j(X_j(K)) = T.

*Proof.* By MRDP, T is the projection of a Diophantine set over ℤ, via t = a/b with (a, b) in a c.e. set. By (★) each integer variable is relativised to ℤ inside K, so there is an affine K-variety V ⊆ 𝔸¹ × 𝔸^N with pr_1(V(K)) = T, exactly as in Lemma 3.1 of MazurConjectureFailsForSmoothProjectiveVarieties with K in place of ℚ. Let X_0 be the closure of V in ℙ¹ × ℙ^N; apply (P) to (X_0, V) to get Y with π(Y(K)) = V(K); apply (Dec) to Y and compose with pr_1 ∘ π. ∎

## 2. Archimedean places

**Theorem 2.1.** Let K be a number field and v an archimedean place, real or complex. There is a smooth projective geometrically integral K-variety X with X(K) Zariski dense such that the closure of X(K) in X(K_v) has infinitely many connected components. Hence M_sp(K, v), and a fortiori M(K, v), fail.

*Proof.* Apply Lemma 1.1 to T = ℤ. Some X = X_j has g(X(K)) =: T_j infinite, where g = g_j (finitely many pieces cover ℤ). Let C be the closure of X(K) in X(K_v); X(K_v) is compact (X projective), so C is compact and g(C) is compact. g(C) is the closure of g(X(K)) = T_j in ℙ¹(K_v): it contains T_j, and conversely g(C) ⊆ closure(T_j) by continuity, with g(C) closed. Since ℤ is closed and discrete in K_v ≅ ℝ or ℂ, closure(T_j) = T_j ∪ {∞}, a countable set. A connected subset of a countable Hausdorff space with more than one point does not exist in a metrizable space (a connected metric space with two points has the cardinality of the continuum), so each connected component of C maps to a single point. If C had finitely many components, g(C) would be finite; but g(C) ⊇ T_j is infinite. ∎

**Theorem 2.2 (continuum many components, local form).** In Theorem 2.1 one may take X such that, in addition, the closure of X(K) has continuum many connected components, and every neighbourhood of some point of X(K_v) meets infinitely many of them.

*Proof.* Use T = S from (Cantor). The set S ⊆ ℚ ⊆ K_v, and its closure in ℙ¹(K_v) equals its closure in ℙ¹(ℝ) (for complex v, ℝ is closed in ℂ), which is S ∪ K_∞ with K_∞ the middle-thirds Cantor set. By Lemma 1.1 and (Cantor, Lemma 2.4(c)), some X_j has D(g_j(X_j(K))) containing a cylinder, so the closure of g_j(X_j(K)) contains a Cantor set, which is totally disconnected and uncountable. As in Theorem 2.1, g_j maps each component of the closure of X_j(K) to a point of a totally disconnected set, so there are at least continuum many components. The local statement follows by restricting to a smaller cylinder, as in Theorem B of MazurConjectureFailsForSmoothProjectiveVarieties. ∎

For totally imaginary K (no real place) Mazur's conjecture was formulated for real places only. Theorem 2.1 shows that its complex-place analogue fails as well. In particular the hypothesis M(K, ∞) for an imaginary quadratic K, under which DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility derived Corollary 3.3 and Proposition 3.4, is false.

## 3. Finite places

**Theorem 3.1.** Let K be a number field and v a finite place above the prime p. There is a smooth projective geometrically integral K-variety X with X(K) Zariski dense such that the closure of X(K) in X(K_v) is not a countable union of K_v-analytic submanifolds of positive dimension together with countably many points. In particular CZ(K, v) fails.

*Proof.* Take T = S from (Cantor). The closure of S in ℙ¹(K_v) equals its closure in ℙ¹(ℚ_p) (ℚ_p is closed in K_v), namely S ∪ K_p with K_p homeomorphic to Cantor space. By Lemma 1.1 and (Cantor, Lemma 2.4(c)) some X = X_j with g = g_j has closure(g(X(K))) ⊇ i_p([u]) for a cylinder [u], an uncountable set. Let C be the closure of X(K) in X(K_v). Then g(C) is the closure of g(X(K)) (compactness, as in Theorem 2.1), so i_p([u]) ⊆ g(C) ⊆ S ∪ K_p ∪ {∞}. The right-hand side has empty interior in ℙ¹(K_v): it is a countable union of closed sets with empty interior (points, and K_p, which has empty interior in ℚ_p and ℚ_p has empty interior in K_v when K_v ≠ ℚ_p), so Baire applies. Suppose C = ∪_i M_i ∪ Q with countably many K_v-analytic submanifolds M_i of positive dimension and Q countable. Each M_i is second countable, so it is a countable union of charts B_ik, each analytically isomorphic to an open ball in K_v^d. On B_ik, g is given (in an affine coordinate of ℙ¹) by convergent power series. If g is not constant on B_ik, restricting to a suitable line through a point where it is not locally constant gives a nonconstant one-variable convergent power series on a small disc, whose image contains a nonempty open disc (p-adic Weierstrass preparation). That disc would lie in g(C), which has empty interior. So g is locally constant on every B_ik, g(B_ik) is a point after a further countable subdivision, and g(C) = ∪ g(B_ik) ∪ g(Q) is countable, contradicting i_p([u]) ⊆ g(C). ∎

## 4. Adelic form

**Theorem 4.1.** There is a smooth projective geometrically integral K-variety X with X(K) Zariski dense whose diagonal image in ∏_v X(K_v) has a closure mapping onto a set containing the diagonal Cantor set i_𝔸([u]) for some cylinder [u], so it violates M at every archimedean place and CZ at every finite place simultaneously.

*Proof.* (Cantor, Lemma 2.5) gives the same statement for the diagonal image of S in ∏_v ℙ¹(ℚ_v), with common labels. Replace each ℚ_v by the completions K_w for w | v, using that ℚ_v is closed in K_w, and proceed as in §§2–3 with a single piece X_j chosen by Lemma 2.4(c). ∎

## 5. Remarks and open problems

- Theorem 2.1 for real places of totally real K was already Corollary 3.2 of DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility, for affine varieties. New here: every number field, complex places, finite places, the smooth projective dense form, continuum many components and the adelic form.
- Dimension. The construction gives no bound on dim X. The bounds of ExplicitSmoothProjectiveCounterexampleToMazur (dimension ≤ m + 2 for the dense form over ℚ, with m the number of auxiliary variables of the definition of ℤ) transfer with m the number of auxiliary variables of a Diophantine definition of ℤ in K, which is not explicit.
- Open: the least dimension of a counterexample over K (2 or 3?); whether a counterexample can be chosen defined over ℚ for all K at once (this would need a Diophantine definition of ℤ that is uniform in K, or Diophantine stability of the ℚ-counterexample).
