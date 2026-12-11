# Fixed families of varieties and moving invariants: proofs

Status: informal, not independently audited.

(W_e) is a standard numbering of the c.e. sets, and U = {(e, n) ∈ ℕ² : n ∈ W_e}.

## 0. The universal relation over ℚ

**Lemma 0.1.** There is a polynomial F ∈ ℤ[a, b, x₁, …, x_m] such that for all e, n ∈ ℕ:

  ∃x̄ ∈ ℚ^m F(e, n, x̄) = 0 ⟺ n ∈ W_e.

More generally, every c.e. subset of ℤ^j is the set of integer points of a set Diophantine over ℚ.

*Proof.* DPRM gives Q ∈ ℤ[a, b, ȳ] with n ∈ W_e ⟺ ∃ȳ ∈ ℕ^{m′} Q(e, n, ȳ) = 0. Replace each y_i by a sum of four integer squares, and each integer unknown by a rational unknown constrained to ℤ by the fixed Diophantine definition of ℤ in ℚ (Bhargava–Burungale, arXiv 2611.16130; ℤ Diophantine in ℚ). Combine the finitely many equations into one by a sum of squares, which is legitimate over the real field ℚ. ∎

## 1. One fixed proper family (Theorem 1)

**Input (Poonen, arXiv 0712.1782, Theorem 1.3, opened).** *Let X be a projective variety over a number field k and U ⊆ X an open subvariety. Then there exist a regular projective variety Y and a morphism π : Y → X with π(Y(k)) = U(k). Moreover there is an algorithm constructing (Y, π) from (k, X, U).* Here a variety need not be irreducible, and Poonen's Y is a finite disjoint union (§8 of that paper).

**Proof of Theorem 1.** Let F be as in Lemma 0.1 and U₀ = {F = 0} ⊆ 𝔸² × 𝔸^m, with projection p : U₀ → 𝔸², (a, b, x̄) ↦ (a, b). Embed 𝔸² × 𝔸^m ⊂ ℙ¹ × ℙ¹ × ℙ^m (open), and let X be the closure of U₀ there. X is projective. U₀ is closed in the open set 𝔸² × 𝔸^m, hence open in X. The projection p̄ : X → ℙ¹ × ℙ¹ is a morphism extending p.

Apply Poonen's theorem to (X, U₀): it gives a regular projective Y and π : Y → X with π(Y(ℚ)) = U₀(ℚ). Put q = p̄ ∘ π : Y → ℙ¹ × ℙ¹. For (e, n) ∈ ℕ²:
- if y ∈ Y(ℚ) and q(y) = (e, n), then π(y) ∈ U₀(ℚ), and p(π(y)) = (e, n), so F(e, n, x̄) = 0 has a rational solution;
- conversely, a rational solution x̄ gives u = (e, n, x̄) ∈ U₀(ℚ) = π(Y(ℚ)). So u = π(y) with y ∈ Y(ℚ), and q(y) = (e, n).

So q^{−1}(e, n)(ℚ) ≠ ∅ ⟺ ∃x̄ ∈ ℚ^m F(e, n, x̄) = 0 ⟺ n ∈ W_e. The fibre q^{−1}(e, n) is a closed subvariety of a projective variety, hence projective. ∎

*Index sets.* With R_e = {n : q^{−1}(e, n)(ℚ) ≠ ∅} = W_e, the table of FixedObjectUniversalityForDecisionProblems Cor. 2.2 applies verbatim.

*Totally real fields.* For a totally real number field k, Bhargava–Burungale 2612.08971 gives ℤ Diophantine in k. The proof of Lemma 0.1 then works over k, and Poonen's theorem holds over every number field.

*One coordinate.* Composing with the second projection and fixing e = e₀ with W_{e₀} = K gives a family over ℙ¹ whose set of fibres over ℕ with rational points is K.

*Fibre dimension.* Poonen's construction (Lemma 7.1 there) uses an n-fold fibre product of a Châtelet surface bundle, so the fibres of q have dimension up to dim U₀ + 2N, where N is the dimension of the projective space containing X after a Segre embedding. We make no attempt to lower it. Proposition 4(a) shows that, under CH, dimension ≥ 2 is necessary.

## 2. Quadratic twists (Theorem 2)

Let c(e, n) = p_{2e} p_{2n+1}, where p_i is the i-th prime. This is injective, squarefree and ≥ 6. Let D′ = {c(e, n) : n ∈ W_e} ⊆ ℤ, a c.e. set. By Lemma 0.1 there is G ∈ ℤ[x₀, x̄] with

  ∃x̄ ∈ ℚ^m G(x₀, x̄) = 0 ⟺ x₀ ∈ D′  (x₀ ∈ ℚ).

Let V ⊆ 𝔸^{2+m} be defined by y² = x₀, G(x₀, x̄) = 0, and let ι(x₀, y, x̄) = (x₀, −y, x̄).

*Twists.* For squarefree d, let σ be the generator of Gal(ℚ(√d)/ℚ). The twist V^{(d)} is the ℚ-form of V whose rational points are {P ∈ V(ℚ(√d)) : σ(P) = ι(P)}. Such a point has x₀, x̄ rational and σ(y) = −y, so y = y′√d with y′ ∈ ℚ. Hence V^{(d)} is given over ℚ by d·y′² = x₀, G(x₀, x̄) = 0.

*Points.* V^{(d)}(ℚ) ≠ ∅ iff some x₀ ∈ D′ has the form d·y′². If y′ = 0 then x₀ = 0 ∉ D′. Otherwise x₀ ∈ d·ℚ*². For squarefree integers d, x₀ ≥ 2 this means x₀ = d. So V^{(d)}(ℚ) ≠ ∅ ⟺ d ∈ D′. With d = c(e, n), this says n ∈ W_e.

*V(ℚ) = ∅.* A rational point would have x₀ = y² ∈ D′. But elements of D′ are squarefree and ≥ 6, hence not squares. ∎

**Remark 2.1 (why not V(ℚ(√d)) itself).** A ℚ(√d)-point of V may have x₀ ∉ ℚ, and then the condition G(x₀, x̄) = 0 is a Diophantine condition over ℚ(√d), not over ℚ. To control it one needs a Diophantine definition of ℚ, or of ℤ, in ℚ(√d) that is uniform in d. We do not have one. The twist condition σ(P) = ι(P) supplies exactly the rationality that the field version lacks.

## 3. Ranks (Theorem 3)

Let A be an abelian variety over a number field K, and p a prime. For k ≥ 1 let Sel^{(p^k)} = Sel^{(p^k)}(A/K) ⊆ H¹(K, A[p^k]) be the p^k-Selmer group and δ_k : A(K)/p^k → Sel^{(p^k)} the Kummer map.

**Effectivity input (standard; cited by name, not opened).** Given A, K, p, k, the finite group Sel^{(p^k)}, together with the map μ_k : Sel^{(p^k)} → Sel^{(p)} induced by multiplication by p^{k−1} : A[p^k] → A[p], can be computed. It is a finite computation with the class groups and S-units of K(A[p^k]) (Cassels; Schaefer–Stoll; Cremona–Fisher–O'Neil–Simon–Stoll). The torsion A(K)[p] is computable, and canonical heights can be computed to any precision.

**Lemma 3.1.** Put I_k = μ_k(Sel^{(p^k)}) ⊆ Sel^{(p)}. Then:
(i) μ_k ∘ δ_k = δ₁ ∘ (reduction A(K)/p^k → A(K)/p), so δ₁(A(K)/p) ⊆ I_k;
(ii) I_{k+1} ⊆ I_k;
(iii) if Sha(A/K)[p^∞] is finite of exponent p^m, then I_k = δ₁(A(K)/p) for k > m.

*Proof.* (i) If p^k Q = P then δ_k(P) is represented by σ ↦ σQ − Q, and p^{k−1}(σQ − Q) = σQ′ − Q′ with Q′ = p^{k−1}Q and pQ′ = P. This represents δ₁(P).
(ii) Multiplication by p^k on A[p^{k+1}] factors as multiplication by p^{k−1} after multiplication by p : A[p^{k+1}] → A[p^k]. The latter maps Sel^{(p^{k+1})} into Sel^{(p^k)}.
(iii) Let s ∈ Sel^{(p^k)} and let τ ∈ Sha[p^k] be its image. The image of μ_k(s) in Sha[p] is p^{k−1}τ, by naturality of the sequences 0 → A(K)/p^j → Sel^{(p^j)} → Sha[p^j] → 0 under the maps induced by multiplication by p^{k−1}. If k − 1 ≥ m then p^{k−1}τ = 0, so μ_k(s) ∈ δ₁(A(K)/p). Combined with (i) this gives equality. ∎

**Proof of Theorem 3.** For a single (A, K) with Sha[p^∞] finite, run two searches in parallel.
- *Upper bounds:* u_k = dim_{𝔽_p} I_k − dim_{𝔽_p} A(K)[p]. Since dim A(K)/p = r + dim A(K)[p], with r the rank, (i)–(iii) give that u_k is nonincreasing, u_k ≥ r, and u_k = r for k > m.
- *Lower bounds:* enumerate tuples of points of A(K), and certify independence of j points by verifying that the determinant of their canonical height pairing is positive. Positivity is semi-decidable, by computing to increasing precision until a positive lower bound appears. Let ℓ be the largest j certified so far.

Run the upper-bound computation for all primes p at once, dovetailed: u_k^{(p)} ≥ r holds for every p and every k, by (i). Stop as soon as some u_k^{(p)} equals ℓ, and output r = ℓ. The output is correct because ℓ ≤ r ≤ u_k^{(p)} at every moment. If some p has Sha[p^∞] finite, then u_k^{(p)} = r for large k, and ℓ reaches r, so the procedure halts. It is uniform in (A, K). For a family in which only finitely many members have Sha[p^∞] infinite for every p, list those exceptions with their ranks; this is a finite amount of data. So t ↦ rank A_t(K_t) is computable. The last sentence of Theorem 3 is the contrapositive. ∎

## 4. Curves and rationally connected fibres (Proposition 4)

(a) Under CH, given a port value, compute the fibre. It is a curve, possibly reducible or non-reduced; the reduced irreducible components defined over ℚ can be computed. Each component is a curve over ℚ, and CH decides whether it has a rational point. Components that are not geometrically irreducible have only finitely many rational points, which can be computed as the rational points of the intersection with the Galois conjugates. Points of dimension-0 fibres are decided by computing the finite scheme. This decides the fibre, uniformly. That CH follows from Sha finiteness plus computability of Faltings sets is the content of CurveLayerMovingInvariantsAndBrauerFiniteness (Hilbert's tenth problem restricted to curves ≡_T ranks ⊕ Faltings sets), together with Theorem 3 for the ranks.

(b) *Conics and quadrics.* Hasse–Minkowski gives a decision procedure that is uniform in the coefficients. *Châtelet surfaces* y² − az² = P(x), with deg P ≤ 4. A smooth projective model has a rational point iff the Brauer–Manin obstruction vanishes (Colliot-Thélène–Sansuc–Swinnerton-Dyer, as cited in Poonen 0712.1782 §6). Br/Br₀ is finite and explicitly computable from the factorisation of P, and the obstruction set is computable (Kresch–Tschinkel effectivity, cited by name, not opened). So the problem is decidable uniformly in (a, P), and a fixed family of Châtelet surfaces has a decidable answer set along any computable port. The general rationally connected statement is the same argument under the named conjecture plus effectivity. ∎

Poonen's own family W → ℙ¹ (his Proposition 6.2: smooth Châtelet surface bundle over ℙ¹ with π(W(k)) = 𝔸¹(k)) shows that such families can be arithmetically extreme: one bad fibre among infinitely many good ones. They remain decidable fibre by fibre.

## 5. Picard numbers (Proposition 5)

Given t, compute X_t and apply the assumed algorithm for rank NS(X_t ⊗ ℚ̄). For a family of surfaces, the Lefschetz (1,1) theorem identifies NS ⊗ ℚ with the Hodge classes of type (1,1), so the same algorithm decides the Hodge-class jump locus at ℚ̄-points. ∎

## 6. Self-check

- Theorem 1: Poonen's theorem is applied once, to a fixed (X, U₀), so Y is fixed. The parameters (e, n) are not inputs to the construction; they are points of the base ℙ¹ × ℙ¹. That is the fixed-object point. Openness of U₀ in X was checked above. Y may be a disjoint union of several components, which Poonen's statement allows.
- Theorem 2: the twist uses only that ι is defined over ℚ and has order 2. The squarefree argument needs d and x₀ both squarefree and positive. 6 = p₀p₁ = 2·3 is the least value of c, so all values are ≥ 6.
- Theorem 3: (iii) uses that the image of μ_k(s) in Sha[p] is p^{k−1} times the image of s in Sha[p^k]. This is the commutativity of the map of short exact sequences, a standard fact. Since every u_k^{(p)} is a valid upper bound, dovetailing over all p is sound, and the prime with finite Sha[p^∞] may depend on t.
