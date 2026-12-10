# Mazur's conjecture fails for smooth projective varieties: proofs

Status: written proof, not independently audited. Uses the theorem of Bhargava–Burungale (arXiv 2611.16130) that ℤ is Diophantine in ℚ.

## 0. Conventions and the conjectures

A variety over a field k is a separated scheme of finite type over k. For a variety X over ℚ, X(ℝ) carries the Euclidean topology and X(ℚ_p) the p-adic topology. If X is projective, X(ℝ) and X(ℚ_p) are compact, and X(𝔸_ℚ) = ∏_v X(ℚ_v) with the product topology, also compact.

Mazur, "The topology of rational points", Exp. Math. 1 (1992), and "Speculations about the topology of rational points", Astérisque 228 (1995), with the same numbering (as recorded in Poonen's 2025 account "Mazur's work relating logic and arithmetic geometry"):

- **Conjecture 1.** If V is smooth over ℚ and V(ℚ) is Zariski dense, the closure of V(ℚ) in V(ℝ) is a finite union of connected components of V(ℝ). Refuted in Colliot-Thélène–Skorobogatov–Swinnerton-Dyer, Acta Arith. 79 (1997), §5.
- **Conjecture 3.** For every variety V over ℚ, the closure of V(ℚ) in V(ℝ) has finitely many connected components. (Cornelissen–Zahidi, math/0006140, Conj. 2.1.)

Mazur observed that Conjecture 3 implies that ℤ is not Diophantine in ℚ. Using Bhargava–Burungale, the failure of Conjecture 3 for an affine hypersurface is stated in 2611.16130 (remark after Cor. 1.2). This text proves that Conjecture 3 fails in its most restrictive natural form: smooth, projective, geometrically integral, with Zariski-dense rational points, inside a single real component, and gives local, p-adic and adelic forms.

## 1. Inputs

**(BB)** Bhargava–Burungale, arXiv 2611.16130, Thm A: there is a polynomial P ∈ ℤ[x, w_1, …, w_m] with ℤ = {x ∈ ℚ : ∃ w ∈ ℚ^m, P(x, w) = 0}.

**(MRDP)** Matiyasevich, building on Davis–Putnam–Robinson: every computably enumerable subset of ℤ^r is Diophantine over ℤ.

**(P)** Poonen, "Existence of rational points on smooth projective varieties", J. Eur. Math. Soc. 11 (2009) 529–543, Theorem 1.3 (checked at source): *Let k be a number field, X a projective k-variety, U ⊆ X an open subvariety. Then there exist a regular projective variety Y and a morphism π: Y → X with π(Y(k)) = U(k). Moreover there is an algorithm constructing (Y, π) from (k, X, U).* Y is not asserted to be integral. In characteristic 0 regular is the same as smooth (loc. cit., Remark 1.2(a)).

**(R)** Resolution of singularities (Hironaka, Ann. of Math. 79 (1964)); in the form used: for an integral projective variety Z over a field of characteristic 0 there is a projective birational morphism ρ: Z̃ → Z with Z̃ smooth that is an isomorphism over the smooth locus Z^{sm} (e.g. Kollár, *Lectures on resolution of singularities*, 2007, Thm 3.36). Poonen's proof of (P), §8, uses the same form.

**(W)** A real algebraic (indeed semialgebraic) set has finitely many connected components, each closed and open in it (Whitney, Ann. of Math. 66 (1957); Bochnak–Coste–Roy, *Real Algebraic Geometry*, Thm 2.4.4). Semialgebraic sets, and more generally sets definable in an o-minimal expansion of the real field, have finitely many connected components (van den Dries, *Tame topology and o-minimal structures*, 1998).

**(Baire)** A nonempty compact Hausdorff space (here: Cantor space or a cylinder in it, and ℚ_p, ℝ) is not a countable union of closed sets with empty interior.

## 2. A computable set of rationals with Cantor limit sets at every place

Let 𝒞 = {0,1}^{ℕ_{≥1}} (Cantor space). Words are finite nonempty binary strings; |w| is the length; [u] ⊆ 𝒞 is the cylinder of sequences extending u; w0^∞ ∈ 𝒞 is w followed by zeros. Let p_1 < p_2 < … be the primes. For ε ∈ 𝒞 put

  i_∞(ε) = Σ_{j≥1} 2ε_j 3^{−j} ∈ ℝ,  i_p(ε) = Σ_{j≥1} ε_j p^{2j} ∈ ℤ_p.

**Lemma 2.1.** Each i_v is a homeomorphism of 𝒞 onto a closed subset K_v ⊆ ℚ_v with empty interior. If ε, ε' agree in the first n digits then |i_∞(ε) − i_∞(ε')| ≤ 3^{−n} and |i_p(ε) − i_p(ε')|_p ≤ p^{−2n−2}.

*Proof.* The estimates are immediate, so i_v is continuous. Injectivity: if the first difference is at index m, the real difference is at least 2·3^{−m} − Σ_{j>m} 2·3^{−j} = 3^{−m} > 0, and the p-adic difference is ±p^{2m} plus terms of valuation ≥ 2m+2, so it is nonzero. A continuous injection of a compact space into a Hausdorff space is a homeomorphism onto a closed image. K_∞ is the middle-thirds Cantor set, which has empty interior. For K_p: every element of K_p has p-adic digit 0 in every odd position; a ball x + p^{2n}ℤ_p around x ∈ K_p contains x + p^{2n+1}, which has a nonzero digit in position 2n+1, so it is not contained in K_p. ∎

**Construction 2.2.** Enumerate the words by length and then lexicographically. When w of length n is reached, with k values already chosen, put x = i_∞(w0^∞) ∈ ℚ, c_j = i_{p_j}(w0^∞) ∈ ℤ (j ≤ n), M = ∏_{j≤n} p_j^n. Choose an integer D ≥ 1 coprime to M with D > 2^n M (k+1). The integers m with m ≡ c_j D (mod p_j^n) for all j ≤ n form one residue class modulo M (Chinese remainder theorem). The open interval (D(x − 2^{−n}), D(x + 2^{−n})) has length D·2^{1−n} > 2M(k+1), so it contains more than k members of that class; choose one, m, with m/D different from the k values already chosen, and put a_w = m/D. Let S = {a_w}.

Then the a_w are pairwise distinct, S is computable (so computably enumerable), and for every word w of length n:

  |a_w − i_∞(w0^∞)| < 2^{−n},  |a_w − i_{p_j}(w0^∞)|_{p_j} ≤ p_j^{−n} for j ≤ n.  (2.1)

The second holds because a_w − c_j = (m − c_j D)/D with p_j^n | m − c_j D and p_j ∤ D. In particular |a_w| < 2, and |a_w|_{p_j} ≤ 1 once |w| ≥ j.

**Definition 2.3.** For B ⊆ S let D(B) ⊆ 𝒞 be the set of ε such that, for every n, the prefix ε|n is a prefix of infinitely many words w with a_w ∈ B.

**Lemma 2.4.** (a) D(B) is closed; B ⊆ B' implies D(B) ⊆ D(B'); D(S) = 𝒞.
(b) D(B_1 ∪ ⋯ ∪ B_r) = D(B_1) ∪ ⋯ ∪ D(B_r).
(c) If D(B) contains a cylinder [u] and B ⊆ B_1 ∪ ⋯ ∪ B_r, then some D(B_i) contains a cylinder [u'] with u' extending u.

*Proof.* (a) If ε ∉ D(B), some prefix u = ε|n has only finitely many extensions w with a_w ∈ B; then [u] ∩ D(B) = ∅. Monotonicity is clear. Every word has infinitely many extensions, all with a_w ∈ S.
(b) ⊇ by monotonicity. If ε ∉ D(B_i) for every i, pick n_i such that ε|n_i has finitely many extensions in B_i, and let n = max n_i. Then ε|n has finitely many extensions in each B_i, hence in the union.
(c) [u] ⊆ D(B) ⊆ ∪_i D(B_i) by (a), (b). The sets D(B_i) ∩ [u] are closed and cover the compact space [u]; by Baire one has nonempty interior in [u], hence contains a cylinder. ∎

**Lemma 2.5 (limit sets).** Let B ⊆ S and let v be ∞ or a prime. The set of accumulation points of B in ℙ¹(ℚ_v) equals i_v(D(B)). Consequently the closure of B in ℙ¹(ℚ_v) is B ∪ i_v(D(B)) ⊆ B ∪ K_v. The same holds for the diagonal image of B in Π = ∏_v ℙ¹(ℚ_v) (product over all places), with i_v replaced by i_𝔸 = (i_v)_v.

*Proof.* Π and each ℙ¹(ℚ_v) are compact metrizable, so sequences suffice. Let b_k = a_{w_k} be distinct elements of B converging (in ℙ¹(ℚ_v), or diagonally in Π) to x. There are finitely many words of each length, so |w_k| → ∞. Passing to a subsequence, w_k0^∞ → ε in 𝒞. By (2.1) and Lemma 2.1, a_{w_k} − i_v(w_k0^∞) → 0 and i_v(w_k0^∞) → i_v(ε) at every place v (at p_j once |w_k| ≥ j), so x = i_v(ε) (resp. x = i_𝔸(ε)); in particular x ≠ ∞. For each n and large k, ε|n = w_k|n, so ε|n has infinitely many extensions in B: ε ∈ D(B). Conversely, if ε ∈ D(B), choose inductively distinct words w_k extending ε|k with a_{w_k} ∈ B and |w_k| ≥ k. Then w_k0^∞ → ε and, as above, a_{w_k} → i_v(ε) at every place simultaneously; the a_{w_k} are distinct, so i_v(ε) (and i_𝔸(ε)) is an accumulation point. ∎

## 3. Realising S on a projective variety

**Lemma 3.1.** There are a projective variety Y over ℚ and a morphism g: Y → ℙ¹ with g(Y(ℚ)) = S.

*Proof.* Let E ⊆ ℤ × ℤ_{>0} be the computably enumerable set of pairs (a, b) such that a/b, in lowest terms, is one of the a_w. By (MRDP) there is G ∈ ℤ[a, b, z_1, …, z_r] with (a, b) ∈ E ⟺ ∃ z ∈ ℤ^r G(a, b, z) = 0 (for a, b ∈ ℤ). By (BB), membership of each of a, b, z_1, …, z_r in ℤ is expressed by a copy of P with fresh rational variables. Then for t ∈ ℚ:

  t ∈ S ⟺ ∃ a, b, z, w ∈ ℚ: P(a, w^{(0)}) = 0, P(b, w^{(1)}) = 0, P(z_i, w^{(i+1)}) = 0 (i ≤ r), G(a, b, z) = 0, bt − a = 0.

Indeed b > 0 is forced by (a, b) ∈ E, so t = a/b. Let V ⊆ 𝔸¹ × 𝔸^N be the affine variety defined by these equations, with t the first coordinate; then pr_1(V(ℚ)) = S. Embed 𝔸¹ × 𝔸^N ⊆ ℙ¹ × ℙ^N and let X_0 be the closure of V, a projective variety, in which V = X_0 ∩ (𝔸¹ × 𝔸^N) is open. Apply (P) to (X_0, V): π: Y → X_0 with π(Y(ℚ)) = V(ℚ). Put g = pr_1 ∘ π. ∎

(For a single polynomial one may replace the system by its sum of squares; this is not needed.)

## 4. Covering rational points by smooth projective varieties with dense points

**Lemma 4.1 (geometric integrality from one rational point).** A smooth connected variety X over ℚ with X(ℚ) ≠ ∅ is geometrically integral.

*Proof.* The connected components of X_{ℚ̄} are disjoint, finite in number, defined over a finite extension, and permuted transitively by Gal(ℚ̄/ℚ) because X is connected. The component containing a rational point x is Galois stable (any conjugate also contains x, and components are disjoint), so there is only one. Smoothness gives geometric reducedness, and a smooth connected scheme over an algebraically closed field is irreducible. ∎

**Lemma 4.2.** An integral variety Z over ℚ with Z(ℚ) Zariski dense is geometrically integral.

*Proof.* Characteristic 0 gives geometric reducedness. The irreducible components of Z_{ℚ̄} are permuted transitively by Galois; a rational point lying on one lies on all of its conjugates, hence on all components. If there were at least two components, Z(ℚ) would lie in their (proper, closed) intersection, contradicting density. ∎

**Lemma 4.3 (decomposition).** Let Y be a projective variety over ℚ. There are finitely many smooth projective geometrically integral varieties X_1, …, X_s over ℚ, each with X_j(ℚ) Zariski dense in X_j, and morphisms h_j: X_j → Y, such that Y(ℚ) = ∪_j h_j(X_j(ℚ)). Moreover dim X_j ≤ dim Z where Z is the Zariski closure of Y(ℚ).

*Proof.* Induction on dim Y; the empty variety needs the empty family. Let Z be the reduced Zariski closure of Y(ℚ), so Z(ℚ) = Y(ℚ), with irreducible components Z_1, …, Z_r (reduced, hence integral). Let O_i = Z_i ∖ ∪_{l≠i} Z_l, a nonempty open subset of Z that is dense in Z_i. As Y(ℚ) is dense in Z, Y(ℚ) ∩ O_i is dense in O_i, hence in Z_i; so Z_i(ℚ) is dense in Z_i, and Z_i is geometrically integral (Lemma 4.2). By (R) take ρ_i: Z̃_i → Z_i, projective birational, Z̃_i smooth, an isomorphism over the dense open Z_i^{sm}. Z̃_i is integral and projective. Z_i(ℚ) ∩ Z_i^{sm} is dense in Z_i (a dense set meets every nonempty open subset of the irreducible space Z_i inside the dense open Z_i^{sm}); these points lift uniquely, and the lifts are dense in ρ_i^{-1}(Z_i^{sm}), which is dense open in Z̃_i. So Z̃_i(ℚ) is Zariski dense, and Z̃_i is geometrically integral by Lemma 4.1. The remaining rational points of Z_i lie in Z_i^{sing}(ℚ), and dim Z_i^{sing} < dim Z_i ≤ dim Y. Apply induction to each Z_i^{sing} (closed in Y), compose with the inclusion, and add the maps ρ_i. Then Y(ℚ) = ∪_i Z_i(ℚ) = ∪_i [ρ_i(Z̃_i(ℚ)) ∪ Z_i^{sing}(ℚ)], all images lie in Y(ℚ), and all dimensions are ≤ dim Z. ∎

This lemma is an existence statement: it uses the Zariski closure of Y(ℚ), which is not asserted to be computable.

## 5. The main theorem

Fix S, Y, g as in §§2–3.

**Definition 5.1.** Let 𝒯 be the class of triples (X, h, C) with X a smooth projective geometrically integral variety over ℚ with X(ℚ) Zariski dense, h: X → ℙ¹ a morphism with h(X(ℚ)) ⊆ S, and C a connected component of X(ℝ), such that D(h(X(ℚ) ∩ C)) contains a cylinder.

**Lemma 5.2.** 𝒯 ≠ ∅.

*Proof.* Apply Lemma 4.3 to Y and split each X_j(ℚ) along the finitely many components C of X_j(ℝ) (W). Then S = g(Y(ℚ)) = ∪_{j,C} g h_j(X_j(ℚ) ∩ C), a finite union. D(S) = 𝒞 = [∅]; by Lemma 2.4(c) (with the empty word, i.e. by Baire on 𝒞) some D(g h_j(X_j(ℚ) ∩ C)) contains a cylinder. Also g h_j(X_j(ℚ)) ⊆ g(Y(ℚ)) = S. ∎

**Lemma 5.3.** If (X, h, C) ∈ 𝒯 has dim X minimal in 𝒯, then X(ℚ) ∩ C is Zariski dense in X.

*Proof.* Suppose not, and let W ⊊ X be the Zariski closure of X(ℚ) ∩ C, so dim W < dim X. Apply Lemma 4.3 to W: maps h'_k: X'_k → W with X'_k smooth projective geometrically integral, X'_k(ℚ) dense, dim X'_k ≤ dim W, and W(ℚ) = ∪_k h'_k(X'_k(ℚ)). Then

  B := h(X(ℚ) ∩ C) ⊆ h(W(ℚ)) = ∪_{k, C'} h h'_k(X'_k(ℚ) ∩ C'),

over the finitely many components C' of X'_k(ℝ). Each piece lies in h(X(ℚ)) ⊆ S. Since D(B) contains a cylinder, Lemma 2.4(c) gives (k, C') with D(h h'_k(X'_k(ℚ) ∩ C')) containing a cylinder. Hence (X'_k, h ∘ h'_k, C') ∈ 𝒯 with dim X'_k < dim X, a contradiction. ∎

**Theorem A (main theorem).** There exist a smooth projective geometrically integral variety X over ℚ, a morphism h: X → ℙ¹, a connected component C of X(ℝ), and a word u, such that, writing B = h(X(ℚ) ∩ C) ⊆ S:

1. X(ℚ) ∩ C is Zariski dense in X; in particular X(ℚ) is Zariski dense.
2. D(B) ⊇ [u]; hence for every place v the closure of B in ℙ¹(ℚ_v) contains the Cantor set i_v([u]) among its accumulation points, and its diagonal closure in ∏_v ℙ¹(ℚ_v) contains i_𝔸([u]).
3. dim X ≥ 2.

*Proof.* Take (X, h, C) ∈ 𝒯 of minimal dimension (Lemmas 5.2, 5.3) and u with [u] ⊆ D(B); item 2 is Lemma 2.5. For item 3: B is infinite, so X is not a point. A smooth projective geometrically integral curve with Zariski-dense rational points has genus 0 (then X ≅ ℙ¹, X(ℚ) is dense in the circle X(ℝ), whose closure is connected) or genus 1 (then X is an elliptic curve, and the closure of the subgroup X(ℚ) is a closed subgroup of the compact one-dimensional Lie group X(ℝ), which has finitely many components); genus ≥ 2 is excluded by Faltings. In both possible cases the closure of X(ℚ) ∩ C has finitely many components, so h(closure) is finite or contains an interval, contradicting Theorem B(1) below. ∎

## 6. Real consequences

Keep the notation of Theorem A. Let Z be the closure of X(ℚ) ∩ C in X(ℝ), and Z_full the closure of X(ℚ). By (W), C is closed and open in the compact space X(ℝ), hence compact, and Z ⊆ C.

**Theorem B.**
1. h(Z) is the closure B̄ of B in ℙ¹(ℝ); it is a compact, totally disconnected subset of ℝ containing the Cantor set i_∞([u]). Likewise h(Z_full) ⊆ S ∪ K_∞ is totally disconnected and contains i_∞([u]).
2. Z has exactly continuum many connected components; so does Z_full, and Z is a union of components of Z_full.
3. (Mazur's Conjecture 3 fails.) X is a smooth projective geometrically integral variety over ℚ with Zariski-dense rational points, and the closure of X(ℚ) in X(ℝ) has infinitely, indeed continuum, many connected components; the same holds inside the single real component C, where X(ℚ) ∩ C is itself Zariski dense.
4. Neither Z nor Z_full is: semialgebraic; definable in any o-minimal expansion of the real field; a countable union of connected sets; a finite union of connected components of X(ℝ) (so Conjecture 1 fails for X as well).
5. (Local form.) There is a point z ∈ Z such that for every open neighbourhood Ω of z in X(ℝ), the closure of X(ℚ) ∩ Ω, taken either in X(ℝ) or in Ω, has continuum many connected components.

*Proof.* (1) h is continuous, so h(Z) ⊆ B̄; Z is compact and contains X(ℚ) ∩ C, so h(Z) is a compact set containing B, hence ⊇ B̄. By Lemma 2.5, B̄ = B ∪ i_∞(D(B)) ⊆ B ∪ K_∞ and B̄ ⊇ i_∞([u]). A connected subset of ℝ with more than one point is an interval I; I ∖ K_∞ is a nonempty open set (K_∞ has empty interior), hence uncountable, but it would lie in the countable set B. So B̄ is totally disconnected. For Z_full the same argument applies to h(Z_full) = closure of h(X(ℚ)) ⊆ S̄ = S ∪ i_∞(𝒞) (Lemma 2.5 with B = S).
(2) A connected component of Z maps to a connected subset of B̄, i.e. a point; since h(Z) ⊇ i_∞([u]) has the cardinality of the continuum, Z has at least continuum many components, and at most continuum many since |X(ℝ)| = 2^{ℵ_0}. Same for Z_full. Since C is clopen in X(ℝ), Z = Z_full ∩ C is clopen in Z_full, hence a union of its components.
(3) is (1), (2) and Theorem A(1).
(4) Semialgebraic and o-minimally definable sets have finitely many components (W). A countable union of connected sets meets only countably many components. A finite union of components of X(ℝ) has finitely many components.
(5) Fix a metric on X(ℝ). Construct compact sets F_0 ⊇ F_1 ⊇ ⋯ and words u = u_0, u_1, … with diam F_k ≤ 1/k (k ≥ 1) and [u_k] ⊆ D(h(X(ℚ) ∩ C ∩ F_k)): start with F_0 = C. Given F_{k−1}, cover it by finitely many closed balls of radius 1/(2k) and let G_1, …, G_r be their intersections with F_{k−1}. Then h(X(ℚ) ∩ C ∩ F_{k−1}) = ∪_i h(X(ℚ) ∩ C ∩ G_i), so Lemma 2.4(c) gives i and u_k extending u_{k−1} with [u_k] ⊆ D(h(X(ℚ) ∩ C ∩ G_i)); put F_k = G_i. Each F_k contains points of X(ℚ) ∩ C, so ∩_k F_k = {z} with z ∈ Z (the points of X(ℚ) ∩ C ∩ F_k converge to z). Given Ω, shrink it to an open Ω' ⊆ Ω ∩ C (C is open in X(ℝ)). For large k, F_k ⊆ Ω' since z ∈ F_k and diam F_k → 0. Let A = X(ℚ) ∩ Ω. Its closure Ā (in X(ℝ)) contains the compact set Z_k := closure of X(ℚ) ∩ C ∩ F_k ⊆ F_k ⊆ Ω, so both Ā and Ā ∩ Ω contain Z_k, and h(Z_k) ⊇ i_∞([u_k]) by the argument of (1). Also h(Ā) ⊆ closure of h(X(ℚ)) ⊆ S ∪ K_∞ is totally disconnected. As in (2), each of Ā and Ā ∩ Ω has at least continuum many components (each component maps to a point, and the image has cardinality continuum), and at most continuum many. ∎

Remark. By Theorem B(1), h restricted to Z is a continuous surjection onto a compact countable-plus-Cantor set; this is the precise sense in which the topology of X(ℚ) ∩ C is "Cantor-like" inside one smooth real component.

## 7. p-adic and adelic forms

In ℚ_p every set is totally disconnected, so "finitely many components" is replaced by an analytic-tameness condition. A p-adic analytic submanifold of X(ℚ_p) (X smooth) means a locally closed subset N which is a second-countable ℚ_p-analytic manifold (of any dimension, possibly varying) with analytic inclusion.

**Lemma 7.1.** Let N be a second-countable ℚ_p-analytic manifold and φ: N → ℙ¹(ℚ_p) analytic. Then φ(N) is a countable union of points and of sets with nonempty interior.

*Proof.* Every point of N has a compact open neighbourhood analytically isomorphic to a polydisc (p^eℤ_p)^d on which, after shrinking, φ takes values in an affine chart of ℙ¹ and is given by a convergent power series f; countably many such neighbourhoods cover N. On one of them, if all partial derivatives of f vanish identically, f is constant (characteristic 0). Otherwise some ∂f/∂x_i is a nonzero convergent power series, hence nonzero at some point x_0 (a power series convergent on a polydisc and vanishing at every point of it is zero, since ℚ_p is infinite: induct on the number of variables). The one-variable function t ↦ f(x_0 + t e_i) has nonzero derivative at 0, so by the p-adic inverse function theorem (Serre, *Lie algebras and Lie groups*, Part II, Ch. III) it maps a small disc onto a disc around f(x_0). ∎

**Theorem C.** In Theorem A, fix a prime p. Let Z_p be the closure of X(ℚ) ∩ C in X(ℚ_p), and W_p the closure of X(ℚ) in X(ℚ_p).
1. h(Z_p) = closure of B in ℙ¹(ℚ_p) = B ∪ i_p(D(B)). Both h(Z_p) ⊆ h(W_p) ⊆ S ∪ K_p are compact, have empty interior, and contain the Cantor set i_p([u]); in particular they are uncountable.
2. Neither Z_p nor W_p is a countable union of p-adic analytic submanifolds of X(ℚ_p). In particular neither is a finite union of compact p-adic analytic submanifolds, and neither is p-adic semianalytic or subanalytic in the sense of the existence of such a finite stratification.
3. (Adelic.) Let Z_𝔸 be the closure of X(ℚ) ∩ C in X(𝔸_ℚ) = ∏_v X(ℚ_v). Then (h_v)_v(Z_𝔸) ⊆ ∏_v ℙ¹(ℚ_v) contains the diagonal Cantor set i_𝔸([u]) = {(i_v(ε))_v : ε ∈ [u]}, on which every coordinate projection is injective; and the projection of Z_𝔸 to X(ℝ) is Z.

*Proof.* (1) As in Theorem B(1), using compactness of X(ℚ_p) and Lemma 2.5: h(Z_p) = B̄^{(p)} = B ∪ i_p(D(B)) ⊇ i_p([u]), and h(W_p) = closure of h(X(ℚ)) ⊆ S̄^{(p)} = S ∪ K_p. The set S ∪ K_p is a countable union of closed sets with empty interior (points, as ℚ_p has no isolated points, and K_p by Lemma 2.1), so by Baire it has empty interior.
(2) If W_p = ∪_k N_k with countably many analytic submanifolds, Lemma 7.1 writes h(W_p) as a countable union of points and sets with nonempty interior. Since h(W_p) has empty interior, only points occur, so h(W_p) is countable, contradicting (1). Same for Z_p.
(3) X(𝔸_ℚ) is compact and maps continuously onto each finite product; the image of Z_𝔸 is compact and contains the diagonal image of B, hence its closure, which contains i_𝔸(D(B)) ⊇ i_𝔸([u]) by Lemma 2.5. The coordinate maps i_v are injective (Lemma 2.1). The projection X(𝔸_ℚ) → X(ℝ) is continuous and closed (compactness) and carries the diagonal image of X(ℚ) ∩ C onto X(ℚ) ∩ C, so it maps Z_𝔸 onto Z. ∎

The Cantor sets at all places carry the same binary labels: ε ↦ (i_v(ε))_v. In particular, for a real limit i_∞(ε) of h(X(ℚ) ∩ C) there is a single sequence of rational points of X(ℚ) ∩ C whose h-images converge at every place to the corresponding coordinate of i_𝔸(ε).

## 8. The route through a fixed variety carrying ℤ in one R-equivalence class

Ganz, Hexagon 2612.00539 (Theorem A there; this is not arXiv 2612.00539, which is an unrelated paper), gives a smooth projective variety Y_G over ℚ with ample canonical bundle, a rational point a, and an embedding i: E² → Y_G, E: y² = x³ − 2, P = (3, 5), such that the R-equivalence class U_a meets i(E²) exactly in {(nP, n²P) : n ∈ ℤ}. We checked whether this gives an explicit counterexample to Conjecture 3. Verdict: **KILLED** as a route, for three independent reasons.

1. Y_G has ample canonical bundle. A counterexample of the type in Theorem A (Zariski-dense rational points) on Y_G would contradict the Bombieri–Lang conjecture; nothing in the construction shows density, and none is expected.
2. Conjecture 3 without a density hypothesis concerns all of Y_G(ℚ). The construction controls one R-equivalence class (vertex orbits and the conics and lines joining them) and says nothing about Y_G(ℚ) outside it, so the closure of Y_G(ℚ) in Y_G(ℝ) is not determined.
3. The integer coding is invisible in the real topology. E(ℝ) is connected (x³ − 2 has one real root), so E(ℝ) ≅ ℝ/ℤ, and P has infinite order, so P corresponds to an irrational θ. For (k_1, k_2) ≠ (0, 0) the sequence k_1 nθ + k_2 n²θ is a polynomial in n with an irrational non-constant coefficient, so by Weyl's equidistribution theorem (nθ, n²θ) is dense in the torus (ℝ/ℤ)². Hence the closure of {(nP, n²P)} is all of E(ℝ)², a connected set: the copy of ℤ in U_a has connected real closure, unlike the bounded totally disconnected coding S of §2.

An explicit counterexample therefore needs a coding whose real closure is totally disconnected and a variety on which all rational points are controlled; §§2–5 achieve this only non-effectively.

## 9. Scope

- Existence only. The inputs (BB), (MRDP), (P) and Construction 2.2 are effective: S is computable, P is explicit in 2611.16130, and (P) includes an algorithm, so Y and g are explicitly constructible. The non-effective steps are Lemma 4.3 (Zariski closures of sets of rational points) and the selections by Baire category in Lemmas 5.2, 5.3. No bound on dim X or on the degree is given; dim X ≥ 2 is forced.
- The theorem refutes the smooth projective, geometrically integral, Zariski-dense instance of Mazur's Conjecture 3, as well as its semialgebraic, o-minimal, countable-union, single-component and local variants, and gives p-adic and adelic analogues.
- The implication "ℤ Diophantine in ℚ ⇒ Conjecture 3 fails" is Mazur's observation; the affine-hypersurface counterexample is stated in 2611.16130. The combination with Poonen's Theorem 1.3 was not found stated in the literature consulted; it is short once Poonen's theorem is recalled.

## References

- M. Bhargava, A. Burungale, ℤ is Diophantine in ℚ, arXiv 2611.16130.
- J.-L. Colliot-Thélène, A. N. Skorobogatov, P. Swinnerton-Dyer, Double fibres and double covers: paucity of rational points, Acta Arith. 79 (1997) 113–135.
- G. Cornelissen, K. Zahidi, Topology of Diophantine sets: remarks on Mazur's conjectures, arXiv math/0006140.
- M. Davis, H. Putnam, J. Robinson, Ann. of Math. 74 (1961); Yu. Matiyasevich, Dokl. Akad. Nauk SSSR 191 (1970).
- G. Faltings, Endlichkeitssätze für abelsche Varietäten über Zahlkörpern, Invent. Math. 73 (1983).
- D. Ganz, Undecidable connectivity by rational curves on a fixed smooth projective variety, Hexagon 2612.00539 (2026).
- H. Hironaka, Resolution of singularities of an algebraic variety over a field of characteristic zero, Ann. of Math. 79 (1964); J. Kollár, Lectures on resolution of singularities, Ann. of Math. Stud. 166 (2007).
- B. Mazur, The topology of rational points, Exp. Math. 1 (1992) 35–45; Speculations about the topology of rational points, Astérisque 228 (1995) 165–182.
- B. Poonen, Existence of rational points on smooth projective varieties, J. Eur. Math. Soc. 11 (2009) 529–543; Mazur's work relating logic and arithmetic geometry (2025).
- J.-P. Serre, Lie algebras and Lie groups; J. Bochnak, M. Coste, M.-F. Roy, Real algebraic geometry; L. van den Dries, Tame topology and o-minimal structures; H. Whitney, Ann. of Math. 66 (1957); H. Weyl, Math. Ann. 77 (1916).
