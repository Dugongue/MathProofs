# Every extension problem is a retraction onto the 2-sphere, prime by prime

> **Status.** Informal written proofs, self-checked, for review. The literature search was light.

## 0. Results

Earlier work in this repository (ManinThresholdCompanions/LocalExtension.md, UniformTargetCompilerCP2/PositiveCompletion.md, BilinearArithmeticAndTopology/FiniteCutoffLocalization.md) shows that the Hasse principle for maps into Y holds exactly in the decidable range of dimensions. It leaves open the profinite extension problem beyond two-stage rational towers, and uniformity in the dimension. This note settles both, by turning every extension problem, into any target and in any dimension, into a four-dimensional problem about S² with the same answer at every prime and over Z.

**Notation.** Y is a finite simply connected simplicial complex, (X, A) a finite simplicial pair, f : A → Y simplicial. Let R be one of:
- Z;
- a localization of Z (including Z_(p) and Q);
- Z_p;
- Ẑ = ∏ Z_p.

Y_R is Y itself, its localization, its p-completion, or its profinite completion ∏ Y_p^ respectively. "f extends over R" means that A → Y → Y_R extends over X.

**Theorem 1 (universality of S², prime by prime).** From (Y, X, A, f) one can compute a finite simply connected 4-complex X′, a wedge of 2-spheres with 4-cells attached, with a distinguished sphere S² ⊂ X′, such that for **every** R above the following are equivalent:
1. f extends over X into Y_R;
2. S² → (S²)_R extends over X′ (for R = Z: S² is a retract of X′ up to homotopy, hence a retract);
3. there is z ∈ H²(X′; R) with z|_{S²} the generator and z ∪ z = 0.

For fixed Y and a fixed bound on dim X, the reduction runs in polynomial time.

**Theorem 2 (completing is decidable).** There is one algorithm which, given any (Y, X, A, f) with Y simply connected and no bound on dimension, decides whether f extends into Y_p^ for every prime p. Equivalently, it decides whether f passes every test by a space with finite homotopy groups. There is also one which, given p as well, decides extension into Y_p^.

**Theorem 3 (localizing is not).** Given Bhargava–Burungale (arXiv 2611.16130), it is c.e.-complete to decide whether f extends into Y_(p) for every prime p, and also for a single fixed p, and also into Y_Q. This holds already for Y = S² and the 4-complexes of Theorem 1.

So the two standard meanings of "solvable at every prime" have opposite status. The four conditions

 integral ⟹ all Z_(p) ⟹ all Z_p and Q ⟹ all Z_p

are pairwise inequivalent for Y = S², dim X = 4 (§5). Below N(Y) all four agree (repo).

---

## 1. Polynomial cochains

Let Int(Z^a) be the ring of polynomials in a variables with rational coefficients that take integer values on Z^a. It is free with basis the products of binomial coefficients, and Int(Z^{a+b}) = Int(Z^a) ⊗ Int(Z^b). It is closed under composition. Every R in §0 is closed under these polynomials: for localizations and Z_p this is the integrality of binomial coefficients (for Z_p, by density), and Ẑ is a product.

C^n(Δ^m; R) denotes normalized simplicial cochains and Z^n the cocycles. As m varies, Z^n(Δ^•; R) is K(R, n), C^n(Δ^•; R) is contractible, and δ : C^n → Z^{n+1} is a surjection of simplicial groups, so a Kan fibration.

**Numerical towers.** A numerical tower T is a finite list of steps. Step i has a degree n_i ≥ 2 and a normalized cocycle κ_i of degree n_i + 1 on the previous stage, given by an integer-valued polynomial. An m-simplex of T is a list b_i ∈ C^{n_i}(Δ^m; Z) with

 δb_i = κ_i(b_1, …, b_{i−1}).

- Each stage is a principal fibration with fibre K(Z, n_i), being a pullback of C^{n_i} → Z^{n_i+1}. So T is Kan and simply connected.
- With a linear section s of δ on cochains of Δ^m, b_i = sκ_i + z_i with z_i a free cocycle. So T_m is identified with a lattice, by numerical polynomials in both directions. Int(T_m) denotes the numerical polynomials in these coordinates, equivalently restrictions of numerical polynomials in the b_i.
- T(R) is defined by the same equations with cochains in R. The identity δκ_i = 0 holds on a lattice, hence identically, hence over R. So T(R) is again a tower of principal fibrations, with fibres K(R, n_i).
- For a finite ordered simplicial complex X, simplicial maps X → T(R) are tuples b_i ∈ C^{n_i}(X; R) with δb_i = κ_i(b). These are **polynomial equations** in finitely many unknowns in R. Clearing the denominators of κ_i changes nothing, since R is torsion-free.

**Lemma 1.** For every numerical tower T, the inclusion of polynomial cochains Int(T_•) → C^•(T; Z) = Fun(T_•, Z) induces an isomorphism on cohomology. Hence so does Int(T_•) ⊗ Z/m → C^•(T; Z/m).

This is known in substance: Ekedahl (2002), Toën (Corollaire 3.4 of the paper cited by Horel), Horel (Prop. 4.3 of arXiv 2211.02349) for K(Z, n). Here is a proof.

*Proof.* Both sides are complexes of torsion-free groups. The cone C is torsion-free. If C ⊗ F_p is acyclic for all p, then multiplication by each p is bijective on H(C), so H(C) = H(C ⊗ Q). All spaces have finite type, so H(C^•(T;Z) ⊗ Q) = H^•(T; Q). It is therefore enough to show that I_F(T) := Int(T) ⊗ F → C^•(T; F) is a quasi-isomorphism for each prime field F. The second claim follows from the first by tensoring a quasi-isomorphism of torsion-free complexes. One fact is used repeatedly: a linear simplicial homotopy between maps of simplicial lattices induces a cochain homotopy on I_F, by pulling polynomials back along it. A contractible simplicial lattice, or an equivalence of simplicial lattices, has such homotopies by Dold–Kan.

*(a) K(Z, 1).* Here K(Z,1)_m = Z^m, and I_F is the cobar complex of the coalgebra I = Int(Z) ⊗ F. Its cohomology is Cotor_I(F, F). The sequence 0 → F → I → I → 0, with second map f(x) ↦ f(x+1) − f(x), is exact because C(x,k) ↦ C(x,k−1), and is a resolution by cofree comodules. So the cohomology is F, F in degrees 0, 1, the latter spanned by the cocycle x. This agrees with H^•(S¹; F).

*(b) From K(Z, n) to K(Z, n+1).* Put E = C^n(Δ^•; Z), K = Z^n(Δ^•; Z), B = Z^{n+1}(Δ^•; Z). The (k+1)-fold fibre product of E over B is E × K^k. For each m the augmented complex I_F(B_m) → I_F(E_m) → I_F(E_m × K_m) → … is contractible, using a linear section of E_m → B_m; the same holds for all functions. So both sides are computed by double complexes with k, m ≥ 0. In the column k, I_F(E × K^k) has cohomology H(I_F(K))^{⊗k}, by contractibility of E and Künneth, and the function side has H^•(K; F)^{⊗k}, by Künneth and finite type. These agree by induction. The spectral sequences are in the first quadrant, so they converge, and the totals agree.

*(c) One step T′ → T with fibre K = K(Z, n).* Let X_{p,q} be the set of pairs (σ, b) with σ ∈ T_p, b ∈ C^n(Δ^p × Δ^q; Z), δb = pr^*κ(σ). It is the set of maps Δ^p × Δ^q → T′ lying over σ∘pr. Consider the double complexes I_F(X_{p,q}) and Fun(X_{p,q}, F).
- Fix q. Restriction to vertex 0 of Δ^q and pullback along the projection are inverse up to simplicial homotopy between p ↦ X_{p,q} and T′; the homotopy precomposes with a contraction Δ^q × Δ¹ → Δ^q and is linear in b. So the cohomology in p is that of I_F(T′), respectively T′, for every q, with all q-faces acting as the identity. Hence the totals compute H(I_F(T′)) and H^•(T′; F).
- Fix p. Subtracting pr^*sκ(σ) trivializes the torsor compatibly with q, so X_{p,•} ≅ T_p × K^{Δ^p}. The lattices K and K^{Δ^p} are linearly equivalent. (The trivializations at different p differ by translations by elements z(σ) ∈ Z^n(Δ^p), polynomial in σ. These act trivially on cohomology in q, since a linear choice of cocycle on Δ^p × Δ¹ restricting to 0 and z(σ) gives a homotopy.) So the first page is I_F(T_p) ⊗ H^t(I_F(K)), respectively Fun(T_p, F) ⊗ H^t(K; F), where finite type of K is used. The second page is H^s(I_F(T)) ⊗ H^t(I_F(K)), respectively H^s(T; F) ⊗ H^t(K; F).

By induction over the steps and by (a), (b), the second pages agree. The spectral sequences are first quadrant, so the totals agree. ∎

## 2. Every target has a numerical model

Order the vertices of Y and regard Y as a simplicial set.

**Lemma 2.** For every d ≥ 2 there are a numerical tower T and a simplicial map e : Y → T that is d-connected (bijective on π_j for j < d, surjective on π_d). Both can be computed from Y and d.

*Proof of existence.* Start with T a point, for which e is 2-connected. Suppose e is n-connected, 2 ≤ n < d. By relative Hurewicz G = π_{n+1}(T, Y) = H_{n+1}(T, Y), it is finitely generated, and H^{n+1}(T, Y; G) = Hom(G, G). Let k be the identity class. Let T′ be the homotopy fibre of k : T → K(G, n+1), with the lift of e given by the relative part of k. The fibre of e has π_n = G as its lowest group; it maps to the fibre K(G, n) of T′ → T by an isomorphism on π_n. So Y → T′ has n-connected fibre, that is, it is (n+1)-connected.

It remains to make T′ numerical. Split G into cyclic summands.
- *Summand Z.* By Lemma 1 the class in H^{n+1}(T; Z) has a numerical representative κ. Changing the representative by a coboundary δw changes the trivialization on Y by e^*w, so the relative class is (κ, c_Y) with c_Y ∈ C^n(Y; Z) and δc_Y = e^*κ up to a sign convention. Adjoin c with δc = κ, and send Y to c = c_Y.
- *Summand Z/m.* By Lemma 1 mod m, represent the class by u mod m with u ∈ Int(T_{n+1}) and δu = mκ. Then κ is a numerical cocycle. The trivialization on Y lifts to c_Y ∈ C^n(Y; Z) and b_Y ∈ C^{n+1}(Y; Z) with δc_Y = m b_Y − e^*u; it follows that δb_Y = e^*κ. Adjoin two steps: b of degree n+1 with δb = κ, then c of degree n with δc = mb − u (a cocycle). Send Y to (b_Y, c_Y). Here b is determined by c, so the new simplices are the pairs (t, c) with δc ≡ −u(t) mod m. Reducing c mod m maps this onto the fibration with fibre K(Z/m, n) classified by −u, and the kernel on fibres is mC^n(Δ^•; Z), which is contractible. So it is the homotopy fibre of the class.

*Computability.* Enumerate candidate pairs (T, e). The conditions on κ_i are polynomial identities, and e is finitely many cochains on Y satisfying finitely many equations. Since T and Y are simply connected, d-connectedness means H_j(T, Y; Z) = 0 for j ≤ d. The towers have effective homology (iterated principal fibrations with computable k-invariants; Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv 1211.3093, §3, after Sergeraert), so this is decidable. By existence the search halts. ∎

**Lemma 3.** Let d ≥ 2 and dim X ≤ d, let (T, e) be as in Lemma 2, and let R be as in §0. Then f extends over R iff e∘f extends to a simplicial map X → T(R).

*Proof.* The natural map T → T(R) is the localization, respectively p-completion.
- Localization: by the long exact sequences and five lemma up the tower, π_*(T(R)) is R-local and π_*(T) ⊗ R → π_*(T(R)) is an isomorphism.
- R = Z_p: up the tower π_j(T(Z_p)) is a finitely generated Z_p-module, because abstract homomorphisms between such modules are Z_p-linear; so these groups are p-complete. The map K(Z, n) → K(Z_p, n) is a mod p homology isomorphism, because Z_p/Z is a Z[1/p]-module. So T → T(Z_p) is a mod p homology isomorphism by Serre's spectral sequence. Hence it is the p-completion.
- R = Ẑ: T(Ẑ) = ∏ T(Z_p).

So e induces Y_R → T(R). This is again d-connected: on finitely generated groups localization and completion are exact, and π_j(Y_R) = π_j(Y) ⊗ R. (For Ẑ take products.) Its fibre is (d−1)-connected, so the obstructions to lifting an extension X → T(R) to Y_R relative to A lie in H^{j+1}(X, A; π_j) with j ≥ d, which vanish. Conversely compose with Y_R → T(R). Finally T(R) is Kan, so a homotopy extension of a simplicial map on A can be made simplicial. ∎

Given f : A → Y, order the vertices of A so that f is weakly monotone, and extend the order to X. Write Σ for the system

 b_i ∈ C^{n_i}(X), b_i|_A = (ef)^*b_i, δb_i = κ_i(b),

with denominators cleared. It is an integer polynomial system, and by Lemma 3

 **f extends over R ⟺ Σ(R) ≠ ∅, for every R at once.** (∗)

For fixed Y, d the tower is fixed and Σ is written in polynomial time.

## 3. Proof of Theorem 1

Take d = max(2, dim X) and Σ as in (∗). Evaluate Σ by addition and multiplication gates with constants 0, ±1; large constants are built by doubling. This gives quadratic equations q_j(1, x_1, …, x_N) = 0, with q_j an integral quadratic form in x_0, …, x_N with bounded coefficients and boundedly many terms, whose solutions over any R correspond to Σ(R). Replace q_j by 2q_j, which has an integral symmetric matrix S_j.

Let X′ be the wedge of spheres S²_0, …, S²_N with one 4-cell for each j, attached by

 Σ_i (S_j)_{ii} η_i + Σ_{i<k} (S_j)_{ik} [ι_i, ι_k] ∈ π_3(∨ S²).

Then H²(X′; R) = R^{N+1}, H³(X′; R) = 0, H⁴(X′; R) = R^{#j}, and (z ∪ z)_j = ± z^T S_j z. So there is z with z_0 = 1 and z ∪ z = 0 iff Σ(R) ≠ ∅, which is 1 ⟺ 3.

For 2 ⟺ 3, use the tower T = {(z, b) : z ∈ Z², b ∈ C³, δb = z ∪ z}. It is the third Postnikov stage of S², so S² → T is 4-connected, and Lemma 3 applies in dimension 4. A homotopy class X′ → T(R) is a class z with z ∪ z = 0 together with a lift, which is unique since H³(X′; R) = 0. On S²_0 the class is determined by z|_{S²_0}. So an extension exists iff z exists.

X′ has a finite triangulation containing S²_0 as a subcomplex, of polynomial size because the attaching maps come from finitely many templates with bounded coefficients. ∎

## 4. Proofs of Theorems 2 and 3

*Theorem 2.* By (∗), f extends into every Y_p^ iff Σ has a solution in Z_p for every p. Ax (*Solving diophantine problems modulo every prime*, 1967; *The elementary theory of finite fields*, 1968) gave an algorithm for exactly this, and for a given p. The tests by spaces F with finite homotopy groups: all of them are passed iff A → Ŷ extends over X, where Ŷ is Sullivan's completion, by the compactness argument in PositiveCompletion.md (the sets of extending classes are finite); and Ŷ = ∏ Y_p^ for simply connected finite Y. ∎

*Theorem 3.* Membership: f extends into Y_(p) iff Σ(Z_(p)) ≠ ∅, which is c.e. For all p at once: search for one rational solution; it lies in Z_(p) for all p outside a finite set, and for each p in that set search for a solution in Z_(p). This halts iff all Σ(Z_(p)) are nonempty.

Hardness: deciding whether a projective variety V, given by homogeneous integer polynomials g(x) = 0, has a rational point is equivalent to Hilbert's tenth problem over Q (Poonen 2009; also ManinThresholdCompanions), so it is c.e.-complete given Bhargava–Burungale. Use the system g(x) = 0, Σ a_i x_i = 1 in unknowns x, a. A rational point of V, scaled to a primitive integer vector, gives a solution over Z. Conversely a solution over Q gives x ≠ 0, a rational point of V. So over Z, every Z_(p), and Q, solvability is the same as V(Q) ≠ ∅. Feed this system to §3. ∎

Note that this instance family is undecidable over Z too, and that over Z_p its solvability means V(Q_p) ≠ ∅, which is decidable.

## 5. The four conditions differ, for S² in dimension 4

Feed these one-variable equations to §3.
- All Z_(p), not Z: (2x − 1)(3x − 1) = 0.
- All Z_p and Q, not all Z_(p): (2x − 1)(x² − 17) = 0. The root 1/2 serves Q and every odd p. At p = 2, 17 ≡ 1 mod 8 is a square in Z_2, but neither root lies in Z_(2).
- All Z_p, not Q: (x² − 2)(x² − 17)(x² − 34) = 0.

## 6. Consequences

- S² is the hardest target in every column at once. For each fixed Y and dimension bound, integral, prime-local, rational, p-complete and profinite extension into Y each reduce in polynomial time, by the **same** map, to the corresponding problem for S² in dimension 4. Every failure of the Hasse principle for maps, in any target, already occurs for a retraction of a 4-complex onto S².
- The set of locally (profinitely) solvable but integrally unsolvable instances is, uniformly in all Y and dimensions, the intersection of a decidable set with a Π⁰₁ set. The existing repo result makes it Π⁰₁-complete at each N(Y) < ∞.
- Extending scalars to the reals in criterion 3 (z ∈ H²(X′; ℝ), z|_{S²} = generator, z² = 0) gives a ∃ℝ-complete problem, by the same quadratic systems. This is stated for X′ only; no identification of "Y_ℝ" for general Y is claimed.

## 7. What is cited, what is not proved, prior art

**Cited, not reproved.** Effective homology of Postnikov towers (arXiv 1211.3093), used only for computability of (T, e); Ax's algorithm (statement seen in quotations from the 1968 paper, proof not checked); Bousfield–Kan and Sullivan completion; Poonen 2009; Bhargava–Burungale (Theorem 3 only). Theorems 1 and 2 use none of the recent preprints.

**Not proved.** No complexity bound for Theorem 2 (only decidability). No claim that the reduction preserves numbers of homotopy classes of extensions. Theorem 3 is for S² (and uniformly); for a general fixed non-H target one would need hardness over the number field attached to its pairing. Non-simply-connected targets are not treated.

**Prior art.** Polynomial cochains and integral models: Ekedahl, *On minimal models in integral homotopy theory* (2002), models homotopy types by simplicial free abelian groups and numerical maps, which is the existence part of Lemma 2 in another form; Toën; Horel (arXiv 2211.02349); Kubrak–Shuklin–Zakharov (arXiv 2308.01110). Horel was searched for decidability or Diophantine statements and has none. In this repo: decidability of the profinite problem at the cutoff and for two-stage targets, non-uniformly and modulo an unwritten substitution; the example (x²−2)(x²−17)(x²−34); the encoding of quadratic systems into S² (from Čadek et al., arXiv 1302.2370). New as far as found: (∗) for all targets and all R at once, Theorem 1, Theorem 2 in full generality, and the contrast between Theorems 2 and 3. The literature search was three web queries plus the repo index; hexagonmath.org was reached only through web search, which returned nothing from it.

**Weakest step.** Lemma 1(c) and its use in Lemma 2 for torsion summands (choosing a numerical representative and keeping the relative class). The computability clause of Lemma 2 also rests on a citation.
