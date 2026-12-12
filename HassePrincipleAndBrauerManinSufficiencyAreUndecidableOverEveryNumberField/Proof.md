# The Hasse principle and Brauer–Manin sufficiency are undecidable over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, A_K its adeles, Ω_K its places. A *variety* is a separated K-scheme of finite type. A variety is given to an algorithm by finitely many polynomials with coefficients in K. For a projective variety X we write X(A_K) = ∏_v X(K_v) (projectivity makes the restricted product the full product).

- **HP(X)** (X satisfies the Hasse principle): X(A_K) = ∅ or X(K) ≠ ∅.
- **BMO(X)** (the Brauer–Manin obstruction is the only one for X): X(A_K)^{Br} = ∅ or X(K) ≠ ∅. Here Br X = H²_ét(X, G_m) and X(A_K)^{Br} is the set of adelic points orthogonal to every α ∈ Br X under Σ_v inv_v α(P_v). By global reciprocity X(K) ⊆ X(A_K)^{Br} ⊆ X(A_K), so HP(X) ⇒ BMO(X).

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K, so H10(K) is Σ⁰₁-complete under many-one reductions (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4). Equivalently: deciding whether an affine K-variety has a K-point is Σ⁰₁-complete.
- **(P1)** B. Poonen, *Existence of rational points on smooth projective varieties*, JEMS 11 (2009), Theorem 1.3, read at source: for a projective K-variety X and an open U ⊆ X there is a regular projective Y and a morphism π: Y → X with π(Y(K)) = U(K), and (Y, π) is computable from (K, X, U) (§8 there). Also §9 there: a connected component of a regular variety that is not geometrically integral has no K-point (its K-points would lie in the intersection of its geometric components, which is empty since the variety is regular, hence normal, so its connected components are irreducible and a K-point lies on a single geometric component that must be Galois-stable).
- **(P2)** Poonen, op. cit., Proposition 4.1 and Lemmas 4.3–4.4: over every number field K there is a Châtelet surface V_K (smooth, projective, geometrically integral) with V_K(K_v) ≠ ∅ for every v and V_K(K) = ∅. It is explicit: y² − ab z² = (x² + c)(a x² + ac + 1) for a, b, c found by a finite search (Chebotarev guarantees termination).
- **(P3)** B. Poonen, *Insufficiency of the Brauer–Manin obstruction applied to étale covers*, Ann. of Math. 171 (2010), main theorem, read at source: over every global field k of characteristic ≠ 2 there is a smooth projective geometrically integral threefold X_k with X_k(A_k)^{Br} ≠ ∅ (indeed X_k(A_k)^{ét,Br} ≠ ∅) and X_k(k) = ∅.

## 1. Joins

Let A_1, …, A_s ⊆ ℙ^{N_i} be projective K-varieties, with affine cones Ĉ_i ⊆ 𝔸^{N_i+1} (the spectra of their homogeneous coordinate rings). The *join* is

J(A_1, …, A_s) := (Ĉ_1 × ⋯ × Ĉ_s ∖ {0}) / G_m ⊆ ℙ^{N_1 + ⋯ + N_s + s − 1},

that is, the closed subscheme of ℙ^{Σ(N_i+1) − 1} cut out by the homogeneous ideals of all A_i, each in its own block of variables.

**Lemma 1.1.** (a) If every A_i is geometrically integral, so is J. (b) For every field L ⊇ K, J(L) ≠ ∅ if and only if A_i(L) ≠ ∅ for some i. (c) A_i embeds in J as a closed subvariety (all other blocks zero).

*Proof.* (a) The homogeneous coordinate ring of J is the tensor product over K of the homogeneous coordinate rings of the A_i. After base change to K̄ each factor is a domain finitely generated over the algebraically closed field K̄, and a tensor product of such domains is a domain. So J is geometrically integral. (b) An L-point of J is represented by y = (y_1, …, y_s) ∈ L^{Σ(N_i+1)} ∖ {0} with each y_i ∈ Ĉ_i(L). Some y_i ≠ 0, and then [y_i] ∈ A_i(L). Conversely a point a ∈ A_i(L) with a lift â gives the L-point (0, …, â, …, 0). (c) is clear. ∎

**Lemma 1.2.** If Z ⊆ X is a closed subvariety of a projective K-variety X, then Z(A_K)^{Br Z} ⊆ X(A_K)^{Br X}.

*Proof.* For α ∈ Br X and (P_v) ∈ Z(A_K), α(P_v) = (α|_Z)(P_v), so Σ_v inv_v α(P_v) = Σ_v inv_v (α|_Z)(P_v) = 0 when (P_v) is orthogonal to Br Z. ∎

## 2. The reduction

Fix K. Let U be an affine K-variety. We compute a projective geometrically integral K-variety X_U as follows.

1. Let Ū be the projective closure of U. Apply (P1) to (Ū, U) to get a regular projective Y with π(Y(K)) = U(K).
2. Decompose Y into connected components and keep those that are geometrically integral: A_1, …, A_r (r ≥ 0). By (P1), Y(K) = ⋃ A_i(K). (Deciding geometric integrality of a given projective variety is effective, by primary decomposition over a computable splitting field.)
3. For HP put X_U := J(A_1, …, A_r, V_K). For BMO put X'_U := J(A_1, …, A_r, X_K) with X_K from (P3).

**Proposition 2.1.** X_U and X'_U are projective and geometrically integral, and:
(i) X_U(K) ≠ ∅ ⟺ U(K) ≠ ∅, and X_U(K_v) ≠ ∅ for every place v;
(ii) X'_U(K) ≠ ∅ ⟺ U(K) ≠ ∅, and X'_U(A_K)^{Br} ≠ ∅.

*Proof.* Geometric integrality is Lemma 1.1(a). By Lemma 1.1(b) and V_K(K) = X_K(K) = ∅: X_U(K) ≠ ∅ ⟺ some A_i(K) ≠ ∅ ⟺ Y(K) ≠ ∅ ⟺ U(K) ≠ ∅, and likewise for X'_U. Local points: V_K ⊆ X_U by Lemma 1.1(c), and V_K(K_v) ≠ ∅ for all v by (P2). Brauer–Manin points: X_K ⊆ X'_U, and X_K(A_K)^{Br} ≠ ∅ by (P3), so X'_U(A_K)^{Br} ≠ ∅ by Lemma 1.2. ∎

**Theorem 2.2 (Hasse principle).** For every number field K, the set

HP_K := {X projective geometrically integral over K : X satisfies the Hasse principle}

is Σ⁰₁-complete under many-one reductions.

*Proof.* Hardness: by Proposition 2.1(i), HP(X_U) ⟺ X_U(K) ≠ ∅ ⟺ U(K) ≠ ∅. The map U ↦ X_U is computable, and U(K) ≠ ∅ is Σ⁰₁-complete by (★).

Membership: HP(X) ⟺ X(A_K) = ∅ ∨ X(K) ≠ ∅. The second disjunct is Σ⁰₁. The first is decidable for projective geometrically integral X: from the equations one computes a finite set S of places outside which X has a model over O_v whose special fibre is geometrically integral and so large (effective Lang–Weil) that it has a smooth F_v-point, which lifts by Hensel's lemma; so X(K_v) ≠ ∅ for v ∉ S. For each v ∈ S, X(K_v) ≠ ∅ is decidable by quantifier elimination for real closed fields, ℂ, and finite extensions of ℚ_p (Tarski; Ax–Kochen–Ershov / Macintyre). ∎

**Theorem 2.3 (Brauer–Manin sufficiency).** For every number field K, the set BMO_K of projective geometrically integral K-varieties for which the Brauer–Manin obstruction is the only obstruction to the Hasse principle is Σ⁰₁-hard under many-one reductions. The same reduction shows that the set of X with "the étale-Brauer obstruction is the only one" is Σ⁰₁-hard.

*Proof.* By Proposition 2.1(ii), BMO(X'_U) ⟺ X'_U(K) ≠ ∅ ⟺ U(K) ≠ ∅. For the étale-Brauer version, (P3) gives X_K(A_K)^{ét,Br} ≠ ∅, and the étale-Brauer set is functorial for closed immersions in the same way (a torsor over X'_U restricts to a torsor over X_K, and its twists likewise), so X'_U(A_K)^{ét,Br} ⊇ X_K(A_K)^{ét,Br} ≠ ∅. ∎

**Remark 2.4 (upper bound for BMO).** BMO(X) ⟺ X(A_K)^{Br} = ∅ ∨ X(K) ≠ ∅. Since X(A_K) is compact and each α ∈ Br X gives a locally constant evaluation, X(A_K)^{Br} = ∅ if and only if X(A_K)^{B} = ∅ for some finite B ⊆ Br X. So BMO_K is Σ⁰₁ as soon as "X(A_K)^B = ∅" is decidable for a finite set B of Azumaya algebras given explicitly. That is known for surfaces (Kresch–Tschinkel, effectivity of Brauer–Manin obstructions) and is standard for algebras that are unramified over a computable model. We do not claim it in general. Under it, BMO_K is Σ⁰₁-complete.

**Corollary 2.5 (disconnected smooth form).** For every K, the set of smooth projective K-varieties (not necessarily connected) satisfying the Hasse principle is Σ⁰₁-complete: use Y ⊔ V_K in place of X_U.

## 3. Bounded dimension

The reduction U ↦ X_U does not bound dim X_U independently of U: Poonen's Y depends on the singular strata of Ū. Whether HP restricted to projective geometrically integral varieties of some fixed dimension is already Σ⁰₁-complete over K is left open here (Section 5, question 3).

## 4. Mazur counterexamples of least dimension

Let d_M(K, v) be the least dimension of a geometrically integral K-variety X with X(K) Zariski dense such that the closure of X(K) in X(K_v) has infinitely many connected components (v archimedean). The package MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField shows d_M(K, v) < ∞ for every K and v.

**Proposition 4.1.** d_M(K, v) ≥ 2 for every K and every archimedean v. More precisely, for every curve C over K and every place v (archimedean or not), the closure of C(K) in C(K_v) has finitely many connected components when v is archimedean, and is a finite union of points and of open subsets of C(K_v) (hence of finitely many K_v-analytic pieces up to cosets) when v is finite.

*Proof.* Pass to the normalisation C̃ → C (a finite map; images of finitely many components are finitely many components, and the finitely many K-points of the singular locus add finitely many points). Let C̃ be geometrically integral (otherwise C̃(K) is finite). Genus ≥ 2: C̃(K) is finite (Faltings). Genus 0 with a K-point: C̃ ≅ ℙ^1 and ℙ^1(K) is dense in ℙ^1(K_v), whose number of components is 1. Genus 1 with a K-point: C̃ = E is an elliptic curve, E(K) is a finitely generated subgroup of the compact Lie group (v archimedean) or compact v-adic Lie group (v finite) E(K_v), and its closure is a closed subgroup. A closed subgroup of a compact real Lie group has finitely many components; a closed subgroup of a one-dimensional compact v-adic Lie group is open or finite. ∎

**Proposition 4.2.** Let n_ℤ(K) be the least number of unknowns in an existential definition of ℤ in K (finite by (★)). Then d_M(K, v) ≤ n_ℤ(K) + 1 for every archimedean v.

*Proof.* Let W ⊆ 𝔸^{1+n} be the variety of the definition, π(W(K)) = ℤ. As in AbelianImagesAndDiophantineIntegersOverEveryNumberField, Proposition 2.1, some K-irreducible component V of the Zariski closure of W(K) is geometrically integral, has V(K) dense and π(V(K)) infinite, and π(V(K)) ⊆ ℤ. dim V ≤ n + 1. The closure of V(K) in V(K_v) maps by the continuous π into the closure of ℤ in K_v ⊆ ℂ, which is ℤ, a discrete set, and meets infinitely many values. Each connected component maps to one integer, so there are infinitely many components. ∎

The gap 2 ≤ d_M(K, v) ≤ n_ℤ(K) + 1 is open; in particular we do not know whether there is a surface counterexample over any number field.

## 5. Open questions

1. Smooth projective geometrically integral form of Theorems 2.2–2.3. The join is singular along the A_i, and the K-points of X_U lie on that singular locus, so Lang–Nishimura does not transport them to a resolution.
2. The exact upper bound for BMO_K in general (Remark 2.4).
3. Whether HP is Σ⁰₁-complete in some fixed dimension, and whether HP for surfaces (or for Châtelet-surface bundles over ℙ^1, Poonen's own family) is already undecidable.
4. d_M(K, v) = 2?

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130 and 2612.08971. B. Poonen, Existence of rational points on smooth projective varieties, JEMS 11 (2009) 529–543. B. Poonen, Insufficiency of the Brauer–Manin obstruction applied to étale covers, Ann. of Math. 171 (2010) 2157–2169. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, Intersections of two quadrics and Châtelet surfaces I, II (1987). A. Kresch, Y. Tschinkel, Effectivity of Brauer–Manin obstructions, Adv. Math. 218 (2008). G. Faltings (1983). Y. Manin (1971). Companion packages: MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField, AbelianImagesAndDiophantineIntegersOverEveryNumberField, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy.
