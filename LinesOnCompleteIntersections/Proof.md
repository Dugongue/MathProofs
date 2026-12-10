# Lines on complete intersections: universality in every codimension, the codimension-one nature of cone lines, a sharp degree threshold, and undecidability

Status: written proof, not independently audited.

## 0. Conventions

K is a field, k̄ an algebraic closure. A *complete intersection* (CI) of type (d_1,…,d_c) is X = V(G_1,…,G_c) ⊂ P^N of pure dimension n = N − c, with all d_j ≥ 2 unless said otherwise. A CI with some d_j = 1 lies in a hyperplane, so a nondegenerate CI has all d_j ≥ 2. The *index* is i(X) = N + 1 − Σ d_j, so K_X = O_X(−i).

F(X) ⊂ G = Gr(2, N+1) is the scheme of lines (Fano scheme). It is the zero scheme of the section of ⊕_j Sym^{d_j} U^∨ (U the tautological rank-2 bundle) induced by (G_1,…,G_c). Since F represents the functor of families of lines contained in X, **F(X_1 ∩ X_2) = F(X_1) ∩ F(X_2)** as subschemes of G, and S ⊂ X implies F(S) ⊂ F(X). Every component of F(X) has dimension at least

 χ(X) := 2N − 2 − Σ_j (d_j + 1) = n + i − 3.

For a line L ⊂ X (X smooth along L) there is the normal sequence

 0 → N_{L/X} → O_L(1)^{N−1} → ⊕_j O_L(d_j) → 0,

given by a c × (N−1) matrix of binary forms (the normal partials ∂G_j/∂x_k restricted to L, deg d_j − 1), of rank c at every point of L. N_{L/X} has rank n − 1 and degree i − 2; T_{[L]}F = H⁰(N_{L/X}), obstructions in H¹(N_{L/X}).

For a scheme W of finite type and x ∈ W, e_x(W) = dim T_x W, and κ(W) := max_e (dim{x : e_x(W) = e} + e). κ is intrinsic (it does not depend on an embedding); κ(W) = 2 dim W for smooth W.

Earlier results used below:
- [SL] Hexagon 2612.00619: every projective scheme over an infinite field is the scheme of lines of a smooth hypersurface. The construction: S = W × P¹ embedded by O(2,1) (Segre–Veronese) satisfies F(S) = W, with universal line W × P¹; a general member X_1 of |I_S(d)|, d large, is smooth with F(X_1) = W.
- [SB] our package SchemeOfLinesSharpBounds, Theorem C: (1) with W ⊂ P^r_K, N_0 = (r+1)(r+2) − 1, a general member of |I_S(d)| in P^{N_0} has F = W once d ≥ ℓ + 2N_0 − 3 + max(1, ρ(W)); (2) for every N′ ≥ κ(W) + 3, after a general projection S ↪ P^{N′}, a general member of |I_S(d)|, d ≫ 0, has F = W. The F = W part of the argument (the dimension count over P = Proj Sym(I)) does not use the smoothness part, and it only needs the ambient to satisfy N′ ≥ 2 dim S + 1 for the projection to be a closed immersion.

## 1. Theorem A (universality in every codimension)

**Theorem A.** Let K be an infinite field, W a projective K-scheme, w = dim W, and c ≥ 1. For every N ≥ κ(W) + 2 + c there are degrees d_1 ≫ 0 and d_2, …, d_c ≫ 0 and a smooth complete intersection X ⊂ P^N_K of type (d_1,…,d_c), of dimension n = N − c ≥ κ(W) + 2, with

 F(X) ≅ W as schemes, with universal line W × P¹,

and this persists after every field extension. If W ⊂ P^r and N = N_0 = (r+1)(r+2) − 1 ≥ κ(W) + 2 + c, the degrees can be taken explicitly: d_1 ≥ ℓ + 2N_0 − 3 + max(1, ρ(W)) and d_j ≥ ℓ + 1 (j ≥ 2), with ℓ, ρ as in [SB, Thm C].

Since κ(W) is intrinsic and N_0 grows quadratically in r, re-embedding W linearly in a larger P^r makes N_0 ≥ κ(W) + 2 + c for any prescribed c.

**Lemma A.1 (Kleiman–Altman count for c members).** Let S ⊂ P^N_K be closed, K infinite, and d_1,…,d_c ≥ m + 1 where I_S(m) is globally generated. Assume κ(S) + c ≤ N. Then for (G_1,…,G_c) in a dense open subset of ∏_j H⁰(I_S(d_j)), X = V(G_1,…,G_c) is a smooth complete intersection of dimension N − c containing S.

*Proof.* (i) Off S. Write Λ_d = H⁰(I_S(d)). For x ∉ S pick G ∈ H⁰(I_S(d − 1)) with G(x) ≠ 0. The sections G·x_0, …, G·x_N lie in Λ_d and, on {G ≠ 0}, induce x ↦ [x_0 : … : x_N]. So the morphism P^N ∖ S → P(Λ_d^∨) is unramified. By Bertini for unramified morphisms (Jouanolou, *Théorèmes de Bertini et applications*, Thm 6.10, any characteristic, k̄-general member, and K-points exist in a dense open since K is infinite), V(G_1) ∖ S is smooth of pure dimension N − 1. The restriction of Λ_{d_2} to V(G_1) ∖ S is still unramified, so V(G_1, G_2) ∖ S is smooth of pure dimension N − 2, and so on. Hence X ∖ S is smooth of pure dimension N − c.
(ii) Dimension. Every component of X has dimension ≥ N − c, and κ(S) ≥ 2 dim S gives dim S ≤ κ(S) − dim S < N − c (if dim S ≥ 1; trivially if dim S = 0). So no component lies in S, X has pure dimension N − c, and X is a complete intersection.
(iii) Along S. Let z ∈ S, e = e_z(S). The differentials at z of elements of the stalk I_{S,z} span the conormal space C_z ⊂ T*_z P^N, the annihilator of T_z S, of dimension N − e. Since I_S(d_j − 1) is globally generated and d_j − 1 ≥ m, the map Λ_{d_j} → C_z, G ↦ dG(z), is surjective. X is smooth of dimension N − c at z iff dG_1(z), …, dG_c(z) are linearly independent. For a surjective linear map onto a space of dimension N − e ≥ c, the tuples whose images are dependent form a closed subset of codimension N − e − c + 1. So the incidence B_e = {(z, G) : z ∈ S_e, dG(z) dependent}, S_e = {e_z = e}, has dimension ≤ dim S_e + dim ∏Λ − (N − e − c + 1) < dim ∏Λ because dim S_e + e + c ≤ κ(S) + c ≤ N. Its projection is not dense. (The condition N − e ≥ c holds because e + c ≤ κ(S) + c ≤ N.) ∎

*Proof of Theorem A.* Let S ≅ W × P¹ ⊂ P^N be as in [SB, Thm C] (explicit embedding when N = N_0, a general projection otherwise; N ≥ κ(W) + 3 ≥ 2w + 3 = 2 dim S + 1, so the projection is a closed immersion). Then κ(S) = κ(W) + 2 (the invariant e_x is additive under × P¹), so κ(S) + c ≤ N. Let U_1 ⊂ H⁰(I_S(d_1)) be the dense open set of G_1 with F(V(G_1)) = W [SB, Thm C], and let U ⊂ ∏_j H⁰(I_S(d_j)) be the dense open set of Lemma A.1. Pick a K-point (G_1,…,G_c) of U ∩ (U_1 × ∏_{j≥2} H⁰(I_S(d_j))), which is nonempty and open. Then X = V(G_1,…,G_c) is a smooth CI, and

 W = F(S) ⊂ F(X) = F(V(G_1)) ∩ ⋂_{j≥2} F(V(G_j)) ⊂ F(V(G_1)) = W,

so F(X) = W as schemes, with universal line that of S, namely W × P¹. Formation of F commutes with base change, and so do the equalities. ∎

**Corollary A.2 (non-reducedness is governed by dimension alone).** Let c ≥ 1 and n ≥ 1. There is a smooth complete intersection of codimension c and dimension n (over any infinite field) whose scheme of lines is non-reduced iff n ≥ 3.

*Proof.* If n ≥ 3, apply Theorem A to W = Spec K[ε]/(ε²): κ(W) = 1, so any N ≥ 3 + c works, i.e. any n ≥ 3. If n = 1, X is a line (F = point) or contains no line. If n = 2, X is a smooth surface and N_{L/X} = O_L(L²) for each line L. If L² ≤ −1 then H⁰(N) = 0 and [L] is a reduced isolated point; if L² ≥ −1 then H¹(N) = 0 and F is smooth at [L]. ∎

So for every codimension the dimension threshold is n = 3, the same as for hypersurfaces (where the threshold in degree is d ≥ N ≥ 4, [SB, Thm B] with Yu's corollary). The degree threshold for c ≥ 2 is open (§6); Theorem B shows that the mechanism behind the hypersurface threshold does not exist in codimension ≥ 2.

Relation to earlier work. For hypersurfaces Theorem A is [SL]/[SB]. Our package TuringMachinesInFixedTensors (Thm E.1) gives smooth complete intersections of p quadrics with F(X) = F(S) for a special class of S, with p large and growing with the data. Theorem A fixes the codimension c in advance (c = 2 included) and reaches every n ≥ κ(W) + 2, at the cost of one equation of large degree.

## 2. Theorem B (cones of lines are a codimension-one phenomenon)

**Theorem B.** Let X ⊂ P^N be a smooth complete intersection of type (d_1,…,d_c), all d_j ≥ 2, of dimension n ≥ 3, over any field.
1. Every prime divisor Z of X is X ∩ V(f) for a form f of degree m ≥ 1, hence a complete intersection of type (d_1,…,d_c,m). Its linear span is V(f) ≅ P^{N−1} if m = 1, and P^N if m ≥ 2.
2. If c ≥ 2, no linear subspace of dimension ≤ N − 2 contains a divisor of X. In particular, for every point P ∈ X, X ∩ T_P X contains no divisor of X, and the variety C_P of lines in X through P satisfies dim C_P ≤ n − 3.
3. Consequently, if c ≥ 2, F(X) has no component of dimension n − 2 consisting of lines through one point. (For hypersurfaces such components exist: the Fermat-type cones of [SB, Thm B.2], which give all the minimal non-reduced examples d = N.)

*Proof.* Pass to k̄. (1) By Grothendieck–Lefschetz (SGA2, Exp. XII, Cor. 3.7; any field, dim ≥ 3), Pic X = Z·O_X(1). So O_X(Z) ≅ O_X(m) with m ≥ 1, and Z is the zero scheme of some s ∈ H⁰(O_X(m)). A complete intersection is projectively normal (the Koszul resolution gives H¹(I_X(m)) = 0), so s = f|_X for a form f of degree m, and Z = X ∩ V(f) as schemes. Since X is integral, f is a nonzerodivisor modulo (G_1,…,G_c), and I_Z = (G_1,…,G_c,f). Its degree-one part is K·f if m = 1 and 0 if m ≥ 2, because all d_j ≥ 2. The span of Z is the zero set of (I_Z)_1, which gives the claim.
(2) By (1) a divisor spans a space of dimension ≥ N − 1. T_P X ≅ P^n with n = N − c ≤ N − 2. Every line through P in X lies in T_P X, so the cone of such lines, of dimension dim C_P + 1, lies in X ∩ T_P X, and if it had dimension n − 1 it would contain a divisor of X. Hence dim C_P + 1 ≤ n − 2.
(3) A family of lines through P of dimension n − 2 is an (n − 2)-dimensional subvariety of C_P, excluded by (2). ∎

We did not find this statement in the literature in this form; it is a short consequence of Lefschetz and is probably known.

**Remark B.1 (why this matters for the non-reducedness threshold).** For hypersurfaces, the minimal non-reduced Fano schemes (d = N, [SB, Thm B.2]) come from X = {x₀^d + x₁^d + g(y) = 0}: through each of the d points of X on {y = 0} passes a cone of lines over {g = 0}, of dimension N − 3 = n − 2 ≥ χ, and each cone line is pencil-type (N_{L/X} = O(1)^{n−2} ⊕ O(2 − d)), so its tangent space has dimension 2n − 4 > n − 2. Theorem B kills exactly this mechanism for every c ≥ 2 and n ≥ 3. A smooth CI of codimension ≥ 2 with non-reduced F (which exists by Corollary A.2) must therefore have its non-reduced components sweep subvarieties along which the lines do not pass through a common point.

## 3. Theorem C (local bounds on F at a line)

**Theorem C.** Let X ⊂ P^N be a smooth CI of type (d_1,…,d_c), dimension n, Σ d_j ≥ c + 3 (i.e. X is not a quadric, a cubic hypersurface or a (2,2) intersection), L ⊂ X a line, e = dim T_{[L]}F(X), and r the minimal number of equations of the complete local ring of F(X) at [L] in a regular local ring of dimension e. Then

 e ≤ 2n − 4,  r ≤ e − χ(X) ≤ Σ_j (d_j − 1) − 2,

and e = 2n − 4 (equivalently e − χ = Σ(d_j − 1) − 2) iff N_{L/X} ≅ O(1)^{n−2} ⊕ O(i − n) ("pencil-type").

*Proof.* Write N_{L/X} = ⊕_{a=1}^{n−1} O(a_a), a_a ≤ 1 (subsheaf of O(1)^{N−1}), Σ a_a = i − 2, k₁ = #{a_a = 1}, k₀ = #{a_a = 0}. The O(1)-summands are the columns of the normal matrix that vanish identically after a constant change of coordinates. The remaining m = N − 1 − k₁ columns give a surjection O(1)^m → ⊕_j O(d_j) on L. For m = c this would be a square matrix whose determinant, of degree Σ(d_j − 1) > 0, vanishes somewhere. So m ≥ c + 1 and k₁ ≤ n − 2. Now h⁰(N) = 2k₁ + k₀. If k₁ = n − 2, the last summand has degree i − 2 − (n − 2) = i − n = c + 1 − Σd_j < 0, so h⁰ = 2n − 4. If k₁ ≤ n − 3, h⁰ ≤ 2k₁ + (n − 1 − k₁) ≤ 2n − 4, with equality only if k₁ = n − 3 and the other two summands are O. Then Σ a_a = n − 3 = i − 2, i.e. Σ d_j = c + 2, which is excluded. Locally at [L], F is cut out by Σ(d_j + 1) equations in the smooth (2N − 2)-dimensional G. Their linear parts have rank 2N − 2 − e. After eliminating, o = Σ(d_j + 1) − (2N − 2 − e) = e − χ equations of order ≥ 2 remain in e variables, so r ≤ o ≤ 2n − 4 − (n + i − 3) = n − i − 1 = Σ d_j − c − 2. ∎

**Corollary C.1 (necessary conditions for universality).** If F(X) ≅ W for a smooth CI X of dimension n and type (d_j), then n ≥ 2 + ⌈e_x(W)/2⌉ and Σ(d_j − 1) ≥ r_x(W) + 2 for every x ∈ W. Theorem A reaches every n ≥ κ(W) + 2. For W a fat point of embedding dimension 1 (κ = e = 1) the two bounds meet at n = 3.

## 4. Theorem D (a sharp degree threshold, via the Barth–Ionescu theorem)

**Theorem D.** Work over C.
1. (Unconditional, complete intersections.) Let X be a smooth CI of dimension n with Σ d_j ≤ N − 2 (index i ≥ 3). Then F(X) ≠ ∅, every point of X lies on a family of lines of dimension ≥ i − 2, and every component of F(X) has dimension ≥ n + i − 3 ≥ n.
2. (Assuming the Barth–Ionescu theorem, Hexagon 2612.01065.) Let X ⊂ P^N be smooth, irreducible, nondegenerate, of dimension n ≥ 2 and degree d ≤ n − 1. Then F(X) ≠ ∅ and every component of F(X) has dimension ≥ n. More precisely, either X ≅ Gr(2,5) ⊂ P⁹ with F(X) the flag variety Fl(1,3;5) of dimension 8, or X is a CI of codimension c with every component of F(X) of dimension ≥ n + c − 1.
3. (Sharpness.) For every n ≥ 2 a general smooth hypersurface of degree n in P^{n+1} has F(X) nonempty, smooth, of pure dimension n − 1. So the threshold d ≤ n − 1 in (2) is sharp.
4. (Universality needs degree at least the dimension.) If X is smooth nondegenerate with F(X) ≅ W and dim X > dim W, then deg X ≥ dim X (given 2612.01065; unconditional for CIs in the form Σ d_j ≥ N − 1). This applies to every X of Theorem A, since there n ≥ κ(W) + 2 > dim W.

*Proof.* (1) For x ∈ X, choose affine coordinates with x at the origin and T_x X = {v = 0}. Lines through x in direction [w] ∈ P(T_x X) = P^{n−1} are cut out by the homogeneous components of degree 2,…,d_j of the G_j restricted to T_xX: Σ(d_j − 1) = n + 1 − i equations. For i ≥ 2 they have a common zero, and every component of the zero set has dimension ≥ i − 2. Every component of F has dimension ≥ χ = n + i − 3 ≥ n.
(2) If d = 1 then X = P^n and F = Gr(2, n+1) has dimension 2n − 2 ≥ n. If d ≥ 2, by 2612.01065 X is a CI or Gr(2,5). Lines on Gr(2,5) in the Plücker embedding are the pencils {V_1 ⊂ Λ ⊂ V_3}, so F ≅ Fl(1,3;5), of dimension 4 + 4 = 8 ≥ 6. Otherwise X is a CI of type (d_j), all d_j ≥ 2 (nondegenerate), so Σ d_j ≤ ∏ d_j = d ≤ n − 1 and i = n + c + 1 − Σ d_j ≥ c + 2 ≥ 3. By (1) every component has dimension ≥ n + i − 3 ≥ n + c − 1.
(3) The index is 2, so X is covered by lines and F ≠ ∅. For a general hypersurface of degree d with 2N − 3 − d ≥ 0, F is smooth of dimension 2N − 3 − d (classical: Barth–Van de Ven; Altman–Kleiman). Here that is 2(n+1) − 3 − n = n − 1.
(4) If deg X ≤ dim X − 1, then by (2) every component of F(X) has dimension ≥ dim X > dim W. ∎

Theorems A and D together locate universality: below degree n it fails outright (F(X) is too big), and in high degree it holds in every codimension. Where in between it starts is open, as is the analogous non-reducedness threshold (§6).

## 5. Theorem E (deciding rational lines on complete intersections)

**Theorem E.** Fix c ≥ 1. Consider the problem LINE_c(Q): given integer forms defining a smooth CI X ⊂ P^N_Q of codimension c, decide whether X contains a line defined over Q. Then LINE_c(Q) is Turing-equivalent to Hilbert's tenth problem over Q, and so it is undecidable, since Z is Diophantine in Q (Bhargava–Burungale, arXiv:2611.16130). The same holds for the variant where a rational point of X is supplied with X.

*Proof.* (≤) Q-lines of X are the Q-points of F(X), a projective Q-scheme whose equations are computable from those of X (elimination). Q-points of a projective scheme are the union of Q-points of finitely many affine charts, and a finite disjunction of Diophantine conditions over Q is Diophantine.
(≥) Start from the problem, Turing-equivalent to H10(Q) by Hexagon 2612.00619, of deciding whether a smooth hypersurface H ⊂ P^M_Q (with a supplied rational point) has a Q-line. Compute W := F(H) (a projective Q-scheme with W(Q) = Q-lines of H). Run the construction of Theorem A over K = Q, effectively: compute the Segre–Veronese S ≅ W × P¹ ⊂ P^{N_0} after re-embedding W so that N_0 ≥ κ(W) + 2 + c (κ(W) is computable from a primary decomposition of the tangent-dimension strata), then enumerate degrees and integer tuples (G_1,…,G_c) ∈ ∏ I_S(d_j). For each tuple, decide by Gröbner bases whether X = V(G) is smooth of dimension N_0 − c (Jacobian criterion) and whether the saturated ideal of F(X) in Plücker coordinates equals that of F(S). By Theorem A a dense open set of tuples succeeds in all large degrees, and integer points are Zariski dense, so the search halts. The output X is a smooth CI of codimension c with F(X) ≅ W over Q, hence with Q-lines in bijection with Q-lines of H.
Supplied rational point. Fix p ∈ P^{N_0}(Q) ∖ S and replace I_S by I_{S∪{p}} throughout. Lemma A.1 applies verbatim: p is a reduced isolated point of S ∪ {p}, so e_p = 0, κ(S ∪ {p}) = κ(S), and the conormal space at p is all of T*_p P^{N_0}. For F(V(G_1)) = W: for a line L ∌ p with L ⊄ S, I_{S∪p}(d) and I_S(d) have the same image in H⁰(O_L(d)) for d large (I_{S∪p}(d) ⊇ I_S(d−1)·{linear forms vanishing at p}, and those linear forms restrict to all of H⁰(O_L(1)) when p ∉ L). So the count of [SB, Thm C(iii)] over these lines is unchanged. Lines through p lose at most one condition but form a family of dimension N_0 − 1 < 2N_0 − 2, so the count still closes for d large. Hence X ∋ p, and the rest is as before. ∎

Over C (or any algebraically closed field) and over R, LINE_c is decidable (elimination, Tarski–Seidenberg). So the undecidability is arithmetic, and it holds in every fixed codimension, including the case c = 2, which is not covered by the hypersurface statement.

**Corollary E.1 (K₀).** For every infinite field K and every c ≥ 1, {[F(X)] : X smooth CI of codimension c over K} = {[W] : W projective over K} ⊂ K₀(Var_K). In particular these classes generate K₀(Var_K) as a group: every variety is a projective variety minus a closed subscheme of lower dimension, so classes of projective varieties generate. Under the hypotheses of Theorem D(2), [F(X)] is the class of a nonempty scheme of dimension ≥ n.

## 6. Remark on 2612.00710 (straight lines versus pseudolines)

Hexagon 2612.00710 states that the limiting maximum numbers of exchanges per site at level 10 are 307/97 for straight lines and 111/35 for pseudolines, and that the separation is strict at levels 11 and 12. Since 307/97 < 111/35, for each level k ∈ {10, 11, 12} and all sufficiently large n, no arrangement of n pseudolines attaining the pseudoline maximum at level k is stretchable. Stretchability is ∃R-complete (Mnëv; Shor), so this exhibits explicit extremal families on the non-stretchable side. CONDITIONAL on 2612.00710, which is declared primarily AI-generated and has not been checked by a human. We obtained no theorem linking these level counts to schemes of lines. (Lines in real arrangements are not lines on a variety of fixed degree; the only bridge we see is through Mnëv universality of realization spaces, which is stated here as a question, not a result.)

## 7. Open questions

1. **Degree threshold for non-reducedness in codimension ≥ 2.** For c ≥ 2 and n ≥ 3, what is the least Σ d_j (or which types) for which some smooth CI has non-reduced F? For hypersurfaces it is d = N (index 1). Theorem B rules out the cone mechanism that realises it. Conjecture: for c ≥ 2 the threshold is strictly above index 1.
2. **Reducedness for index ≥ 2 in codimension ≥ 2** (a CI analogue of Yu's Cor. 6.4): is F(X) reduced, lci, of pure dimension n + i − 3 for every smooth CI with Σ d_j ≤ N − 1? This would follow from a CI version of the Debarre–de Jong bound dim{x : dim C_x ≥ i − 2 + k} ≤ n − k.
3. **Exact universality threshold.** The least deg X (or Σ d_j) for which F(X) ≅ W is possible, between dim X (Theorem D(4)) and the degrees of Theorem A.
4. **Minimal dimension.** Is n ≥ 2 + ⌈e/2⌉ (Corollary C.1) attained in codimension ≥ 2, or does Theorem B force n ≥ κ(W) + 2 there?
5. **Pseudolines.** Are realization spaces of level-k extremal straight-line arrangements Mnëv-universal?
