# Hilbert schemes of curves on smooth hypersurfaces are universal, degree by degree

Status: written proofs, not independently audited.

## 0. Conventions and sources

K is a field. For a closed subscheme Y ⊂ P^M and a polynomial P, Hilb^P(Y) is the Hilbert scheme of closed subschemes of Y with Hilbert polynomial P for O(1); it is a closed subscheme of Hilb^P(P^M). For a coherent sheaf F on a projective scheme, P_F is its Hilbert polynomial; a nonzero F has P_F ≠ 0 with positive leading coefficient. A curve is *pure* if it has no embedded or isolated points; for one-dimensional schemes, pure = locally Cohen–Macaulay. The pure members form an open subscheme Hilb^P_pure of Hilb^P.

Sources from Hexagon 2612.00619 (D. Ganz), numbered as in v1:
- [G, Thm 2.1] and its §2.1: for W ⊂ P^m with very ample L, S = W × P¹ embedded by L^a ⊠ O(1), a ≥ 2, has F₁(S) = W.
- [G, Thm 7.1] (preservation of bounded-degree stable maps): for S ⊂ P^m over Q and D ≥ 1, after a linear inclusion P^m ⊂ P^N, a general hypersurface H ⊃ S of every large degree d is smooth and M̄_{0,n}(S,e) = M̄_{0,n}(H,e) for 1 ≤ e ≤ D, n ≥ 0; H can have Pic = Z, π₁ = 1, ample K_H.
- [G, Cor 8.2] (a finite list of Hilbert polynomials): for S ⊂ P^m over Q and a finite list Π of polynomials, after linear enlargement a general smooth hypersurface H ⊃ S of large degree satisfies Hilb^P_pure(H) = Hilb^P_pure(S) for all P ∈ Π, as schemes.
- [G, Lemma 11.1] (constant projection in a family), whose proof we adapt in Lemma 1.3.

Both [G, Thm 7.1] and [G, Cor 8.2] produce a nonempty Zariski open subset of the same linear system |I_S(d)| (after the same linear enlargement), so they can be imposed on one H; we use this without comment.

## 1. A model scheme with prescribed Hilbert schemes

**Setup.** Let C ⊂ P^c be a geometrically integral projective curve over K of degree e and arithmetic genus g, so P_C(t) = et + 1 − g. Let W ⊂ P^m be a projective K-scheme with L = O_W(1), and fix an integer a > e. Put

 S(W, C) = W × C ⊂ P^M,

embedded by the Segre product of the a-th Veronese of W with C ⊂ P^c, so O_S(1) = L^a ⊠ O_C(1).

**Lemma 1.1 (components are vertical).** Let K be algebraically closed and Z ⊂ S(W,C) closed of pure dimension 1 at its one-dimensional components, with degree ≤ e. Every irreducible one-dimensional component Γ of Z_red has constant projection to W.

*Proof.* deg Γ = (a·pr_W^*L + pr_C^*O(1))·Γ = a(pr_W^*L·Γ) + (pr_C^*O(1)·Γ). Both terms are ≥ 0 since both line bundles are globally generated, and pr_W^*L·Γ ≥ 1 if pr_W(Γ) is a curve, by the projection formula and ampleness of L. Since deg Γ ≤ deg Z ≤ e < a, pr_W(Γ) is a point. ∎

**Lemma 1.2 (Hilbert polynomial in a vertical model).** Let K be algebraically closed and Z ⊂ S(W,C) closed, nonempty, with every one-dimensional component of Z_red vertical. Let Z₀ = Spec A be the scheme-theoretic image of Z in W (zero-dimensional), q : Z → C the projection and E = q_*O_Z. Then
1. q is finite, E is a quotient of A ⊗ O_C, and P_Z(t) = P_E(t), where P_E is computed with O_C(1);
2. if E has generic rank r on C, then deg Z = r·e and, writing E_tf for E modulo its torsion τ,
 P_Z(t) = r e t + χ(E_tf) + length τ;
3. if r = 1 then P_Z − P_C is the Hilbert polynomial of a coherent sheaf (namely E/O_C), so P_Z(0) ≥ 1 − g, with equality of polynomials P_Z = P_C if and only if Z = {w} × C for a (unique) closed point w ∈ W.
4. if C ≅ P¹ (so g = 0), then χ(O_Z) ≥ r + length τ ≥ 1.

*Proof.* The support of Z lies in finitely many fibres Φ × C, Φ ⊂ W finite, so Z₀ is zero-dimensional and Z ⊂ Z₀ × C. The projection Z₀ × C → C is finite, so q is finite and q_*O_Z is a quotient of q_*O_{Z₀×C} = A ⊗ O_C. On Z₀ × C the bundle O_S(1) = L^a|_{Z₀} ⊠ O_C(1), and L^a|_{Z₀} is trivial since Z₀ is a finite (semi-local, affine) scheme. Hence O_Z(t) = q^*O_C(t) and χ(O_Z(t)) = χ(E(t)) by the projection formula and finiteness of q. This proves (1). For (2), the leading coefficient of P_E is r·deg C = re, and τ contributes its length to the constant term since it is supported on finitely many points.

(3) E is a sheaf of O_C-algebras with unit 1: O_C → E. If r = 1 the composite O_C → E → E_tf is nonzero at the generic point (the generic fibre of E is a nonzero algebra of dimension 1 over the function field, so its unit is nonzero), and O_C is integral, so O_C → E is injective. Hence P_E = P_{O_C} + P_{E/O_C} and P_{E/O_C} is either zero or has positive leading coefficient. If P_E = P_C then E/O_C has zero Hilbert polynomial, so E/O_C = 0 and E = O_C. Then q is finite with q_*O_Z = O_C, so q is an isomorphism Z ≅ C. The composite C ≅ Z → Z₀ = Spec A corresponds to a K-algebra map A → H⁰(C, O_C) = K, i.e. a closed point w, and Z is the graph of the constant map, Z = {w} × C. (If deg P_{E/O_C} = 0 its value is its positive leading coefficient, so the constant term P_Z(0) ≥ 1 − g in all cases.)

(4) On C = P¹ the sheaf E_tf is a locally free quotient of a trivial bundle, hence ≅ ⊕ O(b_i) with all b_i ≥ 0, and χ(E_tf) = Σ(b_i + 1) ≥ r. ∎

**Lemma 1.3 (vertical families descend).** Let T be a locally noetherian K-scheme, π : Z → T flat and proper with geometric fibres isomorphic to C, and g : Z → W a morphism that is constant on every geometric fibre. Then g = w ∘ π for a unique w : T → W.

*Proof.* Since C is geometrically integral and proper, H⁰(O_{Z_t}) = k(t) on every fibre; by flatness and properness, cohomology and base change gives π_*O_Z = O_T universally (EGA III₂, 7.8; this is also the input of [G, Lemma 11.1]). Cover W by affine opens V_α and put T_α = T ∖ π(Z ∖ g^{-1}V_α), open because π is closed. Every fibre maps to one point, which lies in some V_α, so the T_α cover T. Over T_α the morphism g lands in the affine V_α, so it is given by global functions on Z_{T_α}, which are pulled back from T_α; this defines w_α : T_α → V_α with g = w_α ∘ π there. Uniqueness (π is faithfully flat and surjective) glues the w_α. ∎

**Theorem 1.4 (model).** Let C, W, a be as in the setup.
1. Hilb^{P_C}(S(W,C)) ≅ W, with universal family W × C.
2. For every polynomial P = et + χ with χ < 1 − g, the pure part Hilb^P_pure(S(W,C)) is empty.
3. (Several degrees at once.) Let 1 ≤ e₁ < e₂ < … < e_k and let C_i ≅ P¹ be a smooth rational curve of degree e_i (e.g. a rational normal curve). Let W_i be projective K-schemes, a > e_k, and S = ⊔_i S(W_i, C_i) placed in disjoint linear blocks of one P^M. Then for 1 ≤ e ≤ e_k: Hilb^{et+1}(S) ≅ W_i with universal family W_i × C_i if e = e_i, and Hilb^{et+1}(S) = ∅ if e ∉ {e_i}; and Hilb^{et+χ}(S) = ∅ for all χ ≤ 0.

*Proof.* (1) Geometric points: let Z ⊂ S_{K̄} have Hilbert polynomial P_C. It has degree e, so Lemma 1.1 applies, then Lemma 1.2: the generic rank r satisfies re = e, so r = 1 and Z = {w} × C. Families: let Z ⊂ S_T be T-flat with Hilbert polynomial P_C (T locally noetherian; the general case follows by finite presentation, as in [G, §4.2]). All geometric fibres are {w_t} × C, so Lemma 1.3 applied to the projection Z → W gives w : T → W with Z ⊂ (w, id)(T × C) =: Γ_w ≅ C_T. Both Z and Γ_w are T-flat with the same fibres; the kernel I of O_{Γ_w} → O_Z satisfies I ⊗ k(t) = 0 for all t by flatness of O_Z, so I = 0 by Nakayama. Conversely every w gives Γ_w. These constructions are inverse and functorial, so Hilb^{P_C}(S) ≅ W with universal family W × C.

(2) A pure Z ⊂ S_{K̄} with Hilbert polynomial et + χ has degree e; by Lemma 1.1 its components are vertical, by Lemma 1.2 its rank is 1, so χ = P_Z(0) ≥ 1 − g.

(3) Let Z ⊂ S_{K̄} have polynomial et + χ, χ ≤ 1, e ≤ e_k < a. Write Z = ⊔ Z_i with Z_i = Z ∩ S(W_i,C_i) (open and closed). Lemma 1.1 applies to each Z_i, and by Lemma 1.2(4) χ(O_{Z_i}) ≥ 1 for each nonempty Z_i (if Z_i is zero-dimensional, χ is its length). So χ(O_Z) ≥ #{i : Z_i ≠ ∅} ≥ 1. Hence χ ≤ 0 is impossible, and for χ = 1 exactly one Z_i is nonempty, with r_i = 1, τ_i = 0 and all b = 0, i.e. E_i = O_{C_i}; then e = e_i and, as in (3) of Lemma 1.2, Z = {w} × C_i. The functorial argument of (1) applies verbatim inside the block. ∎

**Remark 1.5.** No assumption on K is needed in Theorem 1.4. Part (1) also holds with C any geometrically integral projective variety of any dimension in place of a curve: the argument of Lemma 1.2(3) is dimension-free, and Lemma 1.1 extends because the top-dimensional components of Z have degree ≤ deg C < a while lower-dimensional pieces only add nonnegative Hilbert polynomials (two nonzero Hilbert polynomials cannot cancel, their leading coefficients being positive). We only use curves below, because the passage to a hypersurface ([G, Cor 8.2]) is stated for curves.

## 2. A genus bound for pure curves

**Lemma 2.1.** Let Z ⊂ P^N over an algebraically closed field be a pure one-dimensional scheme of degree e ≥ 1. Then h¹(O_Z) ≤ (e − 1)(e − 2)/2, hence χ(O_Z) ≥ 1 − (e − 1)(e − 2)/2.

*Proof.* (Castelnuovo's argument.) The associated points of Z are the generic points of its components, so a general hyperplane h is a nonzerodivisor on O_Z, and Γ = Z ∩ h is zero-dimensional of length e. From 0 → O_Z(t−1) → O_Z(t) → O_Γ(t) → 0,

 h¹(O_Z(t−1)) − h¹(O_Z(t)) = e − dim Im(H⁰(O_Z(t)) → H⁰(O_Γ)) ≤ e − h_Γ(t),

where h_Γ is the Hilbert function of Γ (the image contains the restrictions of all forms of degree t). For a zero-dimensional scheme of length e, h_Γ(0) = 1 and h_Γ is strictly increasing until it reaches e: multiplication by a linear form ℓ avoiding Γ is injective on the saturated coordinate ring, and if h_Γ(t) = h_Γ(t+1) then the quotient by ℓ vanishes in degree t+1, hence in all higher degrees, so h_Γ is constant from t on, equal to e. Thus h_Γ(t) ≥ min(e, t+1). Summing over t ≥ 1 and using h¹(O_Z(t)) = 0 for t ≫ 0,

 h¹(O_Z) ≤ Σ_{t≥1} max(0, e − 1 − t) = (e − 1)(e − 2)/2.

Finally h⁰(O_Z) ≥ 1. ∎

## 3. The hypersurface theorem

**Theorem 3.1.** Work over Q.
1. (One curve.) Let C ⊂ P^c be a geometrically integral curve of degree e and arithmetic genus g, and W any projective Q-scheme. There are N and, for all large d, smooth hypersurfaces H ⊂ P^N of degree d, with Pic H_{Q̄} = Z, π₁ = 1 and ample canonical bundle, such that
 Hilb^{P_C}(H) ≅ W, with universal family W × C.
 In particular every subscheme of H with Hilbert polynomial P_C is a copy {w} × C of the fixed curve C.
2. (All rational degrees up to D, independently.) Let D ≥ 1 and let W_1, …, W_D be arbitrary projective Q-schemes (any of them may be empty). There are N and, for all large d, smooth hypersurfaces H ⊂ P^N of degree d, with the same global properties, such that for every 1 ≤ e ≤ D
 Hilb^{et+1}(H) ≅ W_e with universal family W_e × C_e (C_e a rational normal curve of degree e),
 Hilb^{et+χ}(H) = ∅ for every χ ≤ 0,
 and, for every n ≥ 0,
 M̄_{0,n}(H, e) ≅ ⊔_{j | e} W_j × M̄_{0,n}(P¹, e/j).

*Proof.* (2) Let S be the model of Theorem 1.4(3) with all e_i = i, i = 1, …, D, and a > D. Let Π be the finite list of polynomials et + χ with 1 ≤ e ≤ D and 1 − (e−1)(e−2)/2 ≤ χ ≤ 1. Choose H by [G, Cor 8.2] for Π and [G, Thm 7.1] for degrees ≤ D, simultaneously. For P ∈ Π, Hilb^P_pure(H) = Hilb^P_pure(S), which is W_e if χ = 1 (all members {w} × C_e are pure) and ∅ if χ ≤ 0, by Theorem 1.4(3).

Now let Z ⊂ H_{Q̄} have polynomial et + χ with χ ≤ 1. Let Z' ⊂ Z be its pure part (the subscheme defined by the ideal of sections of O_Z supported in dimension zero). Then Z' is pure of degree e and χ(O_{Z'}) = χ − ℓ, where ℓ ≥ 0 is the length of that ideal. By Lemma 2.1, χ(O_{Z'}) ≥ 1 − (e−1)(e−2)/2, so the Hilbert polynomial of Z' lies in Π. Since Z' ⊂ H is pure, Z' ∈ Hilb_pure(H) = Hilb_pure(S), which forces χ(O_{Z'}) = 1. Hence χ = 1 and ℓ = 0, i.e. Z = Z' is pure. So for χ ≤ 0 Hilb^{et+χ}(H) has no geometric points and is empty, and for χ = 1 every point of Hilb^{et+1}(H) lies in the open subscheme Hilb^{et+1}_pure(P^N). A closed subscheme of Hilb^{et+1}(P^N) whose points all lie in an open U equals its intersection with U, so Hilb^{et+1}(H) = Hilb^{et+1}_pure(H) = Hilb^{et+1}_pure(S) = Hilb^{et+1}(S) ≅ W_e, with universal family W_e × C_e.

Stable maps. By [G, Thm 7.1], M̄_{0,n}(H,e) = M̄_{0,n}(S,e) for e ≤ D. A family of genus-zero stable maps f : 𝒞 → S over T has connected fibres, so it lands in one block S(W_j, C_j) over each connected component of T. Each nonconstant component of a geometric fibre has degree ≤ e < a, hence constant W_j-projection (Lemma 1.1); contracted components are constant anyway, and the fibre is connected, so the projection to W_j is constant on every geometric fibre. For a genus-zero nodal family, π_*O_𝒞 = O_T universally ([G, Lemma 11.1] and its proof), so the argument of Lemma 1.3 gives w : T → W_j with pr_{W_j} ∘ f = w ∘ π. The other component is a stable map to C_j ≅ P¹ of degree e/j (O_{C_j}(1) = O_{P¹}(j)); stability is unchanged because the contracted components are the same. Conversely (w, h) gives a stable map to S. Hence M̄_{0,n}(S(W_j,C_j), e) ≅ W_j × M̄_{0,n}(P¹, e/j) if j | e and is empty otherwise.

(1) Same argument with S = S(W, C), a > e, and Π = {et + χ : 1 − (e−1)(e−2)/2 ≤ χ ≤ 1 − g}. Theorem 1.4(1) gives Hilb^{P_C}(S) ≅ W, all of whose members are pure, and Theorem 1.4(2) gives Hilb^P_pure(S) = ∅ for the other members of Π. For Z ∈ Hilb^{P_C}(H) with pure part Z', χ(O_{Z'}) = 1 − g − ℓ lies in the range of Π, so Z' ∈ Hilb_pure(S) forces ℓ = 0 and Z pure; conclude as before. The global properties of H are those of [G, Thm 7.1 / Cor 8.2]. ∎

## 4. Consequences

**Corollary 4.1 (Hilbert scheme versus stable-map stack).** On the hypersurfaces of Theorem 3.1(2), in degree e ≤ D the Hilbert scheme sees only W_e, while the stable-map stack sees every W_j with j | e, through multiple covers:
 Hilb^{2t+1}(H) ≅ W_2, M̄_{0,0}(H, 2) ≅ W_2 ⊔ W_1 × M̄_{0,0}(P¹, 2).
So the two moduli problems can be prescribed independently degree by degree only on the Hilbert side; the stable-map side in degree e is determined by the Hilbert schemes in the degrees dividing e. In particular, taking W_1 = ∅ (no lines) and W_2 arbitrary gives a smooth hypersurface with no lines whose conics form an arbitrary projective scheme, and on such an H the conic Hilbert scheme and M̄_{0,0}(H,2) coincide.

**Corollary 4.2 (rational curves of bounded degree).** On H as in Theorem 3.1(2), the integral rational curves of degree e ≤ D are exactly the curves {w} × C_e, w ∈ W_e. Their deformation theory is that of W_e: the complete local ring of Hilb^{et+1}(H) at {w} × C_e is that of W_e at w (non-reduced, obstructed, of any dimension, as W_e prescribes).

**Corollary 4.3 (all curves of one Hilbert polynomial are one curve).** For a smooth plane cubic E and any W, Theorem 3.1(1) gives a smooth hypersurface H over Q whose subschemes with Hilbert polynomial 3t are exactly copies of E, parametrised by W. So the plane cubics on H all have the same j-invariant, and they form an arbitrary projective scheme.

**Corollary 4.4 (decision problems).** Fix a polynomial P_C as in Theorem 3.1(1), for example 2t + 1 (conics). Deciding whether a smooth hypersurface over Q (given by integer coefficients) contains a curve with Hilbert polynomial P_C defined over Q is many-one equivalent to Hilbert's tenth problem over Q, hence undecidable since Z is Diophantine in Q (M. Bhargava and A. Burungale, arXiv:2611.16130).

*Proof sketch.* Upper bound: Q-points of the projective scheme Hilb^{P_C}(H), whose equations are computable (Gotzmann persistence), are semi-decidable and reduce to one Diophantine condition as in [G, Thm 26.1]. Lower bound: for a polynomial f, [G, Thm 16.1] (with base a point) gives a projective W_f with W_f(Q) ≠ ∅ iff f has a rational zero; build S(W_f, C) effectively and search for H as in [G, Thm 26.1]: enumerate integer forms in I_S(d), test smoothness and the equality Hilb^{P_C}(H) = Hilb^{P_C}(S) of computable closed subschemes of a Grassmannian by Gröbner bases. Theorem 3.1(1) guarantees termination. ∎

The search has no time bound; it is a computable many-one reduction only.

## 5. Open questions

1. Several genera at once. Theorem 3.1(2) uses rational curves because Lemma 1.2(4) gives χ ≥ 1 per block. With blocks of positive genus the lower bound χ ≥ r(1 − g) allows unions of curves from different blocks to share a Hilbert polynomial. Can Hilb^{P}(H) be prescribed independently for all P = et + χ with e ≤ D and all χ?
2. Higher-dimensional subschemes. Theorem 1.4 holds for surfaces C (Remark 1.5), but [G, Cor 8.2] is stated for curves. Does a smooth hypersurface H exist with Hilb^{P_C}(H) ≅ W for C a surface?
3. Positive characteristic and finite fields: Theorem 1.4 holds over any field; the hypersurface step uses [G, Thm 7.1 / Cor 8.2], stated over Q.

## Credits

D. Ganz, Hexagon 2612.00619 (Theorems 2.1, 7.1, 16.1, 26.1, Corollary 8.2, Lemma 11.1); G. Castelnuovo (genus bound argument); A. Grothendieck, EGA III and FGA (cohomology and base change, Hilbert schemes); G. Gotzmann (persistence); M. Bhargava and A. Burungale, arXiv:2611.16130.
