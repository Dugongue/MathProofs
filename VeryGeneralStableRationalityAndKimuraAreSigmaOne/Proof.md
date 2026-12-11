# Proofs: very general birational and motivic properties are Σ⁰₁

## 0. Conventions and rules used

**Explicit fields.** An *explicit algebraically closed field* is Ω_m := algebraic closure of ℚ(t_1,…,t_m), for m ≥ 0, so Ω_0 = ℚ̄.
- Elements are coded by minimal polynomials over ℚ(t) together with an isolating datum. Equivalently, we work inside a finite extension L/ℚ(t) given by a primitive element.
- Field operations and equality are decidable in every finitely generated extension of ℚ(t), so they are decidable in Ω_m.

**Explicit varieties.** An *explicit variety* over Ω_m is a finite list of homogeneous polynomials (projective case) or polynomials (affine case) with coefficients in Ω_m, together with finitely many affine charts for gluing.

**Rules used.**

(R1) *Effective commutative algebra* (Gröbner bases; standard bases in local rings). Over any finitely generated field of characteristic 0, the following are decidable:
- ideal membership and equality;
- dimension and irreducible and primary decomposition;
- whether a tuple of polynomials defines a morphism or a rational map between given varieties;
- whether two rational maps agree on a dense open set;
- the length of an Artinian local ring, and hence intersection multiplicities of properly intersecting cycles.

(R2) *Chow's moving lemma.* On a smooth quasi-projective variety, every cycle is rationally equivalent to one meeting a given cycle properly (Fulton, *Intersection Theory*, §11.4; Roberts).

(R3) *Specialization of cycles* (Fulton, Ch. 20, Prop. 20.3 and Example 20.3.5). Let X → T be a smooth projective family over a DVR or a smooth curve. Then the specialization CH*(X_η̄)_ℚ → CH*(X_s)_ℚ is compatible with:
- products,
- proper pushforward,
- flat and lci pullback.

Hence it is compatible with composition of correspondences and with the symmetric and alternating projectors.

(R4) *Specialization of birational types.*
- Rationality (Kontsevich–Tschinkel, Invent. Math. 217 (2019) 415–432): in a smooth projective family over a connected base in characteristic 0, if the geometric generic fibre is rational, every geometric fibre is rational.
- Stable rationality (Nicaise–Shinder, Invent. Math. 217 (2019) 377–413): the same statement holds.

(R5) *Bloch–Srinivas* (Amer. J. Math. 105 (1983)). For a smooth projective complex variety X, the following are equivalent:
- deg : CH₀(X_Ω′)_ℚ → ℚ is an isomorphism for a universal domain Ω′ ⊇ ℂ;
- there is N ≥ 1 with N·Δ_X = N·(X × pt) + Z in CH^d(X × X), with Z supported on D × X for a proper closed D ⊂ X.

For a surface with q = 0, Roitman's theorem shows that CH₀ has no torsion in degree 0. So "CH₀(S) = ℤ" is equivalent to the ℚ-version.

(R6) *Σ⁰₁-completeness.* Every true Σ⁰₁ sentence is provable in Robinson arithmetic Q, and hence in PA and ZFC.

## 1. Descent lemma

**Lemma 1.** Let Ω ⊂ ℂ be algebraically closed, and let X, Y be varieties over Ω. Then:
- (a) X_ℂ ≅ Y_ℂ implies X ≅ Y.
- (b) The same holds for birational, stably birational (X × ℙ^a ~ Y × ℙ^b), retract rational and unirational.
- (c) [X_ℂ] = [Y_ℂ] in K₀(Var_ℂ) implies [X] = [Y] in K₀(Var_Ω).
- (d) Let X be smooth projective. If a finite set of identities between cycles on products X^{a} × X^{b} holds in CH*(·_ℂ)_ℚ for cycles defined over Ω, then it holds in CH*(·)_ℚ over Ω.

*Proof.* Every witness is a finite amount of data defined over ℂ:
- for (a), a morphism and an inverse;
- for (b), rational maps and the identities they satisfy;
- for (c), a finite list of varieties V_j, closed subvarieties Z_j ⊂ V_j, and isomorphisms realising each equality of symbols in a relation [X_ℂ] − [Y_ℂ] = Σ n_j([V_j] − [Z_j] − [V_j∖Z_j]) in the free abelian group on isomorphism classes;
- for (d), subvarieties W_i of the relevant products and rational functions f_i ∈ ℂ(W_i)^× with Σ div(f_i) equal to the difference of the two sides.

All coefficients lie in a finitely generated Ω-algebra R ⊂ ℂ. Spread every object and every map over Spec R. Shrinking Spec R to a dense open U, we may assume the following over U:
- closed immersions stay closed immersions, with the given open complements;
- morphisms that are isomorphisms on the generic fibre are isomorphisms on every fibre;
- rational maps are defined on fibrewise dense opens, and the identities among them hold fibrewise;
- W_i is flat over U and f_i is a unit on a fibrewise dense open.

The set U(Ω) is nonempty, by the Nullstellensatz. The objects coming from X and Y are constant over U, because they are base changes from Ω. Specializing at s ∈ U(Ω) therefore gives a witness of the same kind over Ω. For (d), the specialized divisors are Σ div(f_i|W_{i,s}), by flatness and Fulton, Prop. 20.3. ∎

The converse implications hold by base change. So each of the properties in (a)–(d) holds over ℂ if and only if it holds over Ω.

## 2. Σ⁰₁ forms over explicit fields

**Theorem 2.** For explicit smooth projective X over Ω_m, each of the following is Σ⁰₁ in the code of X. By Lemma 1, each is equivalent to the same statement for X_ℂ, under any embedding Ω_m ⊂ ℂ.
1. X is rational, stably rational, retract rational, or unirational.
2. h(X) ∈ CHM(Ω_m)_ℚ is finite-dimensional in Kimura's sense.
3. X has a ℚ-decomposition of the diagonal in the sense of (R5).

*Proof.*

(1) Each property says that there exist:
- a finite extension L of ℚ(t), given by a primitive element;
- integers a, b;
- finitely many rational maps X_L × ℙ^a ⇢ ℙ^{d+a}, and so on, given by polynomials over L;

such that certain compositions agree with the identity, or are dominant, on a dense open set. Given the finite data, each such condition is decidable by (R1):
- dominance is checked by comparing the dimension of the image closure;
- agreement on a dense open set is checked by ideal membership after clearing denominators.

So the property is ∃(finite data)[decidable], which is Σ⁰₁.

(2) By Kimura (Math. Ann. 331 (2005)), h(X) is finite-dimensional if and only if there exist:
- an idempotent p ∈ CH^d(X × X)_ℚ;
- integers n, k ≥ 1;

such that Λⁿ(X, p) = 0 and Sym^k(X, Δ − p) = 0. Here d = dim X.

Write the conditions as identities of cycle classes on products of copies of X:
- p∘p = p;
- (p^{⊗n})∘e_n^{alt} = 0 in CH(Xⁿ × Xⁿ)_ℚ, where e_n^{alt} = (1/n!)Σ sgn(σ)Γ_σ;
- ((Δ − p)^{⊗k})∘e_k^{sym} = 0.

A composition β∘α = pr_{13*}(pr_{12}^*α · pr_{23}^*β) is computed as follows:
- choose representatives in proper position, which is possible by (R2);
- record the rational equivalences used to move them, as finite data;
- compute the intersection multiplicities by (R1);
- push forward, which is computable by (R1) via elimination and degree computations.

So each condition becomes "there exist representative cycles, moving data, and rational-equivalence data (subvarieties W_i and functions f_i) such that the resulting cycles agree on the nose". Given the data, this is a finite check. Hence the whole statement is Σ⁰₁.

The ℚ-coefficients are handled by clearing denominators: we search for an integer multiple of each identity.

(3) The argument is the same: we search for N, D, Z and the rational-equivalence data. ∎

## 3. Very general members

Let B be an irreducible variety over ℚ̄ and π : 𝒳 → B a smooth projective family defined over ℚ̄. Put m = trdeg ℚ̄(B), so ℚ̄(B) embeds in Ω_m. Let X_η̄ be the geometric generic fibre. It is an explicit variety over Ω_m, computable from the equations of 𝒳.

Call t ∈ B(ℂ) **ℚ̄-generic** if it lies on no proper closed subvariety of B defined over ℚ̄. The complement of the ℚ̄-generic points is a countable union of proper closed subsets, so the ℚ̄-generic points are very general.

**Theorem 3.** Let P be any property in Theorem 2.
- (i) For every ℚ̄-generic t: P(𝒳_t) holds if and only if P(X_η̄) holds.
- (ii) Hence "P holds for the very general member" is unambiguous, and it is equivalent to the Σ⁰₁ sentence S_P(𝒳) := "P(X_η̄)".
- (iii) Suppose P ∈ {rational, stably rational, Kimura-finite, ℚ-decomposition of the diagonal}. If P holds for the very general member, then P holds for every smooth member 𝒳_s, s ∈ B(ℂ).

*Proof.*

(i) A ℚ̄-generic t gives a field embedding ℚ̄(B) → ℂ, by evaluating functions at t. Extend it to an embedding σ : Ω_m → ℂ. Then 𝒳_t ≅ X_η̄ ⊗_σ ℂ. Apply Lemma 1 and base change.

(ii) By (i), either every ℚ̄-generic t has P or none does. Any "very general" set (the complement of a countable union of proper closed subsets) contains ℚ̄-generic points. So P holds for the very general member exactly when it holds for all ℚ̄-generic t, which by (i) is exactly S_P(𝒳). By Theorem 2, S_P(𝒳) is Σ⁰₁.

(iii) In each of the four cases, the locus B_P = {s ∈ B(ℂ) : P(𝒳_s)} is a countable union of closed algebraic subsets of B:
- For rationality this is Kontsevich–Tschinkel, and for stable rationality Nicaise–Shinder (R4).
- For Kimura finiteness and for the decomposition of the diagonal, use the standard Hilbert-scheme argument:
  - The witnesses are p, n, k and the rational-equivalence data, or N, D, Z and their data. Each bounded type of witness is parametrized by a relative Hilbert scheme over B, which has countably many components.
  - The set of s where a witness of a given type exists is constructible.
  - By (R3) it is closed under specialization: closures of witnesses specialize to witnesses, with the support condition D_s × X_s preserved when D_s ≠ X_s, as in Voisin's specialization argument with ℚ-coefficients.
  - A constructible set closed under specialization is closed.

If P holds for the very general member, then B_P is not contained in a countable union of proper closed subsets. By the Baire property of B(ℂ), one of the closed pieces is all of B, so P holds for every member. ∎

## 4. Cubic fourfolds and harvest

Let B ⊂ ℙ⁵⁵ be the open set of smooth cubic fourfolds and 𝒳 the universal family, both defined over ℚ. Write S_sr := S_{stably rational}(𝒳) and S_r := S_{rational}(𝒳).

**Theorem 4.**
- (a) Every smooth complex cubic fourfold is stably rational ⇔ the very general one is ⇔ S_sr. Similarly, everything is rational ⇔ S_r.
- (b) S_sr and S_r are Σ⁰₁ sentences.
- (c) The conjecture ¬S_sr, "the very general cubic fourfold is not stably rational", is Π⁰₁. If it is independent of ZFC, it is true. If it is false, then S_sr is a true Σ⁰₁ sentence, so S_sr is provable in Q, and ¬S_sr is refutable in PA.

*Proof.* (a) is Theorem 3(ii)+(iii). (b) is Theorem 2. (c) follows from (R6): if ¬S_sr were false, then S_sr would be true, hence provable, so ¬S_sr would not be independent. ∎

**Corollary 5.** Let 𝔉 be any family defined over ℚ̄, for example:
- K3 surfaces of a fixed degree 2d;
- quintic surfaces;
- a family of surfaces with p_g = q = 0, such as Godeaux or Barlow-type families.

Then "the very general member of 𝔉 has a Kimura-finite motive" and "the very general member satisfies Bloch's conjecture" are Σ⁰₁ sentences. If either one is independent of ZFC, it is false.

**Theorem 6 (global conjectures).**
- (i) Kimura's conjecture over ℂ is equivalent to a Π⁰₂ sentence. Here Kimura's conjecture says that h(X) is finite-dimensional for every smooth projective complex X.
- (ii) Bloch's conjecture for all complex surfaces with p_g = q = 0 is equivalent to a Π⁰₂ sentence.

*Proof.* Let X be smooth projective over ℂ. It is defined over a finitely generated field F = ℚ̄(B) ⊂ ℂ, and X ≅ X_η̄ ⊗_σ ℂ for the spread 𝒳 → B and an embedding σ. By Lemma 1, KF(X) ⇔ KF(X_η̄). Every explicit variety over some Ω_m occurs this way. So:
- Kimura's conjecture ⇔ ∀ codes c of explicit smooth projective varieties over explicit Ω_m: KF(c).
- This is ∀∃ with a decidable matrix, by Theorem 2, hence Π⁰₂.

For (ii), the predicate "c codes a surface with p_g = q = 0" is decidable: compute h^0(K) and h^1(O) by (R1) and coherent cohomology algorithms. Then (ii) has the form ∀c(p_g = q = 0 → ∃ decomposition data), which is Π⁰₂. ∎

**Remark 7 (conditional, announced input ¬R4).** Katzarkov–Kontsevich–Pantev–Yu (arXiv 2508.05105) announce that the very general cubic fourfold is not rational. In that world, S_r is a false Σ⁰₁ sentence. This says nothing new about S_sr: the expected world is ¬R4 ∧ ¬SR4, and SR4 ∧ ¬R4 is not excluded by anything we know.

**Remark 8 (countable-union obstacle).** Let T := "every smooth cubic fourfold defined over ℚ̄ is stably rational". This is Π⁰₂ (∀ ℚ̄-points ∃ witness).
- S_sr ⇒ T, by Theorem 3(iii).
- The converse is not known. By Nicaise–Shinder, the stably rational locus is a countable union of closed subsets of B. Such a union can contain all of B(ℚ̄) without being all of B, for example the union of all ℚ̄-points.
- So a proof of T would not settle SR4. A refutation of T would refute SR4.

## 5. Killed in this family (K0, prior art)
- **KF ∧ ¬BL inconsistent.** Kimura (2005) together with Guletskii–Pedrini, "Finite-dimensional motives and the conjectures of Beilinson and Murre", K-Theory 30 (2003): Kimura finiteness of h(S) implies Bloch's conjecture for p_g = 0 surfaces S.
- **Σ⁰₁ form of the generic Weil Hodge conjecture.** Already proved in the programme's package HodgeSandwichAndUniformWitnessReductions (Theorem B7).
- **Hodge ∧ Mumford–Tate ⇒ Tate for abelian varieties.** Classical (see Moonen's survey on the Mumford–Tate conjecture).
