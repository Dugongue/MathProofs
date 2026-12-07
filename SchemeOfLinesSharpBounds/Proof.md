# Degree and dimension bounds for schemes of lines on smooth hypersurfaces

Status: **informal written proofs, not independently audited, not refereed.** Section 7 lists what is not closed; Section 8 separates prior art from what is written up here.

Context: hexagon:2612.00619 proves that every projective scheme over an infinite field is the full scheme of lines F₁(X) of a smooth hypersurface X. This note asks how small the ambient dimension N and the degree d can be, and where non-reduced F₁ first appears.

## 0. Summary

- **Smallest (N,d) with non-reduced F₁: (4,4). Classical** (Fermat quartic threefold).
- **Theorem A**: at any line on a smooth degree-d hypersurface in P^N (d ≥ 3), F₁ has embedding dimension ≤ 2N−6 and needs ≤ d−3 local equations. Both bounds are attained, simultaneously.
- **Theorem B**: over C, F₁ of a smooth hypersurface can be non-reduced **exactly when d ≥ N ≥ 4**. Existence for all d ≥ N ≥ 4 is proved here. Impossibility is proved here for N ≤ 3, d ≤ 3 and d = 4; for 5 ≤ d ≤ N−1 it is **prior art: C. Yu, arXiv:2610.38812, Cor. 6.4** (preprint).
- **Theorem C**: effective form of the existence theorem. No padding coordinates are needed; N = (r+1)(r+2)−1 with an explicit degree, and N can be lowered to κ(W)+3 (= 2 dim W + 3 for smooth W).
- **Theorem D**: necessary conditions N ≥ 3 + ⌈e/2⌉, d ≥ r+3, d ≥ 2N−3+r−e, with the cases where upper and lower bounds meet.
- **Not closed**: the exact minimal N for a given W between the bounds of C and D (open already for a general smooth curve: 4 or 5), and an additive term in the degree bound.

## 1. Notation

k algebraically closed of characteristic 0 unless said otherwise. X ⊂ P^N a smooth hypersurface of degree d, F₁(X) ⊂ G = Gr(2,N+1) its scheme of lines, cut out by a section of Sym^d U^∨ (rank d+1, dim G = 2N−2), so every component has dimension ≥ 2N−3−d.

For a line L ⊂ X: 0 → N_{L/X} → O(1)^{N−1} → O(d) → 0, the last map given by the N−1 normal partials q_j = ∂_jF|_L ∈ H⁰(O_L(d−1)); smoothness along L ⟺ the q_j have no common zero. Write N_{L/X} = ⊕O(a_i), a_i ≤ 1, Σa_i = N−1−d, k₁ = #{a_i = 1}. T_{[L]}F₁ = H⁰(N_{L/X}), obstruction space H¹(N_{L/X}), χ = 2N−3−d.

V_L := span(q_j), dim V_L = N−1−k₁ ≥ 2 (a 1-dimensional V_L has a base point). So **k₁ ≤ N−3**. Geometrically O(1)^{k₁} ⊂ N_{L/X} is a P^{k₁+1} ⊃ L to which X is tangent along L. Call L **pencil-type** if k₁ = N−3 (V_L a base-point-free pencil); then N_{L/X} = O(1)^{N−3} ⊕ O(2−d).

L is *first type* if H¹(N_{L/X}) = 0, *second type* otherwise (some a_i ≤ −2).

For a point x of a scheme W: e_x = dim T_xW, r_x = minimal number of generators of the kernel of a minimal presentation k[[t₁..t_{e_x}]] → Ô_{W,x}. Both are invariant under W ↦ W × (smooth).

## 2. Theorem A (local bounds, sharp)

**Theorem A.** Let d ≥ 3, L ⊂ X, w = [L], e = e_w, r = r_w, o = h¹(N_{L/X}).
1. e ≤ 2N−6. For d ≥ 4 equality holds iff L is pencil-type.
2. r ≤ o = e − (2N−3−d) ≤ d−3, and o = d−3 iff L is pencil-type.
3. If (N−3)(N−2)/2 ≥ ⌈(d−3)/3⌉ there is a smooth X ⊂ P^N of degree d with a line where e = 2N−6 and r = d−3 at once.

*Proof.* (1) h⁰ = 2k₁ + k₀ with k₀ = #{a_i = 0}. If k₁ = N−3 the last summand is O(2−d), no sections: h⁰ = 2N−6. If k₁ ≤ N−4 then h⁰ ≤ 2(N−4)+2 with equality only if two summands are O, forcing degree N−4 = N−1−d, d = 3.

(2) F₁ is cut locally by d+1 equations in 2N−2 variables; the linear parts have rank 2N−2−e, so after elimination o = d+1−(2N−2−e) equations of order ≥ 2 in e variables remain: r ≤ o. With ν negative summands of total degree −s: k₁ − s = N−1−d, o = s − ν ≤ (k₁+d+1−N) − 1 ≤ d−3, equality iff k₁ = N−3, ν = 1.

(3) Coordinates (s,t; x_a,x_b; x₁..x_{N−3}), L = {x = 0}. Assign to pairs i ≤ j disjoint blocks b_{ij} ∈ {2,5,8,…} covering [2,d−2], and take

F = x_a s^{d−1} + x_b t^{d−1} + Σ x_i x_j s^{b_{ij}} t^{d−2−b_{ij}} + R,

R general in H⁰(J(d)), J = (x_a,x_b)·(x) + (x₁..x_{N−3})³. The system has base locus L, so F is smooth off L (Bertini); along L the normal partials are s^{d−1}, t^{d−1}, 0,…,0: smooth and pencil-type. A nearby line is x_• = λ_•(s,t), λ_i = α_i s + β_i t. The coefficients of s^d, s^{d−1}t, st^{d−1}, t^d of F restricted to the line have independent linear parts and eliminate λ_a, λ_b (which become O(2)). The coefficient of s^a t^{d−a}, 2 ≤ a ≤ d−2, has quadratic part read off from λ_iλ_j = α_iα_j s² + (α_iβ_j+α_jβ_i) st + β_iβ_j t²; R contributes order ≥ 3. Distinct pairs use distinct variables, so the d−3 quadratic leading forms are linearly independent; hence the d−3 equations are minimal generators: r = d−3, and e = 2N−6. ∎

Consequences. Degree 3: smooth (classical). **Degree 4: every singularity of F₁ is a hypersurface singularity** (r ≤ 1). In general a singularity type needing r equations cannot appear below degree r+3, and one of embedding dimension e cannot appear below N = 3+⌈e/2⌉; so no fixed N and no fixed d carries all singularity types. For N = 4: a quintic threefold can have a line where F₁ is k[[α,β]]/(α²+…, β²+…), of length 4 (d = 5, F₂ = s³ + t³ in the notation of Section 6, item 6).

## 3. Theorem B (where F₁ can be non-reduced)

NR := {(N,d) : some smooth X ⊂ P^N of degree d has a component of F₁(X) that is non-reduced at its generic point}.

**Theorem B.**
1. If N ≤ 3 or d ≤ 3, F₁(X) is smooth. (Any characteristic for N ≤ 3 and for d = 3.)
2. (N,d) ∈ NR for all d ≥ N ≥ 4.
3. If d = 4 and N ≥ 5, F₁(X) is reduced, of pure dimension 2N−7, for every smooth X.
4. (Descent.) If N > d and (N,d) ∈ NR then (N−1,d) ∈ NR. Hence for each d ≥ 4, {N : (N,d) ∈ NR} = [4, N*(d)] with N*(d) ≥ d, and N*(4) = 4.
5. (Yu, arXiv:2610.38812, Cor. 6.4, over C; preprint.) For d ≤ N−1, F₁(X) is reduced. Hence N*(d) = d and **NR = {(N,d) : d ≥ N ≥ 4}**.

Parts 1–4 are proved below and do not use Yu. Part 3 is the case d = 4 of part 5 with an independent proof. So (4,4) is the unique minimal element of NR, and at each N ≥ 4 the least degree with a non-reduced F₁ is exactly N.

*Proof of 1.* N = 3: N_{L/X} = O(2−d); d = 1,2 give the dual plane and two conics, d ≥ 3 gives h⁰ = 0, reduced points. d = 3, N ≥ 4: V_L is a base-point-free system of binary quadrics of dimension ≥ 2, so it contains a coprime pair q,q′, and lq + l′q′ fills the 4-dimensional space of cubics: H¹ = 0. d ≤ 2 standard.

*Proof of 2.* X = {x₀^d + x₁^d + g(y₂,…,y_N) = 0}, g general. Put Y′ = {g=0} ⊂ P^{N−2} (smooth, dim N−3), p_i = (ζ_i,1,0) the d points of X on Λ = {y=0}. Lines of X, by projection from Λ:
- (B_i) through p_i: exactly the cone lines ⟨p_i,(0,q)⟩, q ∈ Y′. Irreducible family ≅ Y′, dim N−3. [In the plane ⟨Λ,q⟩ the curve x₀^d+x₁^d+g(q)z^d contains a line through p_i only if g(q) = 0, and then only the cone line.]
- disjoint from Λ: graphs over lines M ⊂ P^{N−2} with g|_M = −(ℓ₀^d+ℓ₁^d). Either g|_M ∈ σ₂ (binary forms of rank ≤ 2, codimension d−3), or g|_M is a d-th power (codimension d−1, one extra parameter upstairs), or M ⊂ Y′ (codimension d+1, two extra parameters). For general g the incidence count gives family dimensions ≤ 2N−3−d, 2N−4−d, 2N−5−d.

For d ≥ N all of these are ≤ N−3, so each B_i is an irreducible component of F₁(X). At a cone line the normal partials are multiples of s^{d−1} and t^{d−1}: pencil-type, tangent space of dimension 2N−6 > N−3 (N ≥ 4) at *every* point of B_i. A scheme reduced at the generic point of a component is smooth on a dense open of it. So F₁(X) is non-reduced along B_i. ∎

(For N = d = 4 with g Fermat this is the 40 double curves of the Fermat quartic threefold.)

*Proof of 3.* Let Z be a component, L ∈ Z general, and suppose H¹(N_{L/X}) ≠ 0. Then L is not free, so (characteristic 0) the lines of Z do not cover X; let Y be the swept variety, y = dim Y ≤ N−2. dim Z ≥ 2N−7. Segre: a y-fold carries at most ∞^{2y−2} lines, with equality only for P^y, and ∞^{2y−3} only for quadrics and scrolls in P^{y−1} over a curve. So y = N−2 and dim Z ∈ {2y−2, 2y−3}.
- Y = P^{N−2} ⊂ X: impossible (a smooth hypersurface of degree ≥ 2 contains no P^m with m > (N−1)/2).
- Y a quadric: Y is a prime divisor on X, Pic X = Z·O(1) (dim X ≥ 4), so deg Y ∈ 4Z. No.
- Y swept by ∞¹ P^{N−3}: needs N−3 ≤ (N−1)/2, so N = 5 and a 1-parameter family of planes in a smooth quartic fourfold. But for a plane P in a smooth hypersurface of degree d ≥ 3 in P⁵, H⁰(N_{P/X}) = linear syzygies of three forms of degree d−1 ≥ 2 without common zero on P², a regular sequence, hence 0. No.

Hence every component is generically smooth of dimension χ = 2N−7; F₁ is then a local complete intersection, so Cohen–Macaulay, generically reduced, hence reduced. ∎

*Proof of 4.* Let Z ⊂ F₁(X) be generically non-reduced; its general line is second type (else F₁ is smooth there), so Z is not covering; Y, y ≤ N−2 as above, and c := dim Z + 1 − y ≥ 2N−2−d−y ≥ N−d ≥ 1 is the dimension of the family of Z-lines through a general point of Y. For a general hyperplane H, X′ = X∩H is smooth and Z′ = {L ∈ Z : L ⊂ H} is non-empty of dimension dim Z − 2 (through x ∈ Y∩H the Z-directions meet P(T_xH) in dimension c−1 ≥ 0). F₁(X′) = F₁(X) ∩ Gr(2,H), so near a general L ∈ Z′ (general in Z) the reduced structure of F₁(X′) is Z′. From 0 → N_{L/X′} → N_{L/X} → O(1) → 0: h⁰(N_{L/X′}) ≥ h⁰(N_{L/X}) − 2 > dim Z − 2 = dim Z′. So Z′ is generically non-reduced. Together with part 2 this gives the interval. ∎

**Remark.** By descent, NR = {d ≥ N ≥ 4} ⟺ (d+1,d) ∉ NR for every d ≥ 5. The argument of part 3 reaches d = 4; Yu's Theorem 1.4 (a family of lines of dimension m sweeping a y-fold has m ≤ max{2y−d−1, N−3}) gives all d at once, replacing Segre's bound 2y−2.

## 4. Theorem C (effective universality)

Let K be an infinite field, W ⊂ P^r_K closed (r ≥ 1), n = dim W, ideal sheaf generated in degrees ≤ δ by h forms. Put
- κ(W) := max_e (dim{x : e_x = e} + e); 2n ≤ κ(W) ≤ n + r; κ(W) = 2n for W smooth.
- ρ(W) := max_{(e,r)} (dim{x : (e_x,r_x) = (e,r)} + r − e); ρ(W) = 0 for W a local complete intersection; always ρ(W) ≤ n + h − r.

**Theorem C.**
1. With N = (r+1)(r+2) − 1 and ℓ = max(2, ⌈δ/2⌉): for every d ≥ ℓ + 2N − 3 + max(1, ρ(W)) there is a smooth X ⊂ P^N_K of degree d with F₁(X) ≅ W and universal line W × P¹. For W a local complete intersection: d ≥ ℓ + 2N − 2.
2. For every N′ ≥ κ(W) + 3 and all d ≫ 0 the same holds in P^{N′}. In particular N′ = 2n+3 for smooth W, N′ = 3 for finite reduced W, N′ = 4 for finite curvilinear W.

*Proof (differences from hexagon:2612.00619 only).* S = W × P¹ ⊂ P^N by O(2,1); F₁(S) = W is the argument of that paper with Veronese weight 2, and F₁(S) = Hilb^{t+1}(S, O_S(1)) is intrinsic to the polarized scheme.

(i) *No padding.* Smoothness of a general member of |I_S(d)| along S only needs the inequality dim S_e + e < N for all e (Kleiman–Altman): at z ∈ S the differentials of sections G_i·g (g(z) ≠ 0) fill the conormal space, of dimension N − e_z(S). Here κ(S) = κ(W)+2 ≤ n+r+2 ≤ N−1 for r ≥ 1. Extra normal coordinates are not needed.

(ii) *ℓ.* The Segre–Veronese ideal is generated by quadrics; I_W(2m) ⊠ O(m) is globally generated for 2m ≥ δ and its sections are restrictions of degree-m forms.

(iii) *Degree.* The genericity argument needs k = d − ℓ ≥ dim P, P = Proj Sym(I), I the ideal of F₁(S) in G. The fibre over x has dimension μ_x(I) − 1, and μ_x(I) = 1 off W, = 2N−2−e_x+r_x on W. So dim P = max(2N−2, 2N−3+ρ(W)).

(iv) *Projection.* A general projection S → P^{N′} is a closed immersion once N′ ≥ max(2 dim S + 1, κ(S)); the smoothness inequality needs N′ ≥ κ(S)+1 = κ(W)+3, which dominates. F₁ is unchanged because it is intrinsic to (S, O_S(1)). ℓ is no longer explicit, hence "d ≫ 0". ∎

Normal bundles in this construction are O^{e} ⊕ (negative): one normal direction per tangent direction. Pencil-type lines spend half a normal direction per tangent direction (Theorem A) but only produce ideals of a special polarized shape (Section 6, item 6).

## 5. Theorem D (necessary conditions) and where the bounds meet

**Theorem D.** If F₁(X) ≅ W for a smooth X ⊂ P^N of degree d ≥ 3, then with e = max e_x:
1. N ≥ 3 + ⌈e/2⌉;
2. d ≥ 2N − 3 + max_x (r_x − e_x), in particular d ≥ r_x + 3 for all x;
3. dim W ≤ 2N−6; and dim W ≤ N−3 when d ≥ N (Yu, Thm 1.3, over C: pure dimension N−3 for d = N, every component ≤ N−3 for d ≥ N+1).

(1),(2) are Theorem A. Comparison with Theorem C:

| W | lower bound on N | Theorem C | exact? |
|---|---|---|---|
| ≥ 2 reduced points | 3 | 3 | **N = 3** |
| finite curvilinear, non-reduced | 4 | 4 | **N = 4** |
| finite, embedding dimension e ≥ 2 | 3+⌈e/2⌉ | e+3 | lower bound attained by F₁ of the first-order neighbourhood of a line in P^m (e = 2m−2, N = m+2); upper bound attained for e = 1; in general open |
| smooth of dimension n | n+3 | 2n+3 | n+3 attained by Gr(2,m+1) (lines in a P^m ⊂ X, N = 2m+1); in general open, already for curves (4 or 5) |

Degree, for fixed N and zero-dimensional local complete intersection W: 2N−3 ≤ d_min ≤ 2N−2+ℓ.

## 6. Remarks and no-gos

1. **Cones never give reduced F₁.** For a cone over W ⊂ P^m with vertex p inside X, each ruling is pencil-type; F₁ carries a non-reduced structure on W with tangent spaces of twice the dimension. Cones produce non-reducedness (Theorem B.2); they cannot save ambient dimension for reduced W.
2. **The smoothness inequality is sufficient, not necessary, for S ⊂ smooth X.** S = X∩G violates it for N ≥ 4. So "N_min(W) = min_S κ(S)+1" is only an upper bound. Realising a smooth curve in P⁴ needs a non-normal complete-intersection ruled surface X∩G (as for the Fano curve of a quartic threefold); existence for arbitrary curves is open.
3. **Thom–Sebastiani sums f(x)+g(y) do not give non-reducedness for d < N.** Join and cone families have dimension N−3 < 2N−3−d there and lie in the closure of covering components.
4. **A plane Λ ⊂ X ⊂ P⁶ (d = 5) with ∞² planes meeting it in lines** does not exist for F = Σx_iA_i(y)+B(x): it would need a 3-dimensional web of plane quartics containing a surface of fourth powers.
5. **Hyperplane sections with isolated singularities are useless for d < N**: all lines of a non-covering family would pass through finitely many points, giving dimension ≤ N−3.
6. Local equations at a pencil-type line in P⁴ (normal form F = x_a s^{d−1} + x_b t^{d−1} + Σ_{m≥2} x₁^m F_m(s,t) + R): the ideal is generated by the τ^a-coefficients, 2 ≤ a ≤ d−2, of Ψ(τ) = Σ_m F_m(τ,1)(ατ+β)^m, up to terms of order ≥ 4 from R. Writing F_m = Σ_j f_{m,j} s^j t^{d−m−j}, the coefficient f_{m,j} contributes C(m,k) α^k β^{m−k} to equation a = j+k. Interior windows give all of m^m; boundary windows give α^i(α,β)^{m−i}, β^i(α,β)^{m−i}, i ≤ 2.

## 7. Not closed

1. **Exact N_min(W).** Between max(dim W, ⌈e/2⌉)+3 and κ(W)+3. Unknown already for a general smooth curve (4 vs 5) and for fat points of embedding dimension 2 (4 vs 5).
2. **Removing ℓ from the degree bound.** Needs the true codimension of {h : φ(h) = 0}, i.e. control of multisecant lines of S; conjecturally d ≥ 2N−3+max(1,ρ(W)) suffices for the product construction.
3. **Theorem B, 5 ≤ d ≤ N−1** rests on a preprint and is over C; the independent proof here covers only d ≤ 4. Positive characteristic is untouched.
4. Embedded components: none for d ≤ N, since F₁ is then a local complete intersection of pure expected dimension (d = 4 proved here; all d ≤ N by Yu, Cor. 6.4(i)). For d ≥ N+1 Theorem B only speaks of generic non-reducedness along a component.

## 8. Literature

- **C. Yu, arXiv:2610.38812 (2026, characteristic 0, preprint).** Thm 1.3: for smooth X, d ≤ N gives every component of F₁ of dimension 2N−d−3 (Debarre–de Jong); d ≥ N+1 gives every component ≤ N−3. Thm 1.4: m ≤ max{2y−d−1, N−3}. Cor. 1.5: d ≤ N−1 ⇒ the general line of every component is free. Cor. 6.4: d ≤ N ⇒ F₁ is a local complete intersection, Cohen–Macaulay; d ≤ N−1 ⇒ reduced; d ≤ N−2 ⇒ normal, integral. **This is the impossibility half of Theorem B for 5 ≤ d ≤ N−1.**
- **Fermat quartic threefold, 40 double curves**: Harris–Tschinkel, arXiv:math/9809015, Prop. 8.2 and following. Tennison (1974) and Collino not consulted.
- **Non-reducedness for general d ≥ N**: no source found stating it; Yu §5.2 uses the Fermat cones for sharpness of the dimension bound. Theorem B.2 is probably folklore.
- **Segre** (≤ 2k−2; 2k−3 ⇒ quadric or scroll over a curve, k ≥ 2): as recalled in Mezzetti–Portelli, arXiv:math/0003213.
- **Kleiman–Altman (1979)**: criterion max_e(e + dim Z_e) < N for a smooth hypersurface of large degree through Z, consulted only through secondary sources (arXiv:1510.04733, arXiv:1611.09092). The proof of Theorem C does the count directly.
- **Universality for schemes of lines**: no result located other than hexagon:2612.00619. Theorems A, C, D have no located prior statement; A.1–A.2 are immediate from the normal sequence and likely folklore.
