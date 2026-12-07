# Order three: bilinear, alternating and symmetric maps

> **Note added after a literature check.** Theorem R1 is a tensor re-encoding of a known orbit undecidability. Dixon (Canad. J. Math. 37, 1985, §2) records it as a remark after Mikhailova, through the conjugation action of SL_4(Z) on 4×4 matrices, which gives finitely generated subgroups of GL_16(Q); Bogopolski–Martino–Ventura (Trans. AMS 362, 2010) give it for GL_n(Z), n ≥ 4. What R1 adds is exact control of the zero graph, projective points, independence of the field in characteristic 0, and the collapse in characteristic p. The any-degree mechanism of R2 (an abelian base on which rational curves are constant; chain length equal to a word metric) is in hexagon:2612.00539 for a smooth projective target; R2 adds the bilinear-map form. The group in R3(iii) comes from the classical Baer–Warfield correspondence (see Wilson, arXiv:0711.0201, §3), so that corollary is a direct transfer of R1. Lemma 0 and a bound of the type S1 are in Ilten–Kelly (arXiv:1910.05593) for complete intersections in toric varieties. Stronger versions of R1–R3 with machines, distances and complexity are in [MachinesInBilinearMaps](MachinesInBilinearMaps.md) and [RealisationAndDoublings](RealisationAndDoublings.md); smooth versions of S2, S3 and R1 are in [SmoothOrderThree](SmoothOrderThree.md).

## Summary

1. No fixed order works. A single symmetric tensor of fixed order d cannot have an arbitrary scheme of isotropic (j+1)-planes, smooth or not. Krull's theorem bounds embedding dimension minus component dimension by C(d+j,j), so the degree has to grow with W (S1). For quadrics, every component is unirational.
2. Order 3 is universal once the tensor is a system and not a single form. Every projective scheme over every field (finite fields included, no smoothness) is the line scheme of an intersection of quadrics (S2). It is also the scheme T_B of isotropic 1×2 boxes of a concise bilinear map, equivalently the F_1 of a linear section of a Segre variety or of G(2,n) (S3).
3. Machine theorem at order 3. There is one fixed concise bilinear map B over Z for which connectivity of rational points in Z_B by chains of Segre lines ("rook moves") is c.e.-complete. The answer is the same over every field of characteristic 0, and the marks always connect in characteristic p (R1). A second construction, using an abelian variety, makes chains of rational curves of any degree give the same answer (R2). The paper itself needs a degree bound D.
4. The same holds for one fixed alternating bilinear map, and for one fixed symmetric bilinear map in every characteristic (R3). Corollary: in one explicit finitely generated torsion-free class-2 nilpotent group, deciding whether two given elements lie in the same component of the commuting graph is c.e.-complete. Two searches found no prior art. The computational core is Mikhailova and Bogopolski–Martino–Ventura orbit undecidability.
5. The smoothness replacement that survives is conciseness. 1-genericity forces Z_B to be empty. GKZ (hyperdeterminant) nondegeneracy, i.e. Z_B smooth of expected dimension, is not reached by any construction here; it is the top open question. The Manin theorem and rook connectivity are not instances of each other; their common source is the membership problem.

## Notation

K is a field. P(V) is the space of lines in V. For a bilinear map B: U × V → W write Z_B = {([u],[v]) : B(u,v) = 0} ⊂ P(U) × P(V), with its scheme structure. Its Segre image is X_B = Seg(P(U)×P(V)) ∩ P(ker B̃), where B̃ : U⊗V → W is the linearization; it is an intersection of quadrics, i.e. a partially symmetric order-3 tensor in Sym²(U⊗V)*⊗K^p. B is *concise* if u ↦ B(u,·) and v ↦ B(·,v) are injective and the components of B are linearly independent. The *rook graph* G_B is the bipartite graph on P(U) ⊔ P(V) with an edge [u]—[v] iff B(u,v) = 0.

**Lemma 0 (lines in Z_B = rook moves).** Every line of P(U⊗V) contained in X_B has the form {u}×ℓ or ℓ×{v}. Two points of Z_B with the same first coordinate (respectively the same second coordinate) lie on a common such line inside Z_B. So two points of X_B are joined by a chain of lines in X_B iff they are joined by a path in G_B.
*Proof.* O(1,1) has degree 1 on a line, so one projection has degree 0 and the other degree 1. The fibre {v : B(u,v)=0} is linear in v, so it contains the line through any two of its points. ∎

---

## S1. Order thresholds for single symmetric tensors (PROVED)

For a scheme W put δ(W) = max_z edim_z(W) − min_{W_0} dim W_0. The minimum runs over the irreducible components W_0. edim is the dimension of the Zariski tangent space.

**Theorem S1.** Let X = V(F) ⊂ P^N_K be a hypersurface of degree d (F ≠ 0) and j ≥ 1. If F_j(X) ≠ ∅, then δ(F_j(X)) ≤ C(d+j, j). Consequently:
(a) For fixed (d,j), the fat point W_e = Spec K[x_1..x_e]/(x_1,..,x_e)² with e > C(d+j,j) is not F_j of any degree-d hypersurface in any P^N, smooth or not. In particular no fixed degree is universal for lines; universality for lines needs d ≥ δ(W) − 1.
(b) (char K ≠ 2, d = 2.) For every quadric Q, each irreducible component of F_j(Q)_{K̄} is unirational. So an elliptic curve is never F_j of a quadric.

*Proof.* F_j(X) is the zero scheme, in G = Gr(j+1, N+1), of the section of Sym^d U^∨ given by restricting F. A form on a free module of rank j+1 is zero iff all its coefficients vanish, and this holds on test rings. The rank is ρ = C(d+j,j). G is smooth and irreducible of dimension n = (j+1)(N−j). Locally the zero scheme is cut out by ρ equations in a regular local ring, so by Krull's height theorem every component has dimension ≥ n − ρ. Since F_j(X) ⊂ G with G smooth, edim_z ≤ n. Hence edim_z − dim W_0 ≤ ρ. For (a): δ(W_e) = e. For lines ρ = d+1.
(b) Over K̄ write V = R ⊕ V' with R = rad(q) and q|_{V'} nondegenerate. The stabilizer contains GL(R) × O(V') ⋉ Hom(V',R). An isotropic U is determined by U_0 = U ∩ R (dimension a) and by its isotropic image Ū ⊂ V'. GL(R) is transitive on the U_0. O(V') is transitive on isotropic Ū of a fixed dimension (Witt). Hom(V',R) together with GL(R) is transitive on the lifts U with U∩R = U_0 over a fixed Ū, since such a lift is a graph of Ū → R/U_0. So there are finitely many orbits, indexed by a. Each component of F_j(Q)_red is then an orbit closure of the identity component G^0. G^0 is a connected linear algebraic group and so is a rational variety, which makes every component unirational. ∎

Remarks. (i) The bound applies to the paper's construction and is consistent with its d ≫ 0. (ii) Smooth cubics are already killed by (a): δ ≤ 4. Altman–Kleiman (1977) give more, F_1 smooth of dimension 2N−6. That reference is cited from memory, not downloaded, and is not needed. (iii) A reduced point *is* F_1 of a reducible plane curve L·C of any degree, so the kill concerns only "all W". (iv) For complete intersections of type (d_1..d_c), use ρ = Σ C(d_i+j, j). For a system of p forms the bound grows with p, which is why systems escape (S2).

---

## S2. Lines on intersections of quadrics (PROVED; any field)

**Lemma Q (quadric models).** Let W ⊂ P^r_K be closed, with saturated ideal generated in degrees ≤ e. Then v_e(W) = v_e(P^r) ∩ Λ scheme-theoretically, for a linear space Λ. Hence v_e(W) is cut out by quadrics and linear forms. Also v_a(W) with a ≥ e has the same property.
*Proof.* I_W(e) generates I_W in degrees ≥ e, so I_W has the same sheafification. Its elements are linear forms on the Veronese space. The ideal of v_e(P^r) is generated by the quadratic binomials z_α z_β − z_γ z_δ (α+β = γ+δ) over any field (Sturmfels, *Gröbner bases and convex polytopes*, Ch. 14; cited, classical). ∎

**Theorem S2.** Let W be a projective scheme over any field K and r ≥ 1. There is an intersection of quadrics S ⊂ P^M_K, i.e. a partially symmetric tensor T ∈ Sym²(K^{M+1})* ⊗ K^p with S = {[x] : T(x,x,·) = 0}, such that, scheme-theoretically,
F_r(S) ≅ W, F_j(S) ≅ W × Gr(j+1, r+1) (1 ≤ j ≤ r), and the universal r-plane is W × P^r.
For r = 1: the scheme of common isotropic 2-planes of the quadrics is W.

*Proof.* Embed W in P(A) by v_a with a ≥ max(2, e) (Lemma Q). Then W ⊂ P(A) is cut out by quadrics q_m and linear forms ℓ_n. Let S = W × P^r ⊂ Seg(P(A) × P^r) ⊂ P(A⊗K^{r+1}). Write a point as z = (z_0..z_r) (columns), with z = a⊗t on the Segre variety. For each m fix a (not necessarily symmetric) bilinear form β_m with β_m(x,x) = q_m(x). Impose:
- the 2×2 minors (the Segre equations);
- β_m(z_i, z_k) for all i, k;
- ℓ_n(z_i).
On the Segre variety these pull back to t_i t_k q_m(a) and t_i ℓ_n(a). Since (t_i t_k)_{i,k} generates an irrelevant ideal on P^r, they cut out W × P^r scheme-theoretically. This works in every characteristic.
The hyperplane class of S is L^a ⊠ O(1) with a ≥ 2. The paper's §2.1 computation (source of 2612.00619, lines 121–128) and the "linear spaces of any prescribed dimension" subsection (lines 145–157) give F_1(S) = W with universal line W×P^1, and F_j as stated. Those arguments use only the degree identity 1 = a·e_W + e_1 and projective-bundle descent, and they use no hypothesis on K. ∎

Status: PROVED. It is the non-smooth first half of the paper's t:fano plus Lemma Q. Novelty is modest: folklore-level, and no explicit statement was found. Its point is that it holds over finite fields and at order 3.

---

## S3. Isotropic boxes of a bilinear map (PROVED; any field)

For B: U × V → W let T_B ⊂ P(U) × Gr(2,V) be the scheme of pairs ([u], V') with B(u, V') = 0 ("isotropic 1×2 boxes"), and T'_B ⊂ Gr(2,U) × P(V) the scheme of transposed boxes. By Lemma 0, F_1(X_B) = T_B ⊔ T'_B.

**Theorem S3.** For every projective scheme X over any field K there is a concise bilinear map B: K^{r+1} × K^{2(r+1)} → K^p such that T_B ≅ X, T'_B = ∅, and the universal box is X × P^1. Equivalently, X is the Fano scheme of lines of the linear section X_B of a Segre variety.

*Proof.* By Lemma Q take X ⊂ P^r cut out by quadrics q_m (replace each linear ℓ by the quadrics ℓ·x_i). Fix β_m with β_m(x,x) = q_m(x). Let U = K^{r+1} (coordinates x) and V = K^{(r+1)×2} (z = (z_0, z_1)). Define
 B(x, z) = ( x_i z_{jk} − x_j z_{ik} (i<j, k=0,1), β_m(x, z_k) (all m, k) ).
*Functor.* Let R be a ring and let ([x], V') ∈ T_B(R) with V' ⊂ R^{(r+1)×2} a rank-2 direct summand. Work locally where x_0 = 1. The first equations give z_{jk} = x_j z_{0k} for every z ∈ V', so V' ⊂ x ⊗ R². The latter is a rank-2 summand (x_0 = 1). A rank-2 summand contained in a rank-2 summand equals it, so V' = x⊗R², determined by x. The remaining equations become t_k q_m(x) = 0 for all t ∈ R², i.e. q_m(x) = 0. Conversely x ∈ X(R) gives V' = x ⊗ R². These identifications are canonical and glue, so T_B ≅ X, with box family {x}×P(x⊗K²) ≅ X × P^1.
*T'_B.* For z ≠ 0, {x : B(x,z) = 0} ⊂ {x ∥ every nonzero column of z} has dimension ≤ 1. So there are no geometric points, and the finite-type scheme T'_B is empty.
*Concise.* B(x,·) = 0 forces x = 0 (r ≥ 1). B(·,z) = 0 forces z = 0. Discard dependent components. ∎

**Corollaries (PROVED).**
(a) Grassmannian. G(2, A⊕B) ∩ P(A⊗B) = Seg(P(A)×P(B)) scheme-theoretically: the 4-term Plücker relations p_{aa'}p_{bb'} − p_{ab}p_{a'b'} + p_{ab'}p_{a'b}, restricted to p_{Λ²A} = p_{Λ²B} = 0, are the 2×2 minors, and the other relations restrict to 0. So every X is F_1 of a linear section of a Grassmannian G(2,n).
(b) Alternating maps. Linear sections of G(2,V) are exactly the schemes I_2(ω) of isotropic 2-planes of alternating maps ω: V×V → K^p. So every projective scheme is the Fano scheme of lines of I_2(ω) for some alternating ω. Over F_p (p odd) these ω are the class-2 p-groups of the Baer correspondence.
(c) The underlying statement that Z_B, Veronese sections and Segre sections are universal *as schemes* is classical (C6 in the log). The new content is the scheme of lines.

---

## R1. One fixed bilinear map with c.e.-complete rook connectivity (PROVED modulo Nies–Sorbi)

**Group data** (as in the paper, lines 1185–1206). G = ⟨x_1..x_l | r_1..r_s⟩ is the Nies–Sorbi f.p. group with uniformly effectively inseparable word problem (arXiv 1609.03371, Thm "main1"; published as Thm 3.2 of MSCS 28 (2018)). Hence its word problem is many-one c.e.-complete and G has no nontrivial finite quotient (paper, line 1187). F is the free group, τ: F → G the quotient, and Γ ≤ F×F the Mikhailova fibre product generated by (x_i,x_i) and (r_j,1). So (w,1) ∈ Γ ⟺ τ(w) = 1. ρ: F → SL_2(Z) is faithful, with x_i ↦ U^iVU^{−i} (paper, line 1206).

**Linear action.** Let V_0 = Sym²(Q²) ⊗ Sym²(Q²) ≅ Q^9. (u,v) ∈ F×F acts by Sym²ρ(u) ⊗ Sym²ρ(v), an element of SL_9(Z). Let f = x²+y² and b = [f⊗f] ∈ P(V_0)(Q).

*Lemma R1.1 (free orbit).* Over every field L ⊇ Q, the map F×F → P(V_0)(L), γ ↦ γb, is injective.
*Proof.* (Mf)⊗(Nf) ∝ f⊗f forces Mf ∝ f and Nf ∝ f, since a rank-one tensor determines its factors up to scalars. For M ∈ SL_2(Z), substitution preserves the discriminant and definiteness, so Mf = f. So M lies in the finite group Aut(f). ρ(F) is free, hence torsion-free, so M = I, and u = 1 because ρ is faithful. The same holds for v. This is an identity among rational points, so it is independent of L. ∎

Let 𝒢 = {id} ∪ {generators of Γ} with k = |𝒢| = 1+l+s, viewed as matrices g ∈ SL_9(Z).

**The map.** U = V_0^{⊕𝒢} (u = (u_g)_g), V = V_0 ⊕ V_0 (v = (a,b)), W = ⊕_g (Λ²V_0 ⊕ Λ²V_0),
 B(u,(a,b)) = ( u_g ∧ a , (g u_g) ∧ b )_{g∈𝒢}.
B is defined over Z and is concise: u_g ∧ a = 0 for all a forces u_g = 0, similarly on the other side, and each Λ²-block is spanned by values.

**Theorem R1.** Fix B as above. For computable rational points p, q ∈ P(V)(Q) consider the problem: is there a path p = v_0, u_1, v_1, …, u_m, v_m = q in G_B over a field L? By Lemma 0 this is the same as a chain of lines in the fixed intersection of quadrics X_B ⊂ P(U⊗V).
1. Over every field L of characteristic 0 the answer does not depend on L, and the set of yes-pairs is c.e.-complete. Already the pairs p = (b,0), q = ((w,1)b, 0) give a many-one reduction from the word problem of G. On yes-instances all chain points can be taken rational.
2. There is no recursive bound on the chain length in terms of |w|.
3. Over every field of characteristic p (every prime p), (b,0) and ((w,1)b,0) are connected for every w.

*Proof.* (i) *Kernels.* Over any field, for nonzero u and v = (a,b): B(u,v) = 0 ⟺ for every g with u_g ≠ 0, a ∈ ⟨u_g⟩ and b ∈ ⟨g u_g⟩. This holds because x∧y = 0 iff x and y are dependent.
(ii) *Support map.* For v = (a,b) let supp(v) ⊂ P(V_0)_L ⊔ P(V_0)_R be {[a]_L if a ≠ 0, [b]_R if b ≠ 0}. Let Σ be the graph on P(V_0)_L ⊔ P(V_0)_R with edges [α]_L — [gα]_R (g ∈ 𝒢). If u is adjacent to v and to v', pick g with u_g ≠ 0 and set α = u_g. By (i) every nonzero among a, a' is ∥ α and every nonzero among b, b' is ∥ gα. So supp(v) ∪ supp(v') ⊂ {[α]_L, [gα]_R}, a Σ-edge. Along any G_B-path, consecutive supports therefore lie in one Σ-edge. So the endpoint supports are Σ-connected. Conversely the Σ-edge [α]_L — [gα]_R is realized by (α,0) — α e_g — (0, gα).
(iii) *Σ-components.* A Σ-path from L to L of length 2t realizes a product g'_t^{-1}g_t ⋯ g'_1^{-1}g_1 ∈ Γ. Since id ∈ 𝒢, every generator and every inverse is realized. So the left vertices Σ-connected to [b]_L are exactly Γ·[b]. By Lemma R1.1, ((w,1)b, 0) is reachable ⟺ (w,1)^{-1}γ = 1 for some γ ∈ Γ ⟺ τ(w) = 1. Every point on the realizing path is rational. For arbitrary rational p, q the problem is c.e.: Σ-components of rational vertices consist of rational points, and they are enumerated by words in 𝒢. Points of G_B that are not vertices only connect along Σ-edges, by (ii). This proves 1.
(iv) Suppose a recursive bound existed. Each vertex has at most 2k Σ-neighbours, all computable, so breadth-first search to the bound would decide τ(w) = 1. This proves 2.
(v) Characteristic p. The finite group ρ(F) mod p is a finite quotient of F. The image of ker τ in it is normal, with quotient a finite quotient of G, hence trivial. So there is u ∈ ker τ with ρ(u) ≡ ρ(w) mod p. Then (u,1) ∈ Γ and (u,1)b = (w,1)b in P(V_0)(F_p). Steps (ii) and (iii) are characteristic-free. This proves 3. ∎

*Remarks.* (1) Lines only. Z_B contains the curves {(a(λ) e_g, (a(λ),0))} with a(λ) on a line. These are conics in X_B, and a single one joins any two left vertices. So with conics allowed every pair connects, and R1 does not extend beyond degree 1. R2 repairs this.
(2) Prior art. The fact that a finitely generated subgroup of GL_4(Z) can have undecidable vector orbits (via Mikhailova) is due to Bogopolski–Martino–Ventura. It was located by search and not downloaded; nothing above relies on it. R1 is a tensor re-encoding of that core. The new content is the exact control of G_B (support lemma (ii)), the characteristic-p statement, and the field-independence.

---

## R2. Rational chains of every degree (PROVED modulo multigraded Serre and the paper's orbit lemma)

**Theorem R2.** There is a fixed concise bilinear map B over Q, and computable rational points o, v_w ∈ Z_B, with the following properties. For every field L ⊇ Q, o and v_w are joined by a chain of rational curves in (X_B)_{L̄} of arbitrary degree ⟺ they are joined by a chain of lines over Q ⟺ τ(w) = 1. So the problem is c.e.-complete, with no degree bound. This is stronger than the paper's part (2), which needs D fixed in advance.

*Construction.* Take A = E^8 (E = 37a1), the point b, and the automorphisms 𝒢 = {id} ∪ {generators of Γ} from the paper (lines 1208–1212). The orbit map γ ↦ γb is injective over every field of characteristic 0 (paper, line 1212). Fix an embedding φ_0: A ⊂ P_0 and let Σ = ∪_{g∈𝒢} {(φ_0x, φ_0 gx)} ⊂ P_0 × P_0 (reduced). O(1,1) is ample, so by Serre there is k_0 with I_Σ(a,b) globally generated for all a, b ≥ k_0. Indeed I_Σ(a,b) = I_Σ(k,k) ⊗ O(a−k, b−k) with k = min(a,b). Choose e ≥ k_0 at least the generator degree of I_{φ_0A}, and set φ = v_e∘φ_0 : A → P(V_0).
Let 𝔽 be a basis of the (2,1)-forms F̂(α,β) on P(V_0)×P(V_0) vanishing on Σ_0 = (φ×φ)(Σ). It contains q(α)β_j for every quadric q vanishing on φ(A) (Lemma Q). Let ℍ be the analogous basis of (1,2)-forms, containing α_i q(β).
*Claim.* V(𝔽) ∩ V(ℍ) = Σ_0 as sets. The forms q(α)β_j and α_iq(β) force α, β ∈ φ(A). Every element of H^0(I_Σ(2e,e)) is a bihomogeneous polynomial of bidegree (2e, e), hence the pullback of some F̂ ∈ span 𝔽. Global generation then gives the claim. Moreover V(𝔽) ⊂ φ(A) × P(V_0) and V(ℍ) ⊂ P(V_0) × φ(A).
Let U = V_0⊗V_0 and V = V_0⊕V_0. For a ∈ V_0, write u ∧_1 a for the wedge with a in the first tensor factor (similarly ∧_2). For each F̂ choose a trilinear f with f(α,β,α) = F̂(α,β), and for each Ĥ a trilinear h with h(α,β,β) = Ĥ(α,β). Set
 B(u,(a,b)) = ( u ∧_1 a, u ∧_2 b, (f(u,a))_{F̂∈𝔽}, (h(u,b))_{Ĥ∈ℍ} ),
where f(u,a) contracts u into the first two slots.
*Kernels.* u ∧_1 a = 0 with a ≠ 0 forces u = a⊗β'. u ∧_2 b = 0 with b ≠ 0 forces u = α'⊗b. Hence B(u,(a,b)) = 0 with u, v ≠ 0 forces u = α⊗β of rank one and v = (sα, tβ), with s F̂(α,β) = 0 for all F̂ and t Ĥ(α,β) = 0 for all Ĥ.
*Rook graph.* The support argument of R1(ii) carries over verbatim. If u = α⊗β is adjacent both to a vertex with a ≠ 0 and to one with b' ≠ 0, then (α,β) ∈ V(𝔽)∩V(ℍ) = Σ_0. So G_B-connectivity of vertex points is connectivity of Σ_0: [φx]_L — [φgx]_R. By the argument of R1(iii) with the paper's injective orbit map, ([φb]_L) ~ ([φ(w,1)b]_L) ⟺ τ(w) = 1. Take o = (φb⊗φb, (φb,0)) and v_w = (φb'⊗φb', (φb',0)) with b' = (w,1)b. Both lie in Z_B because id ∈ 𝒢.
*Rational curves.* The map π: Z_B → P(V_0)², (α⊗β, v) ↦ ([α],[β]), is a morphism (inverse of the Segre map). Z_B is the union of the closed pieces {t = 0}, {s = 0} and the closure of {st ≠ 0}. Let C ⊂ Z_B be an irreducible rational curve over L̄.
- If C ⊄ {t=0} ∪ {s=0}, then (α,β) ∈ Σ_0 ⊂ φ(A)² on a dense open subset, hence on all of C. The composite P^1 → A² is constant, because there are no nonconstant maps P^1 → abelian variety, in any characteristic (Milne, *Abelian Varieties*, Cor. 3.8). So u is constant and C lies in the vertical fibre over u.
- If C ⊂ {t=0}, then v = (α,0) with (α,β) ∈ V(𝔽), so α ∈ φ(A), hence α is constant and v is constant: C lies in the horizontal fibre over v.
- C ⊂ {s=0} is symmetric.
Any two points of one fibre are G_B-adjacent through the common coordinate. So a chain of rational curves of any degree yields a G_B-path, and Lemma 0 gives the converse with lines. ∎

Status: PROVED modulo (i) Serre's global generation for the ample O(1,1) (standard), (ii) Lemma Q, (iii) the paper's orbit-injectivity argument (lines 1208–1212, characteristic 0), (iv) Milne Cor. 3.8, and Nies–Sorbi for c.e.-completeness. The theorem is existential: B depends on the non-explicit e. Positive characteristic is not claimed for R2.

---

## R3. Alternating and symmetric versions; class-2 nilpotent groups (PROVED, same dependencies as R1)

Let B: U × V → W be any bilinear map over any field.
- Alternating doubling: ω((u,v),(u',v')) = (B(u,v') − B(u',v), u∧u', v∧v') on U⊕V.
- Symmetric doubling: σ((u,v),(u',v')) = (B(u,v') + B(u',v), u·u', v·v'), with u·u' ∈ Sym²U.

**Lemma R3.** (a) In the orthogonality graph of ω on P(U⊕V), with x ~ x' iff ω(x,x') = 0, which for alternating ω is the same as span(x,x') being a totally isotropic 2-plane, the points [u,0] and [u',0] (or [0,v]) are connected iff [u] and [u'] are connected in G_B. Mixed points with B(u,v) ≠ 0 are isolated.
(b) The same holds for σ, in every characteristic, and there all mixed points are isolated.
*Proof.* (a) Suppose ω(x,x') = 0 with x ≠ x'. Then the nonzero first coordinates are parallel to some u_*, and the nonzero second coordinates to some v_*. Write u = αu_*, u' = α'u_*, v = βv_*, v' = β'v_*. The W-component gives (αβ' − α'β)B(u_*,v_*) = 0. If B(u_*,v_*) ≠ 0 then x ∝ x', a contradiction. So whenever the supports of x, x' contain both a U-point and a V-point, they form a G_B-edge. The rest is the support argument of R1(ii). (b) Sym(U) is a domain, so u·u' = 0 forces u = 0 or u' = 0, and likewise for v. The only adjacencies left are [u,0] ~ [0,v'] with B(u,v') = 0. ∎

**Theorem R3.** Take B from R1. Then:
(i) For the fixed alternating ω over Z (dimension 9k+18), connectivity of computable rational points by chains of isotropic 2-planes is c.e.-complete over every field of characteristic 0, with the same answer over each, and always connected in characteristic p. Here vertices are vectors, all of which are isotropic, and edges are isotropic 2-planes: this is the exact alternating analogue of t:lines.
(ii) The same holds for the fixed symmetric σ (orthogonality chains), in every characteristic.
(iii) Group form. Let N = Z^{9k+18} × Z^{m} with (v,w)(v',w') = (v+v', w+w'+β(v,v')), where β is the upper-triangular part of ω, so β − β^T = ω. N is finitely generated, torsion-free and nilpotent of class 2, with [x,y] = (0, ω(v_x,v_y)) and center {v = 0}, since ω has no radical. In the commuting graph of N (non-central elements, edges = commuting), deciding whether two given elements lie in the same component is c.e.-complete. The same holds for the Q-Lie algebra Q^{9k+18} ⊕ Q^m with bracket ω.
*Proof.* (i) and (ii) follow from Lemma R3 and Theorem R1. (iii): x ~ y iff ω(v_x, v_y) = 0, and the elements x with v_x on a given rational line all commute pairwise. So components of the commuting graph correspond to components of the projective ω-graph over Q, and every rational point has integral representatives. ∎

Prior-art check: one search on undecidability of commuting-graph connectivity in nilpotent groups found only work on finite groups (nilpotent-graph connectivity, recognition of commuting graphs). No undecidability result was found. The search was light: one query plus reading the result list. The Diophantine undecidability of class-2 nilpotent groups (Duchin–Liang–Shapiro, Garreta–Miasnikov–Ovchinnikov) concerns systems of equations with constants, which is a different problem (C17 in the log).

---

## Candidates set aside

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C1 | fixed (d,j) universal for F_j of hypersurfaces | DEAD | K2 | S1 Krull bound |
| C2 | quadrics universal | DEAD | K1 | finitely many orbits, so components are unirational |
| C3/C4 | smooth or singular cubics universal for lines | DEAD | K2 | δ ≤ 4 |
| C5 | planes on cubics, quartics, fixed d with growing N | DEAD | K2 | δ ≤ C(d+j,j) |
| C6 | Veronese/Segre/Grassmannian linear sections universal as schemes | CLASSICAL | K0 | building block |
| C9 | 1-generic B as smoothness replacement | DEAD | K1 | 1-generic ⟺ Z_B = ∅ |
| C10 | GKZ-nondegenerate B in large-W format | DEAD | K2 | if dim W ≥ dim U + dim V − 1, nondegenerate forces Z_B = ∅; otherwise OPEN (Q1) |
| C11 | R1 extended to conics | DEAD | K3 | a single conic joins all left vertices (R1 Remark 1); repaired by R2 |
| C12 | fully alternating φ ∈ Λ³V*, orthogonality φ(v,v',·)=0, via the naive embedding V⊕W* | DEAD | K3 | W*-points form a clique adjacent to every (v,0), so the graph is connected; other designs OPEN (Q3) |
| C13 | single statement containing Manin 7.2 and line-chains; reduction either way | DEAD (as stated) | K1 | rook chains need u ≠ 0, not expressible in QBLIN (zero vectors trivialize); QBLIN is hard for every nonzero B while rook connectivity is trivial for e.g. inner products on Q^n (n ≥ 3) and empty for 1-generic B. The common source is Mikhailova/Nies–Sorbi with the same marks, stated uniformly in R1/R2 |
| C14 | fixed alternating trilinear form, isotropic 3-planes, fixed dimension | DEAD | K2 | single hyperplane section of G(3,n), Krull |
| C15 | "orbit problem for matrix groups" itself as the theorem | K0 | K0 | Bogopolski–Martino–Ventura; used as the honest core of R1 |
| C16 | smooth complete intersection of quadrics with F_1 = W | OPEN | — | count below (Q1) |
| C17 | commuting-graph undecidability already known | not found | K0 | light search; Diophantine results are a different problem |

---

## Open questions, ranked

1. **Smooth order-3 version (analogue of t:fano).** Is every W the line scheme of a smooth complete intersection of quadrics? Equivalently, is every W equal to T_B for a GKZ-nondegenerate B, i.e. with Z_B smooth of expected dimension? Heuristic: the paper's Nakayama test at degree 2 gives rank ≥ 1 per quadric at in-span test points, ≥ 2 on lines meeting S once, and ≥ 3 on generic lines. With p quadrics in P^N the requirements are p > 2m − 2 + dim W (m = dim of the span of S), 3p > 2N − 2, and N − p > 2 dim S. These are simultaneously satisfiable with N ≫ m. A rigorous stratified count is the next round's best target. If it works, combining it with R2's abelian design should give a smooth rook machine.
2. Dichotomy for rook connectivity: for which fixed B over Q is G_B-connectivity decidable? (Compare Theorem B of 2612.00484, where finiteness of I_B decides.)
3. Fully alternating trilinear forms φ ∈ Λ³V*: a machine theorem for φ(v,v',·)=0-chains or for isotropic-3-plane chains.
4. Minimal degree d(W) for line schemes: the lower bound is δ(W) − 1 (S1); there is no explicit upper bound (the paper is non-explicit).
5. An explicit small instance: replace Nies–Sorbi with an explicit f.p. group with m-complete word problem and compute dim N in R3(iii).

