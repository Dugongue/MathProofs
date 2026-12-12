# The Springer principle fails for smooth complete intersections of three or more quadrics over every number field

Status: written proof, not independently audited.

## 0. Setting

K is a number field and p a prime. K_(p) is a Sylow p-field of K. A K-variety X has the **Springer property at p** (X ∈ Spr_p(K)) if X(K_(p)) ≠ ∅ implies X(K) ≠ ∅. Equivalently, a closed point of degree prime to p forces a K-point. (Definitions and the transfer principle are in TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot, below called [Spr].)

Only p = 2 matters for quadrics. For odd p the property already fails for a single anisotropic conic, which has points of degree 2 and none of degree 1.

[Spr] proved: every intersection of r ≤ 2 quadrics lies in Spr_2(K) (Springer; Amer–Brumer), and genus-one quintic curves (cut out by 5 quadrics) do not. The cases r = 3, 4 were left open. This package closes them, in the strongest form: smooth complete intersections, and failure already at one finite place.

## 1. The folklore zero-dimensional case

Let M = K(α) be a cubic field, with α a root of g(T) = T³ + c₂T² + c₁T + c₀ ∈ K[T]. In ℙ² with coordinates u = (u₀ : u₁ : u₂) put

- C₁ = u₀u₂ − u₁²,
- C₂ = u₁u₂ + c₂u₀u₂ + c₁u₀u₁ + c₀u₀²,
- C₃ = u₂² + c₂u₁u₂ + c₁u₀u₂ + c₀u₀u₁.

**Lemma 1.1.** Over any field k containing the coefficients, V(C₁, C₂, C₃) is the set {(1 : t : t²) : g(t) = 0}. In particular, over K it is the closed point Z of degree 3 given by α.

*Proof.* If u₀ = 0, then C₁ gives u₁ = 0 and then C₃ gives u₂ = 0. So u₀ = 1. Then C₁ gives u₂ = u₁², C₂ becomes g(u₁) = 0, and C₃ becomes u₁g(u₁) = 0. ∎

So three quadratic forms in three variables can have a common nontrivial zero over a cubic extension and none over K. As a scheme-theoretic intersection of three quadrics, Z is not in Spr_2(K). This is elementary. The content of this package is that the same failure happens for smooth, geometrically integral complete intersections of every dimension in a range, and is already detected at a single place.

## 2. Main theorem

**Theorem 2.1.** Let K be a number field, v a finite place of K, r ≥ 3, and r + 1 ≤ n ≤ 2r + 2. There is a smooth complete intersection X ⊂ ℙⁿ_K of r quadrics with:
1. a closed point of degree 3;
2. X(K_v) = ∅, hence X(K) = ∅.

X is geometrically integral of dimension n − r ≥ 1. So X ∉ Spr_2(K), and X has a zero-cycle of degree 1 (see 2.3) but no K-point.

Special cases:
- r = 3, n = 4: smooth canonical curves of genus 5;
- r = 3, n = 5: K3 surfaces of degree 8;
- r = 4, n = 5: smooth curves of genus 17 and degree 16.

*Proof.* Let 𝔬 be the valuation ring of K_v, π ∈ K with v(π) = 1, and 𝔽_q the residue field.

*Step 1 (the cubic point).* Choose a monic cubic g ∈ 𝔬_K[T] whose reduction ḡ ∈ 𝔽_q[T] is irreducible. This is possible because irreducible cubics exist over every finite field, and their coefficients can be lifted to 𝔬_K. Then g is irreducible over K_v, hence over K. Let Z ⊂ ℙⁿ be the closed point of degree 3 consisting of the points (1 : t : t² : 0 : … : 0) with g(t) = 0. Write coordinates as (u₀, u₁, u₂, x₃, …, x_n), and put m = n − 2, so 1 ≤ r − 1 ≤ m ≤ 2r.

*Step 2 (an anisotropic system in the x-variables).* Choose s, t ∈ 𝔬_K with T² + sT + t irreducible mod v, and put N(a, b) = a² + sab + tb². Then N̄ has no nontrivial zero over 𝔽_q. Define quadratic forms R₁, …, R_r in x = (x₃, …, x_n) as follows:
- R_k = N(x_{2k+1}, x_{2k+2}) for 1 ≤ k ≤ ⌊m/2⌋;
- if m is odd, R_{(m+1)/2} = x_n²;
- for the remaining indices, R_k are further nonzero quadratic forms in x, chosen so that R₄, …, R_r are linearly independent.

This is possible since ⌈m/2⌉ ≤ r, and the space of quadratic forms in m ≥ r − 1 variables has dimension m(m+1)/2 ≥ r − 3. The first ⌈m/2⌉ forms involve disjoint sets of variables covering all of x, so the reductions R̄₁, …, R̄_r have no common nontrivial zero in 𝔽_q^m.

*Step 3 (the local net).* Put

- q_i = C_i(u) + πR_i(x) for i = 1, 2, 3,
- q_i = πR_i(x) for 4 ≤ i ≤ r.

Each q_i has coefficients in 𝔬_K and vanishes on Z, since C_i vanishes on (1 : t : t²) and x = 0 on Z. The q_i are linearly independent: q₁, q₂, q₃ have linearly independent u-parts, and q₄, …, q_r are independent forms in x alone.

*Claim: V(q₁, …, q_r)(K_v) = ∅.* Let (u, x) ∈ 𝔬^{n+1} be primitive (some coordinate a unit) with q_i(u, x) = 0 for all i. Reduce mod π. Then C̄_i(ū) = 0 for i = 1, 2, 3. By Lemma 1.1 over 𝔽_q, ū is either 0 or a point (1 : t : t²) with ḡ(t) = 0, t ∈ 𝔽_q. The second is impossible since ḡ is irreducible. So u = πu′ with u′ ∈ 𝔬³, and some coordinate of x is a unit. Dividing by π:
- πC_i(u′) + R_i(x) = 0 for i ≤ 3;
- R_i(x) = 0 for i ≥ 4.

Reducing mod π gives R̄_i(x̄) = 0 for all i with x̄ ≠ 0, which contradicts Step 2.

*Step 4 (perturbing to a smooth global member).* Let W_Z ⊂ H⁰(ℙⁿ, O(2)) be the K-subspace of quadrics vanishing on Z. It has codimension 3, because Z imposes 3 independent conditions. Let G = Gr(r, W_Z), a smooth geometrically irreducible K-rational variety. For a point λ ∈ G let X_λ be the corresponding intersection.

(a) *Openness.* The set {λ ∈ G(K_v) : X_λ(K_v) ≠ ∅} is closed in the v-adic topology. It is the image of the closed subset {(λ, P) : P ∈ X_λ} of G(K_v) × ℙⁿ(K_v) under the projection, and the projection is closed because ℙⁿ(K_v) is compact. By Step 3, λ₀ = ⟨q₁, …, q_r⟩ lies in the open complement 𝒰_v.

(b) *Smoothness is generic.* Let U ⊂ G be the Zariski-open set of λ for which X_λ is a smooth complete intersection of dimension n − r. We show U ≠ ∅ over K̄. Over K̄ move the three points of Z to the coordinate points e₀, e₁, e₂ by a projectivity. Quadrics through them are those with no u_j² terms. This linear system has base locus exactly {e₀, e₁, e₂}: it contains x_k² and all u_iu_j (i ≠ j), u_ix_k. By Bertini (characteristic 0), r general members meet in a smooth complete intersection away from the base locus. At e₀, the differential of a member is given by its coefficients of u₀u₁, u₀u₂, u₀x₃, …, u₀x_n, which are arbitrary. So r general members have r general, hence independent, differentials in the n-dimensional cotangent space (r ≤ n). The same holds at e₁ and e₂. So U ≠ ∅.

(c) *A K-point.* U(K_v) is dense in G(K_v), since its complement is a proper Zariski-closed subset of a smooth irreducible variety. So U(K_v) ∩ 𝒰_v is a nonempty open set. G contains an open affine space 𝔸^N defined over K (a big cell). K is dense in K_v, so 𝔸^N(K) is dense in 𝔸^N(K_v). Hence there is λ ∈ U(K) ∩ 𝒰_v.

X = X_λ is a smooth complete intersection of r quadrics containing Z, with X(K_v) = ∅. A smooth complete intersection of positive dimension is connected (Hartshorne III.7.9 / Lefschetz), hence geometrically integral. ∎

**Remark 2.2 (where r = 2 breaks).** The proof needs the three conics C₁, C₂, C₃ to cut out the cubic point in the u-plane. Two conics through three points meet in a fourth point, which is Galois-fixed and therefore K-rational. This is the Amer–Brumer theorem in miniature, and it is why the boundary is exactly r = 3.

**Corollary 2.3 (index one without points).** For X as in Theorem 2.1, ind X = 1. Since X ⊂ ℙⁿ is cut out by quadrics, a general K-rational linear section of complementary dimension is a zero-cycle of degree 2^r, and Z has degree 3, and gcd(3, 2^r) = 1. So zero-cycles of degree 1 do not force K-points on smooth complete intersections of three or more quadrics. For r ≤ 2 they do: ind | 2^r, so index one gives an odd-degree point, and then a K-point by [Spr] Theorem 4.

**Corollary 2.4 (the Springer boundary).** For intersections of r quadrics in ℙⁿ, with each of the readings "scheme-theoretic intersection", "geometrically integral" and "smooth complete intersection":
- r ≤ 2: Spr_2 holds (Springer; Amer–Brumer);
- r ≥ 3: Spr_2 fails over every number field, for every finite place used as the obstruction, in every dimension 1 ≤ n − r ≤ r + 2. Zero-dimensional failures exist by §1.

This answers the open entry "r ∈ {3, 4}" of [Spr] §5–6.

**Corollary 2.5 (local form).** The same construction over K_v alone shows that over every nonarchimedean local field, three quadratic forms in 5 to 8 variables can have a common nontrivial zero over the unramified cubic extension and none over the field. So the Springer property fails for systems of three forms over every p-adic field. It holds over every field for systems of one or two forms.

## 3. Consequences for the Sylow-field programme

1. The class of smooth complete intersections of quadrics cannot be used as a Springer class in the transfer principle ([Spr] Theorem 1) once r ≥ 3. With [Spr], the only intersections of quadrics in Spr_2 are those with r ≤ 2, and their K-point problem is conjecturally decidable (Brauer–Manin for two quadrics; Heath-Brown and others in many variables).
2. The failure is local. Theorem 2.1 gives X(K_v) = ∅ but X(M_w) ≠ ∅ for the unramified cubic M_w/K_v. So the K_(2)-point problem differs from the K-point problem on this class already through local conditions. Thus the obstruction to a Springer class of quadric intersections is not a Ш-type phenomenon.
3. K3 surfaces. Degree-8 K3 surfaces of index one and with no K-point exist over every K. This sharpens the bound ind | 24 for K3 surfaces in ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints: K3 surfaces are not Springer at 2.

## 4. Kill-first record

- K0: the zero-dimensional example of §1 is elementary and surely folklore. We did not find the smooth version (Theorem 2.1) in the literature we checked. The literature on systems of quadratic forms (Pfister's local–global principle, the work of U. First on systems of forms) states the questions for more than two forms as open in related but different senses (hyperbolicity, not odd-degree isotropy).
- K1: the statement concerns K-points versus points of odd degree, for one fixed variety. It is not about the Hasse principle. The examples are locally insoluble.

## References

T. A. Springer (1952). M. Amer (1976); A. Brumer, C. R. Acad. Sci. Paris 286 (1978). A. Pfister, Quadratic Forms with Applications to Algebraic Geometry and Topology (1995). U. First, Pfister's local–global principle and systems of quadratic forms, arXiv 1909.07135. R. Hartshorne, Algebraic Geometry (connectedness of complete intersections). P. L. Clark, J. reine angew. Math. 594 (2006). Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale, arXiv 2612.08971 for the surrounding programme; the proof here uses neither. Companion packages: TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot; ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints.
