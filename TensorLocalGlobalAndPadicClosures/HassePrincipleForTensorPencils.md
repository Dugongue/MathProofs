# Tensor pencils of format 2×8×8 that are locally isomorphic everywhere but not over Q

## Headline

Two explicit integer tensors of format 2 × 8 × 8 (matrix pencils x·I − y·C with C the companion matrix of t⁸ − 68, resp. t⁸ − 1088) are isomorphic over ℝ, over every ℚ_p, over every ℤ_p with p odd and over every 𝔽_p, but are not isomorphic over ℚ. Together with a proof that the Hasse principle holds for all 2 × m × n tensors with min(m,n) ≤ 3, this gives the first failure of the Hasse principle for rational tensor isomorphism in a format with a side of length two, where the repository had shown 2 × 2 × 2 satisfies Hasse and 2 × m × n is in polynomial time.

Scope check. Two neighbouring questions are already settled in the repository and are not repeated here. The repository note RingTensorFallout (Arithmetic) proves that every rational 2 × 2 × 2 cube satisfies Hasse, and that integral 2 × 2 × 2 genera are unbounded. The repository note MatrixCongruenceAndPrimeGenera (GENUS), with its side-six precedent DickeAndIsomorphismMethods, covers Hasse failures for geometrically diagonal tensors (étale algebras), which first occur at side six. The 2 × m × n polynomial-time algorithm is in the repository note RationalTensorIsomorphismPencilsAndQuaternions. That note does not treat local–global questions. Every failure known in the repository before this report needs all three sides at least 6.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Regular 2 × n × n pencils with squarefree determinant f are isomorphic over a field F iff the binary forms f are GL₂(F)-equivalent up to a scalar | PROVED |
| 2 | Over a field F of characteristic 0, x⁸ − b y⁸ and x⁸ − b′ y⁸ are projectively equivalent iff b′/b ∈ F*⁸ or b b′ ∈ F*⁸ | PROVED |
| 3 | T₆₈ ≇ T₁₀₈₈ over ℚ, yet T₆₈ ≅ T₁₀₈₈ over ℝ, every ℚ_p, every ℤ_p (p odd) and every 𝔽_p | PROVED |
| 4 | For 2 × m × n tensors over ℚ: Hasse holds if min(m,n) ≤ 3 and fails if min(m,n) ≥ 8. More generally, Hasse fails in every a × b × c format with a ≥ 2 and b, c ≥ 8, and in every higher-order format containing such a sub-format | PROVED |
| 5 | Hasse for 2 × m × n with 4 ≤ min(m,n) ≤ 7 | OPEN (conjectured to hold) |

Conventions. A tensor T ∈ F^a ⊗ F^b ⊗ F^c is acted on by GL_a × GL_b × GL_c (ordinary isomorphism). Over a commutative ring R, "isomorphic over R" means equivalent under GL_a(R) × GL_b(R) × GL_c(R) after extending scalars. The Hasse principle for a format says that two rational tensors isomorphic over ℝ and over every ℚ_p are isomorphic over ℚ.

A 2 × m × n tensor with mode-1 slices A₁, A₂ is identified with the pencil P_T(x,y) = xA₁ + yA₂. An isomorphism (g, P, Q) acts as P_{T′}(x,y) = P · P_T((x,y)gᵗ) · Qᵗ. The mode-1 matrix g substitutes linearly in (x,y), and P, Q give strict equivalence.

### 1. Pencils with squarefree determinant

**Theorem 1.** Let F be a field and T, T′ 2 × n × n tensors whose pencils have determinants f, f′ that are nonzero and squarefree in F[x,y]. Then T ≅_F T′ iff there are g ∈ GL₂(F) and λ ∈ F* with f′(x,y) = λ f((x,y)g).

*Proof.* (⇒) Take determinants in P_{T′} = P · P_T((x,y)gᵗ) · Qᵗ. Then f′ = det P · det Q · f∘gᵗ.

(⇐) Replace T by its image under (g, I, I). Its pencil has determinant λ⁻¹f′, so we may assume f′ = λf. Both pencils are regular. Their homogeneous invariant factors d₁ | … | d_n multiply to the determinant up to a scalar. If some d_i with i < n were nonconstant, then d_i·d_n would divide the determinant, and d_i | d_n would give a square factor. So the invariant factors of both pencils are (1, …, 1, f) up to scalars, and regular pencils have no minimal indices.

By the Kronecker–Weierstrass theorem, two pencils are strictly equivalent over F iff they have the same minimal indices and the same homogeneous invariant factors (Gantmacher, *The Theory of Matrices*, Vol. II, Ch. XII, Theorems 2–5). Those proofs use only rational operations, and the regular part reduces to similarity after a linear change of (x,y), which is available over any infinite field. Over a finite field the regular case with invertible first slice is similarity of A₁⁻¹A₂ (rational canonical form). That suffices below, because our first slice is I. ∎

### 2. The octic forms

**Theorem 2.** Let F have characteristic 0, b, b′ ∈ F*, and f_b = x⁸ − b y⁸. Then f_{b′} = λ f_b∘g for some g ∈ GL₂(F), λ ∈ F* iff b′/b ∈ F*⁸ or b b′ ∈ F*⁸.

*Proof.* (⇐) If b′ = b c⁸, then f_b(x, cy) = f_{b′}. If b b′ = c⁸, then f_b(cy, x) = c⁸y⁸ − b x⁸ = −b f_{b′}.

(⇒) Let Ω ⊇ F be algebraically closed and write z = x/y. The roots of f_b in ℙ¹(Ω) form R_b = βμ₈ with β⁸ = b, and similarly R_{b′} = β′μ₈. The Möbius map μ induced by g sends R_{b′} onto R_b, so the scaling σ(z) = z/β conjugates it to an element of H = Stab_{PGL₂(Ω)}(μ₈).

H is finite, since a Möbius map is determined by the images of three points. H contains the dihedral group D₈ = {z ↦ ζz, z ↦ ζ/z : ζ ∈ μ₈} of order 16. By Klein's classification over an algebraically closed field of characteristic 0 (e.g. A. Beauville, *Finite subgroups of PGL₂(K)*, Contemp. Math. 522, 2010), H is cyclic, dihedral, A₄, S₄ or A₅.

- H is not cyclic, because it contains the non-abelian D₈.
- A₄, S₄ and A₅ have no element of order 8.
- So H = D_m with 16 | 2m. Its elements outside the rotation subgroup C_m are involutions, so z ↦ ζ₈z lies in C_m. A generator τ of C_m commutes with this rotation of order 8. Hence τ preserves its fixed-point set {0, ∞}. It cannot swap 0 and ∞, since it is not an involution, so τ(z) = ωz with ω a primitive m-th root of unity. Because τ preserves μ₈, ω ∈ μ₈ and m | 8.

Hence H = D₈. The Möbius maps R_{b′} → R_b are therefore exactly z ↦ ζ(β/β′)z and z ↦ ζββ′/z for ζ ∈ μ₈.

μ comes from g ∈ GL₂(F). In the first case g is proportional to diag(c, 1) with c = ζβ/β′. The proportionality constant equals the (2,2) entry, so it lies in F, hence c ∈ F and c⁸ = b/b′. In the second case g is proportional to the antidiagonal matrix with entries c, 1, where c = ζββ′. Again c ∈ F, and c⁸ = bb′. ∎

### 3. An explicit failure of the Hasse principle in format 2 × 8 × 8

Let C_b be the companion matrix of t⁸ − b, with C_b e_i = e_{i+1} for i < 8 and C_b e₈ = b e₁. Let T_b ∈ ℤ² ⊗ ℤ⁸ ⊗ ℤ⁸ be the tensor with slices I₈ and −C_b. Its pencil is xI − yC_b, with determinant f_b = x⁸ − b y⁸, which is squarefree for b ≠ 0. All entries lie in {0, 1, −1, −b}.

**Theorem 3.** Take b = 68 and b′ = 16·68 = 1088.

1. T₆₈ ≇ T₁₀₈₈ over ℚ.
2. T₆₈ ≅ T₁₀₈₈ over ℝ and over ℚ_p for every prime p, including p = 2.
3. T₆₈ ≅ T₁₀₈₈ over ℤ_p, and hence over ℤ/p^kℤ, for every odd prime p.
4. T₆₈ ≅ T₁₀₈₈ over 𝔽_p for every prime p.

*Proof.*

(1) By Theorems 1 and 2, an isomorphism over ℚ would require 16 ∈ ℚ*⁸ or 68·1088 = 2⁸·17² ∈ ℚ*⁸. The first fails because v₂(16) = 4. The second fails because v₁₇ = 2.

(2) At ℝ, 16 = (√2)⁸. Let p be odd. Then one of 2, −2, −1 is a square mod p, and x⁸ − 16 = (x² − 2)(x² + 2)(x² − 2x + 2)(x² + 2x + 2) has a simple root mod p. The roots of the last two factors are ±1 ± i. By Hensel's lemma (p ∤ 2·16) the root lifts to s ∈ ℤ_p* with s⁸ = 16. So b′/b ∈ ℚ_p*⁸.

At p = 2: 17 ≡ 1 (mod 16), and (1 + 4ℤ₂)⁴ = 1 + 16ℤ₂ (on 1 + 4ℤ₂ the 2-adic logarithm is an isomorphism onto 4ℤ₂, and fourth powers correspond to multiplication by 4). So 17 = w⁴ with w ∈ ℤ₂, and bb′ = 2⁸·17² = (2w)⁸ ∈ ℚ₂*⁸.

Theorems 1 and 2 over ℚ_v (characteristic 0) then give the isomorphisms.

(3) Let p be odd and s ∈ ℤ_p* as in (2). Apply g = diag(1, s) in mode 1. This turns xI − yC₆₈ into xI − y(sC₆₈). The matrices sC₆₈ and C₁₀₈₈ each make ℤ_p⁸ a cyclic ℤ_p[t]-module with cyclic vector e₁. For sC₆₈ the iterates of e₁ are e₁, se₂, …, s⁷e₈, a ℤ_p-basis because s is a unit. Both have characteristic polynomial t⁸ − 1088, so both modules are ≅ ℤ_p[t]/(t⁸ − 1088). Hence there is P ∈ GL₈(ℤ_p) with P(sC₆₈)P⁻¹ = C₁₀₈₈, and (g, P, P⁻ᵗ) is an isomorphism over ℤ_p.

(4) For p odd, reduce (3) mod p. For p ∈ {2, 17}, both b and b′ are ≡ 0 mod p, so the two tensors reduce to the same tensor. ∎

**Remarks.**

- Both tensors are concise: the mode-1 flattening has rank 2, and the other flattenings have rank 8 because of the slice I₈. For concise tensors of equal format, restriction X ⪯ Y in the sense of the textbook *Arithmetic Tensor Geometry Done Right* (Definition 1.2) forces all three maps to be invertible. So T₆₈ ⪯ T₁₀₈₈ holds over every completion but fails over ℚ: restriction also violates the Hasse principle.
- Every cut rank (Ch. 2, Definition 2.1) of the two tensors agrees over every field. The planar measurements of Chapter 6 are evaluated on complex tensors, and the two tensors are isomorphic over ℂ, so those measurements agree as well. No invariant in Parts I–II of that textbook separates them. The obstruction is the global Grunwald–Wang phenomenon: 16 is an 8th power everywhere except at 2, and the inversion symmetry z ↦ c/z repairs the place 2.

### 4. Hasse for side-two formats: what holds and what fails

**Theorem 4.**

- (a) The Hasse principle holds for 2 × m × n tensors over ℚ whenever min(m,n) ≤ 3.
- (b) It fails for 2 × m × n whenever min(m,n) ≥ 8.
- (c) It fails for every a × b × c format with a ≥ 2 and b, c ≥ 8.
- (d) It fails for every order-d format (d ≥ 4) having three modes of dimensions at least 2, 8, 8.

*Proof of (b)–(d).* Pad T₆₈ and T₁₀₈₈ with zeros into the larger format, and add modes of dimension 1 for higher order. Isomorphisms over each completion extend block-diagonally. Conversely, suppose the padded tensors are isomorphic over ℚ. Each mode map carries the span of the image of the corresponding flattening of one tensor onto that of the other. By conciseness these spans are the original coordinate subspaces, so the restricted maps give an isomorphism T₆₈ ≅ T₁₀₈₈ over ℚ, which contradicts Theorem 3. Modes of dimension 1 contribute only scalars, which can be absorbed.

*Proof of (a).* Let T, T′ be isomorphic over ℝ and every ℚ_p, with r ≤ min(m,n) ≤ 3, where r is the size of the regular part.

**Reduction to point configurations.**

- Minimal indices do not change under field extension, since they are defined by ranks of rational matrices built from the slices. They are also invariant under substitutions g ∈ GL₂. So T and T′ have the same minimal indices.
- By the Kronecker–Weierstrass theorem, T ≅_F T′ iff the minimal indices agree and there are g ∈ GL₂(F) and c_i ∈ F* with d′_i = c_i·(d_i∘g) for all homogeneous invariant factors d₁ | … | d_r. The substitution g preserves each block type L_ε and transforms the invariant factors by composition.
- Encode the chain (d_i) up to scalars by its type function on ℙ¹(ℚ̄): τ(P) = (v_P(d₁), …, v_P(d_r)). Its support S is the zero set of d_r. τ is Galois-invariant, and conversely a Galois-invariant type function defines a chain over ℚ up to scalars, since ℚ is perfect.
- The weight is Σ_P |τ(P)| = Σ_i deg d_i = r ≤ 3, so |S| ≤ 3.
- An equivalence over a field F is a Möbius map in PGL₂(F) carrying τ′ to τ. Since PGL₂(F) is the group of Gal(F̄/F)-fixed points of PGL₂(F̄) (Hilbert 90), it suffices to find a Galois-equivariant Möbius map over ℚ̄.

**Cases.**

- |S| = 0. There is nothing to prove.
- |S| = 1. The single point is Galois-fixed, hence rational. The same holds for S′, and the two types agree because they agree locally. PGL₂(ℚ) is transitive on ℙ¹(ℚ).
- |S| = 2, distinct types. Each point is Galois-fixed, hence rational. PGL₂(ℚ) is 2-transitive on rational points.
- |S| = 2, equal types. S is either two rational points or a conjugate pair defined over a quadratic field ℚ(√d), and likewise S′ with some d′. A local equivalence at v carries S′ to S compatibly with Gal(ℚ̄_v/ℚ_v). Hence d/d′ is a square in every ℚ_v, with d = 1 meaning "rational pair", and therefore a square in ℚ. So both pairs are rational, which is handled as before, or both are conjugate pairs over the same field K. In the second case, a non-rational point of ℙ¹(K) is [α : 1] with α = a + e√d and e ≠ 0. For α′ = a′ + e′√d, the affine map z ↦ (e/e′)(z − a′) + a has rational coefficients, sends α′ ↦ α, and sends the conjugate of α′ to the conjugate of α.
- |S| = 3. Every type has weight 1, so all types are equal and S is the Galois set of a cubic étale algebra E. Local equivalence gives E′ ⊗ ℚ_v ≅ E ⊗ ℚ_v for all v.

**Lemma (cubic local–global).** If E, E′ are cubic étale ℚ-algebras with E ⊗ ℚ_p ≅ E′ ⊗ ℚ_p for almost all p, then E ≅ E′.

*Proof.* Let L/ℚ be Galois and split both algebras, G = Gal(L/ℚ), and X, X′ the 3-element G-sets of embeddings. At unramified p, Frob_p has the same cycle type on X and X′. By Chebotarev every element of G is a Frobenius, so the permutation characters are equal. G-sets of size 3 with equal permutation characters are isomorphic:

- The number of orbits is the average of the character.
- Three orbits: both are trivial.
- Orbits of sizes 1 + 2: the index-2 stabilizer is {g : χ(g) = 3} in both.
- One orbit: if the image in S₃ is C₃, the stabilizer is the kernel {g : χ(g) = 3}. If the image is S₃, the stabilizers are preimages of conjugate subgroups of S₃.

∎

Choose a Galois-equivariant bijection β : S′ → S. The unique Möbius map M ∈ PGL₂(ℚ̄) with M|_{S′} = β exists by sharp 3-transitivity. M is Galois-fixed, because σ(M) also restricts to σβσ⁻¹ = β. So M ∈ PGL₂(ℚ). This proves (a). ∎

## What is new relative to the sources

1. Theorem 1 is a direct packaging of Kronecker–Weierstrass. It is not new as mathematics, but it is the bridge used here.
2. The determination of the D₈ symmetry and the exact equivalence criterion for x⁸ − b y⁸ is elementary and probably known in invariant theory. It is not in our files or in the textbook.
3. New: the first Hasse failure for rational tensor isomorphism in a format with a side of length two, explicit with integer entries and isomorphic modulo every prime. It shows that the positive 2 × 2 × 2 theorem of the repository note RingTensorFallout does not extend to all side-two formats.
4. New: Hasse holds for 2 × m × n with min(m,n) ≤ 3 (this extends the repository's 2 × 2 × 2 theorem) and fails from min(m,n) = 8 on, with padding to all larger three- and higher-order formats. The positive part is elementary.

## Enumeration-only data

These are C++ sanity checks (the program octic_checks.cpp and its output octic_checks.out sit beside this report). They are not used in any proof.

- For all 148,932 odd primes p < 2·10⁶, 16 is an 8th power mod p.
- A 2-adic fourth root w of 17 was lifted mod 2⁶²: w⁴ ≡ 17, (2w)⁸ ≡ 68·1088, and f₆₈(2wy, x) ≡ −68 f₁₀₈₈(x,y) coefficientwise mod 2⁶².
- For the 76 odd primes p < 400 with p ≠ 17, a root s of s⁸ = 16 mod p exists and (sC₆₈)⁸ = 1088·I mod p.

## Open questions

1. **(Threshold.)** Does the Hasse principle hold for rational 2 × m × n tensors when 4 ≤ min(m,n) ≤ 7? By §4 this is a local–global question for Galois-stable typed configurations of total weight ≤ 7 in ℙ¹ up to PGL₂. Their stabilizers are cyclic, dihedral D_k with k ≤ 7, A₄ or S₄, and none has an element of order 8. Every class in Sha¹(ℚ, A) lies in Sha¹_ω(G, A), the classes that are trivial on every cyclic subgroup. Conjecture: Sha¹_ω vanishes for all these (G, A), so the exact threshold is 8. The step missing is a case analysis of Sha¹_ω(G, A) for these groups with arbitrary Galois actions. The mixed-prime case needs care: when A contains C₆, the 2-part and 3-part of the class could be killed on different cyclic subgroups. For the hexagon configuration this is excluded, because the Galois action preserves the two classes of reflections.
2. What is the minimal *total* format (a, b, c) over ℚ with a Hasse failure? Currently 2 × 8 × 8 (128 entries) is the smallest known by entry count. 3 × 3 × 3 is untested.
3. Are T₆₈ and T₁₀₈₈ isomorphic over ℤ₂? If not, are they integrally separated only at 2?
4. Over a number field F containing √2, √−2 or i, 16 is a global 8th power and this example collapses. Is there an F-analogue built from the Grunwald–Wang special case over F?
