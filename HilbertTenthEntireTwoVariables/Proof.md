# Hilbert's tenth problem for entire functions of two variables, and the limits of the Oka method

Informal written proof, checked once by hand, not independently audited. Priority not established: light literature search only (see §9).

This note extends the folder `EntireFunctionsHilbertTenth` of the same repository. That folder proves undecidability for O(Cⁿ), n ≥ 4, with the 2-sphere-like target Q = {z² + uv = 1}. Here the target is changed to an aspherical Oka manifold with Heisenberg fundamental group. The source becomes a **smooth** affine **surface**, and the bound drops to n ≥ 2.

## Status table

| # | Claim | Status |
|---|---|---|
| T1 | Extension problem for holomorphic maps W → Ĉ, with W a smooth affine surface over Q̄, A ⊂ W a smooth closed curve and f : A → Ĉ regular, is undecidable. Ĉ is the punctured affine cone over a plane cubic. | PROVED-informal |
| T2 | H10 for O(Cⁿ), n ≥ 2, in the language {0,1,+,·,z₁,…,zₙ}, is undecidable | PROVED-informal (from T1) |
| T3 | The same for the open unit ball and the open unit polydisc in Cⁿ, n ≥ 2 | PROVED-informal |
| T4 | The same for O(X), for any complex manifold X with a polynomial map p : X → C² that has a holomorphic section. Examples: X = C² × Z, X = Cⁿ | PROVED-informal |
| N1 | n = 1: every Oka instance is solvable, for every connected Oka target | PROVED-informal (folder `EntireFunctionsHilbertTenth`, §5) |
| N2 | n = 2, algebraic homogeneous targets G/H: every Oka instance is decidable | PROVED-informal, given an effective triangulation and the cited cohomological vanishing |
| N3 | n = 3, targets with finite π₁: decidable | CONDITIONAL on the lifting-extension algorithm of Čadek–Krčál–Vokřínek |
| N4 | Germs O_{Cⁿ,0}: the method yields only solvable instances | PROVED-informal (no-go) |
| N5 | Meromorphic function fields: the translated systems are always solvable | PROVED-informal (no-go for the method) |
| O1 | One variable, O(C) | OPEN (method provably useless, N1) |
| O2 | Entire functions of finite order in n ≥ 2 variables | OPEN |
| O3 | O(X) for an arbitrary fixed Stein manifold of dimension ≥ 2 | OPEN |
| E4 | Positive-existential definability of Z or of evaluation | No consequence (§8) |

T1 supersedes Theorem A of `EntireFunctionsHilbertTenth`. T2 supersedes its Theorem B, and it settles that folder's open "smooth S" case: the source here is smooth.

---

## 1. Target

Let E ⊂ P² be the plane cubic Y²Z = X³ − XZ² + Z³. Its affine model is y² = x³ − x + 1, and j(E) = −6912/23. This j is not an algebraic integer, so E has no complex multiplication: End(E) = Z.

Ĉ := {(X,Y,Z) ∈ C³ ∖ {0} : F(X,Y,Z) := Y²Z − X³ + XZ² − Z³ = 0}.

**1.1 Ĉ is Oka.** Ĉ is the complement of the zero section in the tautological bundle O(−1)|_E, a holomorphic principal C^*-bundle over E. Complex tori are Oka, and so is C^*. A holomorphic fibre bundle with Oka fibre over an Oka base is Oka: Forstnerič–Lárusson, *Survey of Oka theory*, arXiv 1009.1934, Theorem 3.6 and the list after Corollary 3.7.

**1.2 Topology.** Ĉ deformation retracts onto the unit circle bundle N of O(−1)|_E. N is a circle bundle over T² with Euler number −3. So Ĉ is aspherical, with

π₁(Ĉ) = Γ = ⟨x, y, z | [x,y] = z^{−3}, z central⟩.

Write p : Ĉ → E for the projection and e = p^*-Euler class = −3·ω, where ω ∈ H²(E;Z) is the orientation class.

**1.3 Maps as tuples (quasi-affine target).** Let S be a reduced Stein space. Holomorphic maps S → Ĉ are exactly triples (X,Y,Z) ∈ O(S)³ such that F(X,Y,Z) = 0 and there exist U, V, W ∈ O(S) with UX + VY + WZ = 1.

*Proof.* A triple with F = 0 lands in Ĉ iff it has no common zero. On a Stein space, functions without a common zero generate the unit ideal: the ideal sheaf they generate is O_S, and Cartan's Theorem B gives surjectivity of O(S)³ → O(S). ∎

More generally, holomorphic maps S → Y into any quasi-projective Y over Q are the solutions of an explicit polynomial system over O(S). Encode the line bundle as a rank-one idempotent matrix: on Stein spaces, subbundles of trivial bundles split, by Theorem B. Only the quasi-affine case is used below.

**1.4 The standard map.** On E° := E ∖ {O} (O = [0:1:0]), the map ι(x,y) = (x, y, 1) is a closed embedding E° → Ĉ, and p∘ι is the inclusion E° ⊂ E. Fix a symplectic basis α, β of H₁(E;Z) and the dual basis α^*, β^* of H¹(E;Z). Then α^* ∪ β^* = ω.

## 2. Cohomological criterion for maps into Ĉ

**Lemma 2.1.** Let (S, A) be a pair of spaces with the homotopy type of a CW pair, and let g : A → Ĉ be given. Suppose H¹(S;Z) → H¹(A;Z) is onto. Then g extends to S iff there are a, b ∈ H¹(S;Z) with
- a|_A = (p∘g)^*α^*,
- b|_A = (p∘g)^*β^*, and
- 3·(a ∪ b) = 0 in H²(S;Z).

*Proof.*
1. A map S → Ĉ is a map φ : S → E together with a nowhere-zero section of φ^*O(−1). Since E ≃ T² = K(Z²,1), extensions φ of p∘g correspond, up to homotopy rel A, to pairs (a,b) with the stated restrictions.
2. Given φ, the only obstruction to extending the section from A is the relative Euler class o(φ) ∈ H²(S, A; Z). The fibre S¹ = K(Z,1) has no higher homotopy, so there are no higher obstructions, in any dimension.
3. The image of o(φ) in H²(S;Z) is φ^*e = −3·a∪b.
4. The kernel of H²(S,A) → H²(S) is the image of H¹(A) → H²(S,A), which is zero because H¹(S) → H¹(A) is onto. ∎

## 3. Linear algebra of H²(E^m)

Let m ≥ 2, Ab = E^m, V = H¹(E;Q), and R = Q^m with basis e₁,…,e_m. Then H¹(Ab;Q) = V ⊗ R and H²(Ab;Q) = Λ²(V ⊗ R), which splits as

 Λ²(V⊗R) = (Λ²V ⊗ S²R) ⊕ (S²V ⊗ Λ²R),

via (v⊗r) ∧ (v′⊗r′) ↦ ½[(v∧v′)⊗rr′ + (vv′)⊗(r∧r′)].

**3.1 (Néron–Severi).** NS(Ab)_Q = Λ²V ⊗ S²R.

*Proof.*
1. Λ²V = H²(E;Q) is spanned by a Hodge class, so the first summand consists of Hodge classes.
2. Its dimension m(m+1)/2 equals the Picard number of E^m when End(E) = Z. This is standard, e.g. Birkenhake–Lange, *Complex Abelian Varieties*, cited from memory.
3. By Lefschetz (1,1), the first summand is all of NS_Q. ∎

**3.2 (Quadratic map to NS).** For x ∈ Z^m let φ_x : Ab → E, (t_p) ↦ Σ x_p t_p, and q(x) := φ_x^*[o] ∈ NS(Ab). By the theorem of the cube, q is a quadratic form with values in NS, so it extends to a linear map Sym²(Z^m) → NS(Ab). Denote this map S ↦ [S]; it sends the matrix x xᵀ to q(x).
- [I] = Σ_p pr_p^*[o] is ample.
- The ample cone is open in NS_R.

**3.3 (Cup products of pulled-back classes).** Let a, b ∈ H¹(Ab;Z). For each factor p, let M_p ∈ M₂(Z) be the matrix of the map H₁(E_p) → Z² given by c ↦ (a(c), b(c)).
- (i) If a ∧ b ∈ NS_Q and M₁ = I, then M_p = n_p I with n_p ∈ Z for every p.
- (ii) If M_p = n_p I for all p, then a ∧ b = q(n) = [n nᵀ].

*Proof.*
(i)
1. For p ≠ q, the (p,q) mixed component of a∧b, viewed as a bilinear form on H₁(E_p) × H₁(E_q), is (c,c′) ↦ det[M_p c, M_q c′] = cᵀ M_pᵀ J M_q c′, with J = [[0,1],[−1,0]].
2. By the displayed decomposition, its S²V-part is the symmetric part of M_pᵀ J M_q.
3. With q = 1 and M₁ = I, the vanishing of the symmetric part means J M_p = M_pᵀ J, i.e. adj(M_p) = M_p.
4. For 2×2 matrices this says M_p = (tr M_p / 2)·I.
5. Integrality of the entries forces tr M_p / 2 ∈ Z.

(ii) Here a = φ_n^*α^* and b = φ_n^*β^*, so a ∧ b = φ_n^*(α^*∧β^*) = φ_n^*[o] = q(n). ∎

## 4. The surfaces W_G

**4.1 Gate systems without squares.** By DPRM, solvability over Z of systems of the following kind is undecidable. The unknowns are z_0, z_{0′}, z₁,…,z_N, with z_0 = z_{0′} = 1. Each equation is

 Q_j(z) = Σ_m η_m z_{a_m} z_{b_m} = 0, η_m = ±1, a_m ≠ b_m.

*Derivation.*
- Start from the system x_l = x_i x_k, x_l = x_i + x_k, x_l = 1.
- Homogenise to z_l z_0 − z_i z_k, z_l z_0 − z_i z_{0′} − z_k z_0, and z_l z_0 − z_0 z_{0′}.
- Replace any square z_i z_i by z_i z_{i*}, with a new variable i* and the extra equation z_{i*} z_0 − z_i z_{0′} = 0.

Index the factors of Ab = E^m (m = N + 2) by 0, 0′, 1, …, N. Let L_j : Sym_m(Q) → Q be the linear functional with L_j(x xᵀ) = Q_j(x), and put

 Λ := {S ∈ Sym_m(Z) : L_j(S) = 0 for all j}.

Λ is saturated. Since no Q_j has a square term, L_j(I) = 0, so I ∈ Λ.

**4.2 Ample basis.** Λ has a Z-basis h₁,…,h_r whose images [h_s] all lie as deep in the ample cone as we like. That is, for any fixed ample class c, every [h_s] − c can be made ample.

*Proof.*
1. I has entries with gcd 1, so it is primitive in Sym_m(Z), and hence in the saturated Λ. Extend it to a Z-basis e₁ = I, e₂, …, e_r of Λ.
2. Put h := K e₁ + e₂. It is primitive, and for K ≫ 0 it is as deep in the ample cone as we like, because [I] is ample and the cone is open.
3. {h, e₁, e₃, …, e_r} is a basis, since e₂ = h − K e₁.
4. So is {h, e₁ + M h, e₃ + M h, …, e_r + M h}, by a unimodular change.
5. For M ≫ 0 every element lies as deep in the cone as h does, up to bounded error, because (e_i + M h)/M → h. ∎

"Sufficiently ample" in 4.3 means finitely many vanishing and generation statements on Σ and on Γ_0 ⊔ Γ_{0′}, each true for classes deep enough in the cone.


**4.3 Construction.**
1. Choose points c_0, c_{0′} ∈ E^{m−1} in general position. Let Γ_0 = E_0 × {c_0} and Γ_{0′} = E_{0′} × {c_{0′}}. These are disjoint elliptic curves in Ab, and the restriction H¹(Ab) → H¹(Γ_0) is projection onto the factor 0.
2. Let Σ ⊂ Ab be a smooth complete intersection surface of m − 2 sufficiently ample divisors containing Γ_0 ∪ Γ_{0′}. A general member of each successive linear system is smooth, by the Altman–Kleiman Bertini theorem for linear systems with smooth base locus Z, which needs dim(ambient) > 2 dim Z. Here dim Z = 1 and the ambient dimension is ≥ 3 at every step.
3. By the Lefschetz hyperplane theorem, applied m − 2 times with integral coefficients: H¹(Ab;Z) ≅ H¹(Σ;Z), and H²(Ab;Z) → H²(Σ;Z) is injective.
4. Fix o_0 ∈ Γ_0 and o_{0′} ∈ Γ_{0′}. For each s choose a line bundle L_s on Ab of class [h_s], twisted by Pic⁰(Ab) = Pic⁰(E)^m so that L_s|_{Γ_0} ≅ O(d_s o_0) and L_s|_{Γ_{0′}} ≅ O(d′_s o_{0′}). The twist restricts to each factor independently, so this is possible.
5. For L_s ample enough, sections restrict onto H⁰(Γ_0 ⊔ Γ_{0′}, L_s). So there is a section of L_s|_Σ whose divisor D_s meets Γ_0 only at o_0 and Γ_{0′} only at o_{0′}.
6. A general such section gives an irreducible curve D_s ⊂ Σ, by Bertini for a linear system on a surface with finitely many base points that is not composed with a pencil.
7. Put D = ∪_s D_s and W_G := Σ ∖ D.
8. Put A := (Γ_0 ∖ {o_0}) ⊔ (Γ_{0′} ∖ {o_{0′}}). Each component is ≅ E°, via the translations taking o_0 and o_{0′} to O.
9. Let f : A → Ĉ be ι on each component, after the translation.

**Properties.**
- W_G is a smooth affine surface: D supports the ample divisor Σ D_s.
- A is a smooth closed curve in W_G.
- f is regular.
- Everything is defined over a number field. All choices are open conditions that can be verified algorithmically (Jacobian criterion, intersection numbers, Gröbner bases). So a search over candidates with small coefficients terminates and computes (W_G, A, f) from G.
- The Q-structure: regard W_G as a Q-variety. Its complex points are the disjoint union of the Galois conjugates. Each conjugate satisfies every property used below: E is defined over Q, the classes q(x) are defined over Q, and the Lefschetz and Bertini statements are preserved. So the criterion below holds for every conjugate, and the system over Q has a solution iff the one over the number field does.

**4.4 Cohomology of W_G.** Duality gives H^k_D(Σ;Z) ≅ H^{BM}_{4−k}(D;Z). So H¹_D = 0, and H²_D is free on the irreducible components D_s. The local-cohomology sequence reads

 0 → H¹(Σ) → H¹(W_G) → ⊕_s Z·D_s → H²(Σ) → H²(W_G).

The middle map sends D_s to [h_s]|_Σ. These classes are independent, because the h_s are independent and restriction is injective. Hence:
- H¹(W_G;Z) = H¹(Σ;Z) = H¹(Ab;Z);
- ker(H²(Σ;Z) → H²(W_G;Z)) = Z-span of the [h_s]|_Σ = image of Λ.

H¹(W_G) → H¹(A) = H¹(E_0) ⊕ H¹(E_{0′}) is onto, being the projection onto the factors 0 and 0′.

## 5. Theorem T1

**Theorem.** f extends to a holomorphic map W_G → Ĉ iff G has an integer solution.

*Proof.*

**(⇒)** Suppose a holomorphic extension F exists.
1. Lemma 2.1 gives a, b ∈ H¹(W_G;Z) = H¹(Ab;Z) with 3 a∪b = 0 in H²(W_G;Z).
2. Restriction to A gives M_0 = M_{0′} = I.
3. Rationally, (a∧b)|_Σ lies in the kernel of H²(Σ;Q) → H²(W_G;Q), which is the image of Λ_Q.
4. By injectivity of restriction, a∧b ∈ [Λ_Q] ⊂ NS_Q.
5. By 3.3(i), with factor 0 in the role of factor 1, M_p = n_p I with n_p ∈ Z, and n_0 = n_{0′} = 1.
6. By 3.3(ii), a∧b = [n nᵀ]. So n nᵀ ∈ Λ_Q, and L_j(n nᵀ) = Q_j(n) = 0 for every j.

**(⇐)** Suppose n is a solution of G with n_0 = n_{0′} = 1.
1. Let φ = φ_n|_{W_G} : W_G → E. It extends p∘f up to a translation on each component of A, so after a homotopy it extends p∘f exactly.
2. Put a = φ^*α^* and b = φ^*β^*. Then a∪b = [n nᵀ]|_{W_G}.
3. n nᵀ ∈ Λ, because Q_j(n) = 0 and Λ is saturated. So a∪b is 0 in H²(W_G;Z) by 4.4.
4. Lemma 2.1 gives a continuous extension.
5. The Oka principle with interpolation for maps from a Stein manifold to an Oka manifold, relative to a closed complex submanifold, deforms it rel A to a holomorphic extension. References: Forstnerič–Lárusson, arXiv 1009.1934, §3 (BOP with interpolation); Forstnerič, arXiv 1211.6383, Theorem 2.2, referring to Forstnerič's book, Theorem 5.4.4. ∎

By §4.1 and DPRM, T1 follows.

## 6. Theorems T2 to T4

**T2.**
1. The holomorphic-extension problem of T1 is the following system over O(W_G):
 - F(X,Y,Z) = 0;
 - UX + VY + WZ = 1;
 - X − f̃_X = Σ_l g_l P_l, and similarly for Y and Z.
 Here the g_l generate I(A) ⊂ Q̄[W_G], and f̃ lifts f. Use 1.3, and Cartan B for the ideal of A.
2. Noether normalisation gives a finite π : W_G → C².
3. O(W_G) = O(C²) ⊗_{C[y]} C[W_G] = O(C²)^b / (relations), with a multiplication table. Finite pushforward commutes with analytification, and Theorem B holds on C².
4. This gives a system over Z[z₁, z₂], after clearing denominators and taking the Q-structure of 4.3.
5. For n > 2, use the projection Cⁿ → C² in one direction and restriction to C² × {0} in the other. ∎

**T3 (ball, polydisc).**
1. Let ρ(y) = |y| or max|y_i| on C².
2. ρ∘π is a proper continuous semialgebraic function on W_G, and A ⊂ W_G is a closed semialgebraic subset.
3. By Hardt's semialgebraic triviality theorem, there is R₀, computable from the equations by cylindrical algebraic decomposition, such that for every integer R ≥ R₀ the pair (W_R, A_R) := ((ρ∘π)^{−1}[0,R), A ∩ …) is homotopy equivalent to (W_G, A).
4. W_R is Stein, as the preimage of a Stein domain under a finite map.
5. The Oka principle and Lemma 2.1 apply verbatim, so the extension problem on W_R has the same answer.
6. π : W_R → B_R is finite, and Theorem B on B_R gives O(W_R) = O(B_R)^b / (relations).
7. Rescale y = R z, which turns coefficients in Z[y] into coefficients in Z[z].
8. For n > 2, B^n → B² and Δ^n → Δ² (projection), and B² ⊂ B^n, Δ² ⊂ Δ^n (slice). ∎

**T4.** Given p : X → C² polynomial and s with p∘s = id:
- p^* : O(C²) → O(X) and s^* : O(X) → O(C²) are ring maps fixing the coordinate terms;
- a solution over O(C²) pulls back to O(X);
- a solution over O(X) pushes down by s^*. ∎

## 7. Limits of the method (no-go statements)

**N1 (one variable).** See folder `EntireFunctionsHilbertTenth`, §5. It holds for every connected Oka target, so changing the target cannot help in one variable.

**Vanishing used below.** For a reduced Stein space S of dimension d, a closed analytic A and any local system L, H^k(S, A; L) = 0 for k > d. Reason: H^k(S, A; L) = H^k(S, j_!L), with j_!L constructible, and Artin vanishing holds for constructible sheaves on Stein spaces (Hamm; Kashiwara–Schapira, *Sheaves on Manifolds*, Ch. 10, cited from memory). So for d = 2, obstruction theory reduces any extension problem to its π₁-part:

 *f extends iff there is an extension over the relative 2-skeleton, i.e. iff a finite system of equations with constants over π₁(Y) is solvable.*

**N2 (homogeneous targets, n = 2).** Let Y = G/H, with G a connected complex algebraic group and H algebraic. Then:
- π₁(Y) is central-by-finite. The orbit map G → Y and the action G × Y → Y show that the image of π₁(G) is central, and π₀(H) is finite.
- Systems of equations with constants over a finitely generated group Π with a central subgroup C of finite index are decidable:
  1. guess the coset of each unknown modulo C (finitely many choices);
  2. move the central parts out, using that C is central;
  3. each equation becomes "constant ∈ C and constant·Π c_i^{e_i} = 1", a linear system over the finitely generated abelian group C;
  4. solve it with the Smith normal form.

So every dimension-2 Oka instance with a homogeneous algebraic target is decidable. This explains why T1 uses a target outside this class: Ĉ is not a quotient of a connected algebraic group by an algebraic subgroup, because Γ has centre ⟨z⟩ with quotient Z² and so is not central-by-finite.

**N3 (finite π₁, n = 3).** Pass to the finitely many regular covers of (S, A) determined by homomorphisms to π₁(Y) compatible with f. Then use the algorithm of Čadek–Krčál–Vokřínek (arXiv 1307.6444, Theorem 1.1 and its lifting-extension generalisation) for free actions of finite groups, with target Ỹ 1-connected and dim ≤ 3 = 2·1 + 1. Status: CONDITIONAL on applying their relative (lifting-extension) version in this setting.

**N4 (germs).** A germ (S, A, 0) of a reduced space has a conic structure, so (S, A) ≃ (pt, pt) on small Stein representatives. Every extension problem into a connected Oka target is therefore topologically, and so holomorphically, solvable. The method yields only "yes" instances. The decidability of H10 over C{z₁,…,zₙ} is not addressed.

**N5 (meromorphic fields).** Let (X₀,Y₀,Z₀) be any constant point of Ĉ with Z₀ ≠ 0, for instance a point of the curve. In M(S), set X = X₀, Y = Y₀, Z = Z₀ and U = V = 0, W = 1/Z₀. Since g₁ ≠ 0 is invertible in the field, the interpolation equations X − f̃_X = Σ g_l P_l are solved by P₁ = (X − f̃_X)/g₁ and P_l = 0 for l > 1. So every translated system is solvable: topology is invisible to the field. The same applies to the target Q of the earlier folder.

**O2 (finite order).** What is needed:
- an Oka principle with interpolation that produces maps of finite order from affine W into Ĉ when the data are algebraic. Cornalba–Griffiths-type finite-order theory and algebraic approximation for algebraically elliptic targets are the natural tools, but neither yields existence in a prescribed homotopy class (cf. the elliptic-curve example in `EntireFunctionsHilbertTenth`, §6);
- a finite-order version of Cartan B for the finite pushforward. Hörmander L² estimates give this part.

The first item is the open point.

## 8. Definability (E4)

T2 gives no positive-existential definition of Z, or of evaluation, in O(C²).
- The reduction is many-one, one surface W_G per system.
- Integers appear only as homotopy invariants: the scalar n_p in H¹, modulo homotopy.
- Turning such an invariant into a constant function would need a p.e.-definable winding-number or residue map. That needs derivatives or point evaluation, which is exactly the Eval/ord predicate of Pheidas–Vidaux.

T2 is consistent with their Question 1 (arXiv 1711.09412, p. 5), but does not answer it. A positive answer to Q1 would give T2 in two variables by their methods; T2 gets it without.

## 9. Prior art and credits

- **Oka theory:** Oka, Grauert, Gromov, Forstnerič (1.1, §5).
- **Two-step nilpotent groups.** The undecidability of systems of equations in non-abelian free nilpotent groups, including the Heisenberg group, is due to Duchin–Liang–Shapiro (arXiv 1401.2471), with earlier results of Roman'kov, Durnev and Truss. They also show single equations are decidable in two-step groups with rank-one commutator, a class that contains Γ. The present argument uses neither result: the cup-product criterion of §2 replaces equations by a bilinear integer system directly.
- **Extension problems:** decidability below dimension 2k and undecidability at 2k for (k−1)-connected targets are due to Čadek–Krčál–Matoušek–Vokřínek–Wagner (arXiv 1302.2370). Equivariant and lifting-extension versions are in arXiv 1307.6444.
- **Holomorphic H10:** Pheidas–Vidaux (arXiv 1711.09412) prove undecidability for O(Cⁿ), n ≥ 2, with an evaluation predicate. Pasten (arXiv 2406.12791) treats one variable with bounded order. A web search on 2026-12-06 found no plain-language result for n ≥ 2.

## 10. Weakest steps

1. **The Oka principle with interpolation** (§5, Stein manifold source). It is cited through the survey and the paper, not read in the book. It is standard, but it carries the whole proof.
2. **3.1, NS(E^m)_Q = Λ²V ⊗ S²R for non-CM E.** Standard, but cited from memory. If E had CM, 3.3(i) would only give M_p ∈ End(E)⊗Q, and the argument would need H10 over an imaginary quadratic order (Denef) instead.
3. **Simultaneous Bertini/contact choices and their effectivity (4.3).** These are existence statements by genericity, made effective by search. A slip would affect computability, not truth.
4. **R₀ in T3.** Effective Hardt triviality via cylindrical decomposition is cited, not carried out.
