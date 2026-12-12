# Finite-fold definitions of the integers in every number field: proofs

Status: written proof, not independently audited.

## 0. Setting, inputs and two lemmas

K is a number field, d = [K:ℚ], O_K its ring of integers.

**Existential definitions.** An existential definition of S ⊆ K is an affine K-variety Y ⊆ A^{1+k} with the first coordinate π: Y → A¹ such that S = π(Y(K)). (A system of polynomial equations with parameters in K is of this form.) The definition is *finite-fold* if Y(K) ∩ π^{-1}(s) is finite for every s, and *bounded-fold* if these sets have a uniform bound N.

**Witness closure.** Let Z(Y) be the Zariski closure of Y(K) in Y, with irreducible components Z_1, …, Z_m. Since Z_i ⊆ Y is closed, Z_i(K) ⊆ Y(K). Since the closure of a finite union is the union of closures, Z_i(K) is Zariski dense in Z_i for every i.

**Lemma 0.1.** A K-irreducible variety Z with Z(K) Zariski dense is geometrically irreducible.

*Proof.* Otherwise the geometric components are permuted transitively by Galois, and every K-point lies in the intersection of a component with its conjugates, a proper closed subset. ∎

**Thin sets** (Serre, *Topics in Galois Theory*, Ch. 3). Ω ⊆ A¹(K) is thin if it is contained in a finite union of finite sets and sets φ(C(K)) with C an irreducible curve and φ: C → A¹ dominant of degree ≥ 2. A finite union of thin sets is thin.

**Lemma 0.2.** Let C be an irreducible K-curve with C(K) infinite and φ: C → A¹ nonconstant. Then φ(C(K)) is thin unless the normalisation C̃ is K-isomorphic to ℙ¹ and φ has degree 1, in which case φ(C(K)) contains all but finitely many elements of K.

*Proof.* C(K) infinite gives C geometrically irreducible (Lemma 0.1). K-points of C off the finitely many singular points lift to C̃(K). If deg φ ≥ 2, the image is thin by definition. If deg φ = 1, then φ̃: C̃ → ℙ¹ is an isomorphism, and C̃(K) → C(K) is bijective off finitely many points. ∎

**Lemma 0.3.** ℤ, ℕ, and every subset of ℤ containing an infinite arithmetic progression are not thin in A¹(K).

*Proof.* Serre, *Topics*, Prop. 3.2.1: if Ω ⊆ A¹(ℚ) is thin as a subset of A¹(K), it is thin as a subset of A¹(ℚ). A thin subset of A¹(ℚ) contains O(N^{1/2}) integers of absolute value ≤ N (Serre, *Topics*, Thm. 3.4.4, the integral form of Hilbert irreducibility). An infinite arithmetic progression has ≫ N such elements. ∎

**Confirmed inputs** (Alpöge et al., Dec 2026, confirmed).
- (LV) Statement 25, Lang–Vojta part: for a projective variety X over a finitely generated field of characteristic 0, a boundary D, and a finite set T of places containing the archimedean ones, if (X, D) is of log general type then there is a proper closed G ⊊ X such that the (O_T, D)-integral points off G are finite. In particular the (O_T, D)-integral points are not Zariski dense.
- (UM) Statement 22: a curve of genus g ≥ 2 over a number field F of degree d has at most Ack(11, g + d + 5) F-points.
- (UT) Statement 32 (or Merel's theorem): #E(K)_tors ≤ T(d) for every elliptic curve E over K.

## 1. Theorem A

**Theorem A.** Let S ⊆ O_K be infinite and not thin, and S = π(Y(K)). Then some component Z of Z(Y) satisfies:
1. dim Z ≥ 2, π|_Z nonconstant, π(Z(K)) not thin;
2. for every smooth projective model Z̃ of Z on which π extends to a morphism π̃: Z̃ → ℙ¹ and D := (π̃^*∞)_red has normal crossings, (Z̃, D) is not of log general type; hence κ(Z̃) < dim Z;
3. Z is not birational to an abelian variety.

*Proof of 1.* S = ⋃_i π(Z_i(K)). Zero-dimensional components have finite images. For a curve component Z_i, π|_{Z_i} is constant (finite image) or Lemma 0.2 applies. The cofinite case is impossible, since π(Z_i(K)) ⊆ S ⊆ O_K and O_K does not contain a cofinite subset of K. So every component of dimension ≤ 1 has thin image. As S is not thin, some component Z of dimension ≥ 2 has π(Z(K)) not thin. ∎

*Proof of 2.* Z is geometrically integral by Lemma 0.1. Choose Z̃, π̃, D as stated; they exist by resolution of singularities and of the indeterminacy of π on a projective closure. Let U ⊆ Z be the dense open subset over which Z̃ → Z̄ is an isomorphism. Then Z(K) ∩ U is dense in Z̃.

Spread everything out over O_T, where T is a finite set of places containing the archimedean ones, chosen so that π̃ extends to a morphism of smooth projective O_T-models 𝒵 → ℙ¹_{O_T} and 𝒟 is the closure of D. For z ∈ (Z(K) ∩ U) and a place v ∉ T, π(z) ∈ O_K gives π(z) ∈ O_v, so the reduction of π̃(z) mod v is not ∞, and therefore the reduction of z mod v does not lie on 𝒟. So every such z is an (O_T, D)-integral point of Z̃. These points are Zariski dense. By (LV), (Z̃, D) is not of log general type, i.e. K_Z̃ + D is not big. Since D ≥ 0, κ(Z̃) ≤ κ(K_Z̃ + D) < dim Z. ∎

*Proof of 3.* Suppose Z is birational to an abelian variety A over K, of dimension n ≥ 2. π becomes a rational function f on A. Since A contains no rational curves, f is defined off codimension ≥ 2 and has a polar divisor P ≥ 0 on A. By part 1, f is nonconstant, so P ≠ 0.

*Case P big.* Let μ: Z̃ → A be a log resolution of the indeterminacy of f. Every μ-exceptional prime divisor E_j has discrepancy ≥ 1 over the smooth A, so K_Z̃ ≥ Σ E_j. Also D ⊇ P̃, the strict transform of P_red. Hence K_Z̃ + D ≥ P̃ + Σ E_j. Some multiple of P̃ + Σ E_j dominates μ^*P_red, which is big. So K_Z̃ + D is big, contradicting part 2.

*Case P not big.* On an abelian variety an effective divisor that is not big is the pull-back P = q^*P' along a quotient q: A → A' = A/B with B of positive dimension (the identity component of K(O(P)) acts on P by translation). Since q_*O_A = O_{A'}, H⁰(A, O(mP)) = q^*H⁰(A', O(mP')), so f = g ∘ q for a rational function g on A'. If dim A' = 0, f is constant, which is impossible. If dim A' ≥ 1, let Σ ⊆ A'(K) be the image under q of the points of Z(K) at which the birational map Z ⇢ A is defined and an isomorphism. Σ is Zariski dense in A', and g(σ) ∈ O_K for every σ ∈ Σ.

So (A', g, Σ) satisfies the same hypotheses as (A, f, Z(K)), and the polar divisor P' of g is nonzero. If P' is big, the argument of the big case, applied on a log resolution of g on A', gives a pair of log general type with dense integral points Σ, contradicting (LV). If P' is not big, factor again through a quotient of smaller dimension.

The dimension drops at each step, so the process ends with dim A' = 1 or with a big polar divisor. If dim A' = 1, A' is an elliptic curve and P' ≠ 0 is ample, so (A', P'_red) is a punctured genus-one curve and is of log general type. Its integral points are then finite by (LV), or by Siegel's theorem, contradicting the density of the infinite set Σ. ∎

**Remark 1.4.** Part 2 uses only the integrality of the defined coordinate. It applies to any existential definition of any infinite, non-thin subset of O_K, finite-fold or not. Together with the archimedean result of DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined (no domination by ℙ^m × A with A(K) dense), it describes the non-thin witness components of every definition of ℤ in K.

## 2. Theorem B

**Theorem B.** Assume the definition is finite-fold, and that the component Z of Theorem A has dimension 2. Let π̃: Z̃ → ℙ¹ be as in Theorem A.2. Then:
1. π̃ has geometrically connected fibres, and its generic fibre is a smooth, geometrically integral curve of genus g ≥ 1;
2. if g ≥ 2, every s outside a finite set satisfies #(Y(K) ∩ π^{-1}(s) ∩ Z) ≤ Ack(11, g + d + 5) + c, where c is a constant depending only on Z;
3. if g = 1, the same holds with bound T(d) + c. Moreover, for infinitely many s ∈ S the fibre Z̃_s is a genus-one curve with a K-point whose Jacobian has rank 0.

In both cases the definition is bounded-fold on Z.

*Proof of 1.* Take the Stein factorisation Z̃ → B' → ℙ¹, with B' a smooth projective curve over K and h: B' → ℙ¹ finite of degree e. Every z ∈ Z(K) maps to a point of B'(K), so π(Z(K)) ⊆ h(B'(K)). If e ≥ 2 this set is thin, contradicting Theorem A.1. So e = 1, and the fibres are connected. The generic fibre is normal and geometrically connected in characteristic 0, hence geometrically integral. It is smooth, so all but finitely many fibres Z̃_s are smooth of genus g.

Suppose g = 0. Let U be as in the proof of Theorem A.2. Z(K) ∩ U is dense, so its π-values form an infinite set; choose such an s with Z̃_s smooth and Z̃_s ⊄ Z̃ ∖ U. (Only finitely many fibres are excluded: the singular ones and the fibres contained in the proper closed set Z̃ ∖ U.) Z̃_s is a smooth conic with a K-point, so Z̃_s ≅ ℙ¹_K and Z̃_s(K) is infinite. Z̃_s ∩ U is a dense open subset of Z̃_s, so it has infinitely many K-points, all lying in Z(K) ⊆ Y(K) over s. This contradicts finite fold. So g ≥ 1. ∎

*Proof of 2.* Let E_bad be the finite set of s with Z̃_s singular or contained in Z̃ ∖ U. Write Z ∖ U = Γ ∪ V, where Γ is the union of the irreducible curves of Z ∖ U dominating A¹ and V is a finite union of points and of curves lying over finitely many s. Let c be the sum of the degrees of the components of Γ over A¹; this bounds the points of Γ in any one fibre. For s ∉ E_bad and outside the finitely many values under V, the points of Y(K) ∩ Z over s lie in (Z̃_s ∩ U)(K) ∪ (Γ ∩ π^{-1}(s))(K). The first set is contained in Z̃_s(K), with Z̃_s a smooth curve of genus g ≥ 2 over K, so it has at most Ack(11, g + d + 5) elements by (UM). The second has at most c. The finitely many excluded s have finitely many witnesses each, by finite fold. ∎

*Proof of 3.* Take s as in (2), and suppose Z̃_s(K) ≠ ∅. Then Z̃_s is a genus-one curve with a K-point, so Z̃_s ≅ E_s := Jac(Z̃_s). If E_s(K) were infinite, then (Z̃_s ∩ U)(K), which is cofinite in Z̃_s(K), would be infinite, contradicting finite fold. So E_s(K) is finite: it is its torsion subgroup, and #Z̃_s(K) ≤ T(d) by (UT). The bound follows as in (2).

The π-values of Z(K) ∩ U are infinite and lie in S. All but finitely many of them are values s ∉ E_bad with Z̃_s(K) ≠ ∅, and for those E_s has rank 0. ∎

## 3. Corollary C and the Π⁰₂ question

**Corollary C.** Suppose ℕ (or ℤ) has a finite-fold existential definition in K. Then every such definition has a witness component Z with:
- dim Z ≥ 2;
- π(Z(K)) not thin;
- (Z̃, π̃^*∞) not of log general type;
- Z not of general type and not birational to an abelian variety.

If dim Z = 2, then π̃ is a genus ≥ 1 fibration over the integer line with uniformly bounded fold on Z.

*Proof.* Theorems A and B with S = ℕ or ℤ (Lemma 0.3). ∎

**How this sits against the Π⁰₂ question.** Inf_K ≤_m Inf_ℤ holds unconditionally (InfinitelyManySolutionsOverNumberFieldsReduceToTheIntegers). The converse, Inf_ℤ ≤_m Inf_K, follows from a finite-fold definition of ℤ in K (InfinitelyManyRationalPointsOnProjectiveHypersurfacesIsEquivalentToTheAffineProblemOverEveryNumberField, §3). Corollary C says what such a definition must contain. A surface witness must be a genus ≥ 1 fibration with dense π-integral points and bounded fold. On a genus-one fibration this needs infinitely many integers s whose fibres have rank-0 Jacobians and a point, with the points of these finite fibres Zariski dense. The confirmed statements bound each fibre but say nothing about ranks or Ш (see the round-seven analysis of the genus-one layer). So they do not supply such a fibration. The question stays open.

**What is not claimed.** No finite-fold definition is excluded. Higher-dimensional witness components are only constrained by Theorem A. Whether finite fold implies bounded fold there is open.
