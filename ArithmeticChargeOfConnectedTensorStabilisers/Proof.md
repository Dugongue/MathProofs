# Arithmetic charge of connected tensor stabilisers in characteristic zero: proofs

Status: informal, for review. Written proof, not independently audited. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

## 0. Setting

K is a field of characteristic 0. From §3 on it is a number field given by a power basis. A tensor is a bilinear map T : V × W → Z over K, and GL^3 = GL(V) × GL(W) × GL(Z) acts on it. G = Stab(T) ⊆ GL^3 is a linear algebraic group over K. It is smooth because char K = 0, and G(K) = Aut(T). Let δ : GL^3 → G_m^3 be the determinant triple. Put S = δ(G), the closed image, a diagonalisable subgroup of G_m^3, with S^0 its identity component. Put N = ker(δ|_G), G^0 the identity component of G, and N_0 = ker(δ|_{G^0}).

**Determinant coset membership (DCM).** Given T, an ordinary transporter g_0 : T → T′ and a target triple δ* ∈ (K^×)^3, decide whether some transporter T → T′ has determinant triple δ*. This holds iff c := δ*·δ(g_0)^{-1} ∈ δ(G(K)). TI_SL is the case δ* = (1, 1, 1), once an ordinary transporter is known. Search for g_0 is a separate problem; see §6.

The charge group C_T(K) = (K^×)^3/δ(G(K)) is an extension of the geometric part (K^×)^3/S(K) by the arithmetic part S(K)/δ(G(K)) ≅ ker(H^1(K, N) → H^1(K, G)). This is the decomposition of the Lang-descent package. Over a finite field Lang's theorem reduces H^1 to component groups. Here we work over fields where it does not.

## 1. The geometric part is linear algebra in characteristic 0

**Theorem 1.** Let char K = 0. Then Lie(S^0) = {(tr A, tr B, tr C) : (A, B, C) ∈ Der(T)} ⊆ K^3, where Der(T) = {(A, B, C) ∈ gl(V) × gl(W) × gl(Z) : C T(x, y) = T(Ax, y) + T(x, By)}. This subspace is defined over Q. Let Λ^0 = {λ ∈ Z^3 : ⟨λ, Lie S^0⟩ = 0}, the characters of G_m^3 that vanish on S^0. Then Λ^0 is computable in deterministic polynomial time. If c ∈ δ(G(K)), then c^λ is a root of unity in K of order dividing [S : S^0] for every λ ∈ Λ^0. Over Q this means c^λ = ±1.

*Proof.* In characteristic 0 the stabiliser is smooth, so Lie(G) is the infinitesimal stabiliser Der(T). Hence Lie(G^0) = Der(T) (sign conventions for the covariant action change A, B into −A^T, −B^T and do not affect the statement). δ|_{G^0} : G^0 → S^0 is surjective and separable, so dδ maps Lie G^0 onto Lie S^0, and dδ = (tr, tr, tr). A subtorus of a split torus is determined by its Lie algebra X_*(S^0) ⊗ K, which is a rational subspace. Hence Λ^0 = (Lie S^0)^⊥ ∩ Z^3 is found by linear algebra. Finally S/S^0 is finite of order e and λ is trivial on S^0, so (c^λ)^e = 1. ∎

*Contrast with characteristic p.* There Der(T) can strictly contain the Lie algebra of the reduced stabiliser, so this computation of S^0 is not available. Characteristic 0 is genuinely easier for the geometric part.

## 2. One query decides multiplicative circuits with real signs

**Data.** M/K is a finite Galois extension given by a multiplication table, with Γ = Gal(M/K) given as K-linear matrices, and [M : K] ≤ poly. A *multiplicative circuit* on slots 1, …, N has three kinds of constraints:

- product constraints x_c = x_a x_b, for distinct ordered triples (a, b, c);
- twist constraints x_b = σ(x_a), for distinct triples (a, b, σ) with σ ∈ Γ (self-loops a = b allowed);
- constant constraints x_a = m_a with m_a ∈ M^×;

and *sign constraints* (a, F, ι, w): F is a subfield of M with embedding ι, w is a real place of F, and the constraint says x_a ∈ ι(F) and ι^{-1}(x_a) >_w 0.

A solution is x ∈ (M^×)^N satisfying all constraints.

**Theorem 2.** There is a deterministic polynomial-time map from a circuit to a pair of 3-tensors over K that are isomorphic iff the circuit has a solution. Sign constraints require K to be a number field, and all other parts work over any field.

*Construction.* All the systems below have a fixed signature and are compiled by the field-independent fixed-signature compiler (Futorny–Grochow–Sergeichuk 2019, Theorem 1.1; see the compiler check in the norm-chain package).

1. *Slots.* Let U = M^N be an algebra with a marked generator θ_N = (θ, θ + 1, …, θ + N − 1). The components have distinct minimal polynomials, so θ_N generates U. Let Z = M^N with the action U × Z → Z by componentwise multiplication.
2. *Products.* The bilinear map π : Z × Z → Z has c-component π(z, z′)_c = Σ_{(a,b,c)} z_a z′_b.
3. *Twists.* The linear map τ : Z → Z has b-component τ(z)_b = Σ_{(a,b,σ)} σ(z_a).
4. *Constants.* The source system carries the mark vector μ with μ_a = 1 at constant-constrained slots and 0 elsewhere. The target system carries μ′ with μ′_a = m_a.
5. *Signs.* For the k-th sign constraint (a_k, F_k, ι_k, w_k), pick a_k' ∈ F_k^× positive at w_k and negative at every other real place of F_k. This is computable in polynomial time by real root isolation for the minimal polynomial of a primitive element, followed by rational interpolation. Let q_k = ⟨1, 1, a_k', a_k'⟩ = ⟨⟨−1, −a_k'⟩⟩, a 2-fold Pfister form over F_k. Let U′ = ∏_k F_k with a marked generator (chosen with distinct minimal polynomials per factor), W = ∏_k F_k^4 and Z′ = ∏_k F_k, both with the U′-action. Add the K-bilinear map b : W × W → Z′ given by b_k = the F_k-bilinear polar form of q_k, and the K-linear map ι : Z′ → Z sending the k-th line into slot a_k by ι_k.

The source and target systems are identical except for the marks μ versus μ′.

*Proof.* Let Φ be an isomorphism. φ_U preserves the multiplication of U and fixes the generator θ_N, so φ_U = id. Likewise φ_{U′} = id. Hence φ_Z is U-linear: φ_Z = multiplication by some x = (x_a) ∈ (M^×)^N. Similarly φ_{Z′} = (s_k) ∈ ∏ F_k^×, and φ_W is ∏F_k-linear.

- π: x_c Σ z_a z′_b = Σ x_a x_b z_a z′_b. Take z supported at a single slot a and z′ at a single slot b. Only the term (a, b, c) survives in component c, so x_c = x_a x_b.
- τ: take z supported at a. Then component b gives x_b Σ_σ σ(z) = Σ_σ σ(x_a) σ(z) for all z ∈ M, the sum running over the σ with (a, b, σ) a constraint. Distinct automorphisms are linearly independent over M (Dedekind), so x_b = σ(x_a) for each such σ.
- Marks: x_a μ_a = μ′_a gives x_a = m_a.
- ι: φ_Z ∘ ι = ι ∘ φ_{Z′} gives x_{a_k} = ι_k(s_k) ∈ ι_k(F_k).
- b: b_k(φ_W u, φ_W u′) = s_k b_k(u, u′). So φ_W restricted to F_k^4 is an F_k-similitude of q_k with multiplier s_k, and s_k ∈ G(q_k), the group of similitude multipliers.

For a Pfister form, G(q_k) = D(q_k), the set of nonzero represented values (Pfister; Lam, *Introduction to Quadratic Forms over Fields*, Ch. X). And s ∈ D(q_k) iff q_k ⊥ ⟨−s⟩ is isotropic. By Hasse–Minkowski this is a local question. A 5-dimensional form is isotropic at every finite and complex place. At a real place w′ ≠ w_k, q_k has signature (2, 2) and is isotropic. At w_k, q_k is positive definite, so the form is isotropic iff s >_{w_k} 0. Hence G(q_k) = {s ∈ F_k^× : s >_{w_k} 0}. So x is a solution.

Conversely, given a solution, put φ_U = id and φ_{U′} = id, φ_Z = x, φ_{Z′} = s with s_k = ι_k^{-1}(x_{a_k}), and φ_W = a similitude of each q_k with multiplier s_k, which exists by the description of G(q_k). Every map is intertwined. ∎

**Corollary 2a.** The following are special cases with one query each:

- norm conditions c ∈ N_{L/K}(L^×), through N(y) = ∏_σ σ(y);
- multinorm conditions c ∈ ∏_i N_{L_i/K}(L_i^×);
- any system of Galois-monomial equations ∏_{σ,k} σ(y_k)^{e_{σ,k}} = m with exponents written in binary (negative exponents through inverse slots y y′ = 1, and powers by repeated squaring);
- the same with positivity of chosen monomials at chosen real places.

The norm-chain gadget is the special case of a single path.

## 3. The connected part of the charge over a number field

Let K be a number field. In characteristic 0, G^0 = U ⋊ L over K, where U is the unipotent radical and L is a Levi subgroup (Mostow). Choose a z-extension 1 → P → L̃ → L → 1. Here P is a central quasi-trivial torus and the derived group L̃′ is simply connected (Milne–Shih 1982, Prop. 3.1). Let D̃ = L̃/L̃′, a K-torus, and δ̃ : D̃ → G_m^3 the character through which δ restricted to L̃ factors. Characters vanish on the derived group, so δ̃ exists. For each real place v of K let H_v = image(L̃(K_v) → D̃(K_v)).

**Theorem 3.** δ(G^0(K)) = δ̃( { d ∈ D̃(K) : d ∈ H_v for every real place v } ). Moreover each H_v is cut out by finitely many sign conditions: there are characters χ_{v,1}, …, χ_{v,m} of D̃ defined over K_v ≅ R such that H_v = {d : χ_{v,j}(d) > 0 for all j}.

*Proof.* (1) Unipotent transparency. G^0(K) = U(K) L(K), and δ is trivial on U because U has no nontrivial characters. So δ(G^0(K)) = δ(L(K)).

(2) z-extension. H^1(K, P) = 0, because P is a product of Weil restrictions R_{E/K} G_m (Shapiro and Hilbert 90). So L̃(K) → L(K) is onto, and δ(L(K)) = δ(L̃(K)) = δ̃(image(L̃(K) → D̃(K))).

(3) The image. The exact sequence of pointed sets L̃(K) → D̃(K) → H^1(K, L̃′) shows that d lies in the image iff ∂d = 1. L̃′ is simply connected. By the Hasse principle of Kneser, Harder and Chernousov, H^1(K, L̃′) → ∏_{v real} H^1(K_v, L̃′) is bijective. The connecting maps commute with localisation, so ∂d = 1 iff ∂_v d = 1 for every real v, iff d ∈ H_v for every real v.

(4) Shape of H_v. L̃(R) → D̃(R) is a surjective homomorphism of algebraic groups, hence a submersion on real points. Its image is therefore an open subgroup and contains the identity component D̃(R)^0. The character lattice of D̃ over R is a lattice for the group of order 2. Every such lattice is a direct sum of copies of Z, Z_− and Z[C_2] (Diederichsen, Reiner). Hence D̃_R ≅ G_m^α × (S^1)^β × (R_{C/R} G_m)^γ, and π_0(D̃(R)) = {±1}^α is detected by the signs of the α real characters of the split factor. A subgroup of {±1}^α is an intersection of kernels of characters of {±1}^α. These characters are products of coordinate signs, i.e. signs of products of real characters. ∎

**Corollary 3a.** If G^0 is solvable, then L is a maximal K-torus R of G^0 and δ(G^0(K)) = δ(R(K)), with no sign conditions. If K is totally imaginary, there are no sign conditions in any case.

**Theorem 3′ (one query for the connected part).** Suppose the following explicit data are given:

- a Galois extension M/K of polynomial degree splitting D̃, with Γ = Gal(M/K) explicit;
- the Γ-lattice X = X^*(D̃) ≅ Z^r, given by integer matrices A(σ);
- the integer vectors of δ̃;
- for each real place v of K, a place w of M above v with complex conjugation c_w, and the characters χ_{v,j} ∈ X^{c_w}.

Then membership c ∈ δ(G^0(K)) is decided by one TI query over K.

*Proof.* D̃(K) = Hom_Γ(X, M^×). With a Z-basis χ_1, …, χ_r of X, a point is a tuple y = (y_i = χ_i(d)) ∈ (M^×)^r satisfying σ(y_i) = ∏_k y_k^{A(σ)_{ik}} for σ ∈ Γ. The coordinates of δ̃(d) are monomials in y, constrained to equal c_1, c_2, c_3. For d ∈ D̃(K) and χ fixed by c_w, the value χ(d) lies in the fixed field F_w = M^{⟨c_w⟩}, and w restricts to a real place of F_w. The condition χ_{v,j}(d) > 0 at v is a sign constraint (slot, F_w, w). All of these are circuit constraints, so Theorem 2 applies. ∎

**Corollary 3b (full DCM relative to components).** Let Π_K = image(G(K) → π_0(G)(K)), and let g_γ ∈ G(K) be representatives. Then c ∈ δ(G(K)) iff c·δ(g_γ)^{-1} ∈ δ(G^0(K)) for some γ ∈ Π_K. Given the data of Theorem 3′ and the representatives, DCM is decided with |Π_K| TI queries.

*What is computable unconditionally.* The following are deterministic polynomial time: Der(T), its solvable radical, the nilpotent ideal of the unipotent radical, a Levi subalgebra (linear equations), Λ^0 (Theorem 1), and the Lie algebra of the central torus of L. Not shown computable in general:

- the splitting field of D̃ (its degree can be exponential, as for Galois closures of generic fields);
- the sign subgroups H_v;
- the set Π_K and its representatives.

## 4. Local–global structure

**Theorem 4.** Let K be a number field.

(a) For every place v, the local arithmetic charge S(K_v)/δ(G(K_v)) is finite.

(b) Let A_T = S(K) ∩ ⋂_v δ(G(K_v)), the triples attained locally everywhere. Then A_T/δ(G(K)) ≅ Ш_T := ker( Ш^1(K, N) → H^1(K, G) ), a finite group. The same holds with G^0, N_0 in place of G, N.

(c) Hence the charge of T satisfies the Hasse principle (a triple attained locally everywhere is attained globally) iff Ш_T = 1.

*Proof.* (a) S(K_v)/δ(G(K_v)) injects into H^1(K_v, N), which is finite for a linear algebraic group over a local field of characteristic 0 (Borel–Serre). (b) c ∈ S(K) lies in δ(G(K_v)) iff ∂_v c = 1. So c ∈ A_T iff ∂c ∈ Ш^1(K, N), and ∂c always maps trivially to H^1(K, G). Conversely every class in Ш_T is ∂c for some c ∈ S(K), by exactness, and such a c lies in A_T. Two elements of S(K) have the same ∂ iff they differ by δ(G(K)). Ш^1(K, N) is finite (Borel–Serre). ∎

**Examples.**

- *Field multiplication tensors.* For L/K Galois the relevant condition is the norm condition (norm-chain package, Theorem 2), and Ш_T is the Hasse-norm defect (K^× ∩ ∏_v N(L_v^×))/N(L^×). It is trivial for cyclic L (Hasse norm theorem). It is Z/2 for Tate's biquadratic Q(√13, √17), where c = 25 is a local norm everywhere but not a global norm.
- *Rigid tensors* (n×n×n, G = {(aI, bI, cI) : abc = 1}). Then N ≅ μ_n × μ_n, H^1(K, G) = H^1(K, G_m^2) = 0, and Ш_T = Ш^1(K, μ_n)^2. This is trivial except in the Grunwald–Wang special case, where Ш^1(K, μ_n) has order 2 (e.g. K = Q(√7), n = 8, where 16 is an 8th power at every place but not in K). So on rigid tensors the special-linear charge satisfies the Hasse principle exactly outside the Grunwald–Wang case.

**Proposition 5 (real place).** Over R: δ(G(R)) ⊇ S^0(R) ∩ R_{>0}^3. The arithmetic charge S(R)/δ(G(R)) embeds in {±1}^3 (order ≤ 8): every class is a sign pattern. Over a number field K, Theorem 3 shows that real places contribute exactly sign conditions on characters of D̃.

*Proof.* δ(G(R)^0) is a connected subgroup of S^0(R) of full dimension, so it equals S^0(R)^0. For t ∈ R_{>0}^3 the conditions t^λ = ζ (λ in the character lattice of the quotient by S) force ζ = 1, so S(R) ∩ R_{>0}^3 = S^0(R) ∩ R_{>0}^3 is a linear subspace in logarithmic coordinates, hence connected and equal to S^0(R)^0. Therefore S(R)/δ(G(R)) is a quotient of S(R)/(S(R) ∩ R_{>0}^3), which embeds in {±1}^3 via signs. ∎

**Proposition 6 (good primes: integral local charge = finite-field charge).** Let v be a finite place with ring of integers O_v and residue field F_v. Suppose T is defined over O_v, its stabiliser scheme 𝒢 is smooth over O_v, δ : 𝒢 → 𝒮 is smooth and surjective onto a subtorus 𝒮 ⊆ G_m^3 over O_v, and the kernel 𝒩 is smooth. Then for c ∈ 𝒮(O_v): c ∈ δ(𝒢(O_v)) iff (c mod v) ∈ δ(𝒢(F_v)). The obstruction lies in H^1(O_v, 𝒩) ≅ H^1(F_v, 𝒩_{F_v}) ≅ H^1(F_v, π_0 𝒩_{F_v}), which is the Kummer part of the finite-field charge of T mod v.

*Proof.* Smooth group schemes over a henselian local ring have H^1(O_v, 𝒩) → H^1(F_v, 𝒩_F) bijective (Hensel; Grothendieck). The exact sequences 𝒢(R) → 𝒮(R) → H^1(R, 𝒩) for R = O_v and R = F_v are compatible with reduction. The last isomorphism is Lang's theorem. ∎

## 5. Number fields versus finite fields

| Component of the charge | over F_q | over a number field K |
|---|---|---|
| geometric part (K^×)^3/S(K) | needs S; Lie-algebra method unavailable (non-reduced stabilisers) | S^0 by linear algebra (Thm 1); over Q, reduced to a 2-group of signs modulo the finite S/S^0 |
| H^1 of connected groups | zero (Lang) | nonzero (norm groups, real signs, Hasse defects); decided by one TI query given torus data (Thm 2, 3′) |
| components | every rational component meets G(F_q) (Lang) | Π_K can be smaller than π_0(G)(K): obstruction in H^1(K, G^0) |
| local structure | — | finite local charges; global defect Ш_T finite (Thm 4); at good primes the integral local charge is the F_q-charge of the reduction (Prop 6) |
| search for g_0 | open hinge | open; enumeration-based methods unavailable over infinite fields |

**Answer to "does Q reduce to the finite-field hinges?"** No in the sense of a reduction, and not in the sense of an obstruction. The arithmetic that is new over Q (connected-group H^1) is not an extra obstacle: one TI query over Q absorbs it once the coradical torus is explicit. The finite-field hinge does appear inside the Q-problem as its integral local components at good primes (Prop 6). But the global question over Q is not built from them, and lifting is blocked (norm-chain package, Proposition 4). What remains over Q is:

1. transporter search;
2. the component group, together with a question that does not exist over F_q: which components carry K-points;
3. the splitting degree of the coradical torus.

The first and the component-group part of the second have the same shape as the finite-field hinges.

## 6. Self-check

- *Decoupling of summed edges* (Theorem 2). Product edges are indexed by distinct (a, b, c), and supports at single slots isolate them. Twist edges with the same (a, b) and different σ are separated by Dedekind independence over M. If one slot pair carried two identical constraints, the corresponding sum would double the term, which is harmless (the factor 2 is invertible in characteristic 0).
- *Pfister step.* G(q) = D(q) needs q to be a Pfister form and char ≠ 2. Both hold. Anisotropy is not needed for the description of D(q).
- *Theorem 3, step (4).* The sign description uses only π_0 of a real torus. H_v itself is not computed here; it is an explicit hypothesis in Theorem 3′.
- *Theorem 4.* This is an exact statement about sets of triples. It is not an algorithm, because the local conditions run over infinitely many places, including good places where Kummer-type conditions recur (Prop 6).
- **Weakest step:** the explicit-data hypotheses of Theorem 3′ and Corollary 3b: the splitting field and Γ-lattice of D̃, the real sign subgroups H_v, and the component representatives. They are not shown to be polynomial-time computable from T. Second weakest: the Mostow / z-extension / Kneser–Harder–Chernousov chain in Theorem 3, which is classical but cited, not re-derived.

## References

- V. Futorny, J. A. Grochow, V. V. Sergeichuk, Wildness for tensors, Linear Algebra Appl. 2019.
- G. D. Mostow, Fully reducible subgroups of algebraic groups, Amer. J. Math. 1956 (Levi decomposition).
- J. S. Milne, K.-y. Shih, Conjugates of Shimura varieties, LNM 900, 1982 (z-extensions).
- M. Kneser; G. Harder; V. I. Chernousov (Hasse principle for simply connected groups; see Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, Ch. 6).
- A. Borel, J.-P. Serre, Théorèmes de finitude en cohomologie galoisienne, Comment. Math. Helv. 1964.
- A. Pfister; T. Y. Lam, *Introduction to Quadratic Forms over Fields* (G(q) = D(q) for Pfister forms; Hasse–Minkowski).
- J. Tate (biquadratic norm example); Grunwald–Wang (Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, Ch. IX).
- S. Lang, Algebraic groups over finite fields, 1956.
- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, arXiv 2306.03135 (Open Question 1.9).
