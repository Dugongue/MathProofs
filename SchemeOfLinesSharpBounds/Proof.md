# Degree and dimension bounds for schemes of lines on smooth hypersurfaces

Status: **informal written proofs, not independently audited, not refereed.** Section 7 lists what is not closed; Section 8 separates prior art from what is written up here.

Context: hexagon:2612.00619 proves that every projective scheme over an infinite field is the full scheme of lines F₁(X) of a smooth hypersurface X. This note asks how small the ambient dimension N and the degree d can be, and where non-reduced F₁ first appears.

## 0. Summary

- **Smallest (N,d) with non-reduced F₁: (4,4). Classical** (Fermat quartic threefold).
- **Theorem A**: at any line on a smooth degree-d hypersurface in P^N (d ≥ 3), F₁ has embedding dimension ≤ 2N−6 and needs ≤ d−3 local equations. Both bounds are attained, simultaneously.
- **Theorem B**: over C, F₁ of a smooth hypersurface can be non-reduced **exactly when d ≥ N ≥ 4**. Existence for all d ≥ N ≥ 4 is proved here. Impossibility is proved here for N ≤ 3, d ≤ 3 and d = 4; for 5 ≤ d ≤ N−1 it is **prior art: C. Yu, arXiv:2610.38812, Cor. 6.4** (preprint).
- **Theorem C**: effective form of the existence theorem. No padding coordinates are needed; N = (r+1)(r+2)−1 with an explicit degree, and N can be lowered to κ(W)+3 (= 2 dim W + 3 for smooth W).
- **Theorem D**: necessary conditions N ≥ 3 + ⌈e/2⌉, d ≥ r+3, d ≥ 2N−3+r−e, with the cases where upper and lower bounds meet.
- **Theorem E** (§5a): for smooth curves the minimal N is **5**, except P¹ ⊔ P¹ (N = 3), the Fano curves of quartic threefolds (N = 4, genus 801), and possibly curves coming from threefolds of degree ≥ 6, whose components must have genus 1 + dg(d²−4d+5)/(2(d−3)) ≥ 86 (whether any such threefold exists is open). Quintic threefolds are excluded by a parity argument on 2875.
- **Theorem F** (§5b): further necessary conditions in degree ≥ 6. The two smallest cases (d,g) = (6,4), (7,4) are excluded; for g < d the swept surface cannot have ordinary singularities. **Whether F₁ can be a smooth curve in degree ≥ 6 is still open**; §5b lists the mechanisms tried.
- **Theorem G** (§5c): the cone-deformation lead. At leading order a non-conical curve near a cone curve is a family of lines with contact ≥ d−1 along a plane section of a surface (lines on a monoid). Such families need hyperflexes on the plane curve {g = 0} (none for general g), and for d ≥ 6 they never exist when the tangent planes along the section are concurrent, which kills every Dwork-type deformation, Fermat included. The d = 5 case of the same analysis reproduces the Dwork pencil. The reduction itself is formal; the remaining case, non-concurrent tangent planes on curves with hyperflexes, is settled by Theorem H.
- **Theorem H** (§5d): that case has solutions. For binary forms B, f of degree d ≥ 4 with distinct roots and a linear form l, the threefold B(x₀,x₁) + f(y₂,y₃) = D_d(y₄, x₀·l(y₂,y₃)), where D_d(α+β, αβ) = α^d + β^d, is smooth for general data (x₀^d + x₁^d + y₂^d + y₃^d = D_d(y₄, λx₀y₂) is smooth iff λ^d ≠ 1) and carries a non-conical curve of lines of genus 1 + d²(d−2) sweeping a surface of degree 2d², with general normal bundle O ⊕ O(3−d). So smooth threefolds of every degree carry non-conical curves of lines (d = 6: genus 145, degree 72). But F₁ is singular at 2d²(d−1) pencil-type lines of the family, which is exactly the defect in the genus formula of Theorem E, so these are not examples of F₁ being a smooth curve.
- **Not closed**: the exact minimal N for a given W between the bounds of C and D in dimension ≥ 2 and for fat points; for curves only the question whether F₁ can be a smooth curve in degree ≥ 6; and an additive term in the degree bound.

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
| smooth of dimension n | n+3 | 2n+3 | n+3 attained by Gr(2,m+1) (lines in a P^m ⊂ X, N = 2m+1); for curves **N = 5** outside a sparse set of genera (Theorem E); open for n ≥ 2 |

Degree, for fixed N and zero-dimensional local complete intersection W: 2N−3 ≤ d_min ≤ 2N−2+ℓ.

## 5a. Theorem E (smooth curves: the exact minimal N)

Over C. For a smooth projective curve W (possibly disconnected) put N_min(W) := least N such that W ≅ F₁(X) for a smooth hypersurface X ⊂ P^N. Theorem C.2 gives N_min(W) ≤ 5 for every W. N ≤ 2 gives nothing; N = 3 gives only P¹ ⊔ P¹ (smooth quadric; d = 1 gives P²^∨, d ≥ 3 gives finite schemes). So everything is decided in P⁴, where d ≥ 4 is forced (d ≤ 3 gives dim F₁ ≥ 2).

**Theorem E.** Let X ⊂ P⁴ be a smooth threefold of degree d ≥ 4 and W a connected component of F₁(X) that is a smooth curve (F₁ reduced along W), of genus γ. Let π: P = P(U|_W) → W be the universal line, ν: P → X, h = ν^*H, f a fibre, D = h² = deg(U^∨|_W).
1. Every L ∈ W has N_{L/X} = O ⊕ O(3−d). ν is an immersion and is the normalisation of its image S, and S = X ∩ G for a hypersurface G of some degree g, so D = dg.
2. **Genus formula.** 2(d−3)(γ−1) = dg(d²−4d+5).
3. The conductor of ν is an effective non-zero divisor C ≡ (d+g−3)h − (dg+2γ−2)f. Hence each line of W meets d+g−3 other lines of W (with multiplicity), and h·C > 0 gives **g > 3 + 2/(d−3)**. Integrality of γ gives **(d−3) | 3g**.
4. If the triple-point locus of ν is finite, the number t of triple points of S satisfies 6(d−3)t = dg[(d−3)g² − 3(3d−7)g − 2(d−3)(d²−5)], so the bracket is ≥ 0.
5. d = 4: F₁(X) is connected for every X (Debarre–Manivel), so W = F₁(X), g = 80, γ = 801, and each line meets 81 others.
6. d = 5: g is even and W contributes 25g = 2γ−2 to the virtual number 2875. Hence **F₁ of a smooth quintic threefold is never a smooth curve**, and if F₁(X) is smooth with n₀ isolated lines then n₀ ≡ 25 (mod 50).

*Proof.* (1) T_{[L]}F₁ = H⁰(N_{L/X}) is 1-dimensional. With N_{L/X} = O(a) ⊕ O(b), a+b = 3−d ≤ −1, a,b ≤ 1, the only type with h⁰ = 1 is (0, 3−d) [type (1,2−d) has h⁰ = 2]. The tangent vector of W at L is the section of the O summand, which vanishes nowhere; dν at (L,x) is injective iff that section is non-zero at x. So ν is an immersion and S = ν(P) is a surface. If ν were not birational onto S, a general line of W would meet infinitely many others, so the lines of W would pairwise meet: concurrent (then ν contracts a curve, not an immersion) or coplanar (S a plane). X contains no plane: Pic X = Z·H (Lefschetz), so every surface in X has degree divisible by d. The same fact gives S ∈ |O_X(g)|, and ν is finite birational from a smooth surface, so it is the normalisation. h² = deg S = dg.
(2) The relative Euler sequence gives c₁(T_P) = 2h − (D+2γ−2)f, and c₂(T_P) = 4−4γ. c(ν^*T_X) = (1+h)⁵/(1+dh) = 1 + (5−d)h + (d²−5d+10)h². From 0 → T_P → ν^*T_X → N_ν → 0 with N_ν a line bundle: c₁(N_ν) = (3−d)h + (D+2γ−2)f and c₂(ν^*T_X) = c₂(T_P) + c₁(T_P)c₁(N_ν), i.e.
(d²−5d+10)D = 4−4γ + 2(3−d)D + (d−1)(D+2γ−2),
which simplifies to (d²−4d+5)D = 2(d−3)(γ−1).
(3) S is a Cartier divisor in X, so Gorenstein with ω_S = O_S(d+g−5), and ω_P = ν^*ω_S(−C) with C the conductor, effective. C ≡ (d+g−5)h − K_P = (d+g−3)h − (D+2γ−2)f; this is non-zero since C·f = d+g−3 > 0. h is ample (ν finite), so 0 < h·C = (d+g−4)D − (2γ−2) = D[g(d−3) − (3d−7)]/(d−3) by (2). Integrality: d²−4d+5 = (d−1)(d−3)+2, so γ−1 = dg(d−1)/2 + dg/(d−3), and dg ≡ 3g mod d−3.
(4) Kleiman's iteration formulas for an immersion of codimension 1: m₂ = ν^*ν_*[P] − c₁(N_ν) = C, m₃ = ν^*ν_*m₂ − 2c₁(N_ν)m₂, with deg m₃ = 6t (three preimages, factor 2 from the iteration; check on three general planes in P³: m₃ = 2 on each). deg ν^*ν_*C = g(h·C). Substituting E := D+2γ−2 = D(d−1)(d−2)/(d−3): deg m₃ = (d+g−3)(g+2d−6)D − (3g+4d−12)E, which is the stated expression.
(5) Debarre–Manivel: F₁ of any hypersurface of degree d in P^N is connected when min(2N−3−d, N−3) > 0. Then W = F₁(X) is the zero scheme of a regular section of Sym⁴U^∨ on Gr(2,5): Plücker degree c₅(Sym⁴U^∨)·σ₁ = 320 = 4g, and adjunction ω_W = O_W(5) gives 2γ−2 = 1600, agreeing with (2).
(6) (2) reads γ−1 = 25g/2. F₁(X) is the zero scheme of a section of Sym⁵U^∨ (rank 6) on Gr(2,5) (dim 6). If it is smooth, each connected component Z contributes ∫_Z c(Sym⁵U^∨)/c(N_{Z/G}) to c₆ = 2875: 1 for a reduced point, and for a curve c₁(Sym⁵U^∨|_W) − c₁(T_G|_W) + c₁(T_W) = 15D − 5D − (2γ−2) = 50g − 25g = 25g, a multiple of 50. So n₀ + 50·(integer) = 2875. ∎

Checks against known examples. General quartic threefold: γ = 801, degree 320, 81 incident lines, t = 276160. Dwork pencil of quintics (Candelas–de la Ossa–van Geemen–van Straten): two curves of genus 626 and 375 isolated lines; the formula gives g = 50 for each curve (ruled surfaces of degree 250), contribution 1250 each, 375 + 2·1250 = 2875, n₀ = 375 ≡ 25 mod 50, 52 incident lines, t = 77500.

**Corollary E (exact minimal N for smooth curves).** Let Γ_d := {1 + dg(d²−4d+5)/(2(d−3)) : g ≥ 4, (d−3) | 3g} for d ≥ 6. For a smooth projective curve W:
- N_min(W) = 3 iff W ≅ P¹ ⊔ P¹.
- N_min(W) = 4 iff W is the Fano curve of a smooth quartic threefold with smooth F₁ (then W is connected of genus 801; a family of dimension ≤ 45 inside the 2400-dimensional M₈₀₁), or W = F₁(X) for a smooth threefold of degree d ≥ 6 (then every component of W has genus in Γ_d).
- N_min(W) = 5 otherwise.

In particular **N_min(W) = 5 for P¹, for every elliptic curve, for every connected curve of genus ≤ 68, and for every curve with a component whose genus lies outside {801} ∪ ⋃_{d≥6} Γ_d**; the bound 2n+3 of Theorem C.2 is sharp for n = 1. No quintic threefold contributes. min Γ_6 = 69 (g = 4), Γ_6 = {1+17g}, min Γ_7 = 92, min Γ_8 = 149; if the triple-point locus is finite, (4) forces g ≥ 16 for d = 6, so genus ≥ 273.

**What stays open.** Whether any smooth threefold of degree d ≥ 6 in P⁴ has F₁ equal to a smooth curve (equivalently whether the d ≥ 6 clause of Corollary E is empty). Such an X would carry a non-conical ruled surface S = X∩G with S non-normal, the lines being isolated in the first-order sense despite expected dimension 5−d < 0. No example and no exclusion is known to us; Theorem H (§5d) gives non-conical curves of lines in every degree, but with F₁ singular at finitely many of them.

## 5b. Theorem F (degree ≥ 6: further necessary conditions; smooth F₁ still open)

Setting and notation of Theorem E; c := C·f = d+g−3, Δ := ν(C) = Sing S. Write C = C_vert + Σ m_iC_i with C_i horizontal, reduced, irreducible; n_i := C_i·f, δ_i := h·C_i. So Σ m_in_i = c and Σ m_iδ_i ≤ h·C = dg[g(d−3) − (3d−7)]/(d−3).

**Theorem F.**
1. (Equivalent form of the genus formula.) For any immersed scroll ν: P → P⁴ the genus formula is c₂(N_ν^∨(d)) = 0, the numerical condition for a degree-d hypersurface through ν(P) to be smooth along it.
2. (Tangent hyperplane.) Every L ∈ W has a unique hyperplane H_L, the span of the tangent planes of S along L, and H_L is tangent to X at d−2 points of L (with multiplicity). Equivalently the Gauss image of L is a plane curve of degree d−1 with a (d−2)-fold point.
3. (Conductor on a line.) With p, q the normal gradients of G, F along L and l the direction of motion, C∩f = div(q∧p), a section of O_L(d+g−3).
4. (Secant bound.) If γ ≥ 1: a section component has δ_i ≥ 2, with δ_i = 2 only if W is hyperelliptic and the two conjugate lines meet on a fixed line; a component with n_i ≥ 2 has δ_i ≥ n_i + 2.
5. (g < d.) If g < d then G is singular along all of Δ, a general L meets Δ in at most g−1 points, so Σ n_i ≤ g−1 and **C is non-reduced** (Σ (m_i−1)n_i ≥ d−2): S does not have ordinary singularities. (For g = d and Δ connected, G − cF is singular along Δ for a constant c.)
6. (Exclusions.) **(d,g) = (6,4) and (7,4) do not occur.** Hence for d = 6: g ≥ 5; for d = 7: g ≥ 8; and for d = 6 either g ≥ 16 or S has non-ordinary singularities.

*Proof.* (1) c(N_ν) = (1+h)⁵/c(T_P) gives c₁(N_ν) = 3h + (D+2γ−2)f, c₂(N_ν) = 5D + 6γ − 6, so c₂(N_ν^∨(d)) = D(d²−4d+5) − (2γ−2)(d−3). The differential of F along ν(P) is a section of N_ν^∨(d), nowhere zero iff X is smooth along ν(P).
(2) The O summand of N_{L/X} ⊂ O(1)³ is a triple of linear forms l without common zero with l·q = 0; binary linear forms span 2 dimensions, so in suitable coordinates l = (l₁,l₂,0), and l₁q₁ + l₂q₂ = 0 forces q₁ = l₂r, q₂ = −l₁r with deg r = d−2. The hyperplane H_L ⊃ L dual to the third coordinate has X∩H_L singular exactly at the zeros of r.
(3) p and q take values in l^⊥ ⊂ N^∨_{L/P⁴}, a rank-2 bundle of determinant O(−3); q∧p ∈ H⁰(O_L(d+g−3)) vanishes exactly where X and G are tangent or G is singular, i.e. on L∩Δ; its degree equals C·f.
(4) δ_i = (deg of C_i → ν(C_i))·deg ν(C_i). A section with δ = 1 maps birationally to a line, so γ = 0. With δ = 2 it maps 2:1 to a line (a conic would again give γ = 0). If n_i ≥ 2, a general L meets Δ_i = ν(C_i) in n_i distinct points; Δ_i lies in no hyperplane T (else L ⊂ T for all L, S = X∩T, g = 1). A hyperplane through L and two further general points of Δ_i meets Δ_i in ≥ n_i + 2 points.
(5) ∇G = a∇F along Δ with a ∈ H⁰(Δ_red, O(g−d)) (∇F vanishes nowhere, and X∩G is singular on Δ); g < d gives a = 0. For a general plane Π ⊃ L write G∩Π = L + R, deg R = g−1. R passes through every point of L∩Sing G. If L ⊂ R for general Π, G is singular along L for all L, so X∩G is non-reduced, contradiction. So #(L∩Δ) ≤ g−1; for general L this number is Σ n_i, while Σ m_in_i = d+g−3 > g−1.
(6) (6,4): h·C = 8, c = 7, so Σ m_i(δ_i−n_i) ≤ 1; by (4) every component has δ_i − n_i ≥ 1, and ≥ 2 unless it is a section. So C_hor is a single reduced section, giving Σ m_in_i = 1 ≠ 7. (7,4): h·C = 14, c = 8, Σ n_i ≤ 3 by (5). Sections and bisections cost δ_i ≥ 2n_i, total ≥ 16 > 14; a trisection must be alone and 3 ∤ 8. Integrality ((d−3) | 3g) then gives g ≥ 8 for d = 7. The last claim: ordinary singularities force g ≥ d = 6 by (5), and then Theorem E.4 gives g ≥ 16. ∎

**Consequences for Corollary E.** min ⋃_{d≥6} Γ_d rises from 69 to **86** (d = 6, g = 5); next candidates 103 (6,6), 149 (8,5), 151 (9,4), 183 (7,8). So N_min(W) = 5 for every connected smooth curve of genus ≤ 85.

**Why existence is hard (mechanisms tried, with exchange rates).**
- *Count.* Lines with h⁰(N) ≥ 1 form a locus of codimension d−4 in the incidence variety, which naively suggests codimension ≈ 2d−8 for X carrying a curve of them. This is misleading: at a known example the tangent space to the locus is the kernel of H⁰(O_{P⁴}(d)) → H⁰(W, Sym^{d−5}U ⊗ ω_W), and for the Dwork pencil the target has dimension 626. The examples are sporadic, not generic.
- *Dwork mechanism.* For X_ψ = {Σ c_iL_i^d = ψ ΠL_i} lines are cut by Σ_i c_i m_{ij}^d = 0 (m_{ij} the Plücker-type brackets), and for odd d antisymmetry gives exactly one relation among these equations. That excess of 1 is what produces curves for d = 5 (expected dimension 0) and it is exactly d−5 short for d ≥ 6; the same holds for linear sections of higher-dimensional Dwork hypersurfaces.
- *Sums of powers.* For X = Σ_{i≤d+1} c_iL_i^d every line is a join of Fermat sub-loci; positive-dimensional families are cones.
- *Thom–Sebastiani.* A(x₀,x₁) + B(y) always has cone points, so F₁ is never a smooth curve; non-conical families would need a 1-parameter family of lines in P² cutting {B = 0} in projectively constant d-tuples, and for the binomial A this forces a cyclic-cover (pencil) structure, which is conical.
- *Cyclic covers x₄^d = f.* Equivalent to a smooth surface Y ⊂ P³ of degree d, containing no line, whose total-contact lines form a curve B (for d = 4 this is the flecnodal picture: R of degree 80, γ_B = 201). Necessary: O_Y(g) = O_Y(dZ) for the contact curve Z, 2γ_B−2 = g(d−1) + 2g/(d−3), g ≥ 3d + 2d/(d−3), and Z meets the double curve of the ruled surface R. A cyclic cover of a cyclic cover always has cones.
- *Symmetry.* A smooth hypersurface of degree ≥ 3 has finite automorphism group, so no family comes from a group orbit; quasi-homogeneous sextics (aI³ + bJ² on binary quartics) are singular along {I = J = 0}; generic Pfaffian threefolds are smooth but show no excess of lines.
- *Planes.* If G is a cone with vertex a point or is swept by planes Π_b, then X∩Π_b is d distinct lines and W → B is étale of degree d; the split form on G̃ is a norm from W, and it must descend through the non-normal locus of G (any two planes in P⁴ meet). No solution found.
- *Degeneration from cones.* On X₀ = A(x₀,x₁) + g(y) each cone curve is a double curve of F₁ with local ideal (α²u₂(β)), u₂ the second fundamental form of {g = 0}. The Dwork family is a deformation of this picture (2·250 = 50 cones × degree 5 × multiplicity 2). For d ≥ 6 a deformation X₀ + εH keeps a curve only if d−4 further equations α^a u_a + εc_a (3 ≤ a ≤ d−2) lie in the ideal of the first; no H found.

## 5c. Theorem G (deforming the cone curves; the degree-6 lead)

Setup. X₀ = {A(x₀,x₁) + g(y) = 0} ⊂ P⁴ of degree d, coordinates chosen so that A = x₁A′, A′(1,0) = 1; cone vertex p = (1,0;0), Y′ = {g = 0} ⊂ Π := P²_y smooth. A line near a cone line joins P = (1,a,u) and Q = (0,b,q), u ∈ C³/Cq. Write E_k for the coefficient of s^k t^{d−k} of F(sP+tQ).

**G0 (reduction; formal, not a theorem).** For F = A + g + H the equations E_d, E_{d−1} solve for a, b, which are of the size of H and enter E₀,…,E_{d−2} only at second order. Put H(x₀,0,y) = Σ x₀^j h_j(y), Φ := g + Σ_{j≥1} x₀^j h_j. With weights x₀ ↦ −1, h_j ↦ j, the leading part of E₀ = … = E_{d−2} = 0 is exactly:

> the line {(σ; q+σu)} ⊂ P³_{(x₀,y)} meets Y := {Φ = 0} at (0;q) with multiplicity ≥ d−1.

Equivalently these are the lines, off the singular point, of the **monoid** X′ = {x₀^{d−1}x₁ = Φ(x₀,y)} (one singular point, of multiplicity d−1), the limit of the smooth threefolds {x₁A′_t = Φ}. Call a **contact family** on (Y,Π) an irreducible curve B of pairs (Q,M), Q ∈ Y′ = Y∩Π, M ∋ Q a line with contact ≥ d−1 with Y at Q, B → Y′ dominant of degree e, the lines not concurrent. A non-conical curve of lines near a cone curve gives a contact family at leading order.

Graph form. In an affine chart (σ,ξ,ζ) with Y′: ζ = φ(ξ) and Y: ζ = φ(ξ) − Σ_{j≥1} σ^jκ_j(ξ), ψ := φ″, a line through (0,ξ,φ) with direction (1,μ,ν) has contact ≥ m+1 iff ν = φ′μ − κ₁ and Σ_{i+j=k} κ_j^{(i)}μ^i/i! = 0 for 2 ≤ k ≤ m (κ₀ := −φ):
- E₂: κ₂ = ψμ²/2 − κ₁′μ (μ is an asymptotic direction);
- E₃: κ₃ = (κ₁′μ²/2 − ψμ³/3)′;
- E₄: κ₄ = ψ″μ⁴/24 − κ₁‴μ³/6 − κ₂″μ²/2 − κ₃′μ.
Globally κ₁ is the section h₁|_{Y′} of O(d−1) (the tangent planes of Y along Y′), ψ is Hess(g)|_{Y′} up to a unit, and the κ_j are regular at every point of Y′ in a chart where Y′ is a graph.

**Theorem G.** Let Y ⊂ P³ have degree d ≥ 5 with Y′ = Y∩Π a smooth plane curve, and let B be a contact family. Let j_Q be the order of vanishing of Hess(g) at Q ∈ Y′ (Σ j_Q = 3d(d−2)); call Q a *hyperflex* if its tangent line has contact ≥ d−1 (j_Q ≥ d−3).
1. e ≤ 2, and the ruled surface R = ∪M agrees with Y to order d−2 along Y′ on each of its sheets.
2. If M_b ⊂ Π then M_b is the tangent line of Y′ at a hyperflex.
3. If e = 1, some M_b lies in Π. If e = 2, Σ_{hyperflexes} j_Q ≥ d(d−2). In particular **a curve Y′ without hyperflex carries no contact family**; for d = 6 one needs at least one tangent line with contact ≥ 5 (e = 1) or at least six (e = 2).
4. If the tangent planes of Y along Y′ are concurrent (κ₁ ≡ 0 after a translation; this includes every Φ even in x₀) and **d ≥ 6, there is no contact family**.
5. d = 5, κ₁ ≡ 0: a contact family exists iff h₃ ≡ 0 and h₂³ ≡ c·Hess(g) mod g with c ≠ 0. For g = Σy_i⁵ this gives h₂ = y₂y₃y₄, the Dwork pencil, with the two lines through (0;q) in directions u_i = ±κ q_i(q_{i+1}⁵ − q_{i+2}⁵)/(q₂q₃q₄)².

*Proof.* (1) E₂ is a quadratic equation for μ with leading coefficient ψ ≢ 0. Substituting Ξ = ξ + σμ(ξ) shows the graph of Y equals the graph of the sheet of R modulo σ^{d−1}.
(2) The contact condition is closed and Y contains no line of Π; contact of M_b ⊂ Π with Y at Q equals its contact with Y′.
(3) e = 1, no line in Π: each ruling meets Π once, transversally, so R∩Π = Y′ is reduced and deg R = d. A general plane section of R is then a plane curve of degree d and geometric genus (d−1)(d−2)/2, hence smooth; R is normal, and either the normalisation P_B → R is an isomorphism (impossible: K_R·f = d−4 ≠ −2) or it contracts a horizontal curve, i.e. R is a cone. e = 2: at a flex Q that is not a hyperflex both roots of E₂ are finite, so in ψμ² − 2βμ − 2κ₂ (β = κ₁′) both β and κ₂ vanish to order ≥ j_Q and the discriminant of the second fundamental form, a section of O_{Y′}(4d−8), vanishes to order ≥ 2j_Q. If it vanished identically, e = 1. So 2(3d(d−2) − J) ≤ 4d(d−2), J the hyperflex weight.
(4) With κ₁ = 0: κ₂ = ψμ²/2 and E₃ becomes κ₃ = −(2√2/3)(ρ^{3/2})′ with ρ := κ₂ψ^{−1/3} = h₂/Hess^{1/3}, a multivalued function on Y′. κ₃dξ is the Poincaré residue of h₃, a holomorphic 1-form; a function on a compact curve with holomorphic differential is constant. So h₃ ≡ 0, κ₂ = ρψ^{1/3} with ρ constant, ρ ≠ 0 (else μ = 0, a cone), and E₄ gives κ₄ = (ρ²/18)ψ^{−7/3}(4ψ′² − 3ψψ″), which has a pole of order j/3 + 2 with leading coefficient j(j+3) ≠ 0 at every flex. But κ₄ is regular and every smooth plane curve of degree ≥ 3 has a flex.
(5) For d = 5 only E₂, E₃ occur and the computation in (4) is reversible. For the Fermat quintic put u_i = q_iw_i, p_i = q_i⁵ (Σp_i = 0): the equations are Σp_iw_i = 0, 10Σp_iw_i² + cΠq = 0, 10Σp_iw_i³ + cΠq·Σw_i = 0, solved by w = θ(p₃−p₄, p₄−p₂, p₂−p₃), θ² = c/(90(Πq)⁴), using Σp₂(p₃−p₄)² = −9p₂p₃p₄ and Σp₂(p₃−p₄)³ ≡ 0 mod Σp_i (it is alternating of degree 4). ∎

**Consequences for degree 6 (given G0).**
- For a general sextic g, the cone curves of A(x₀,x₁) + g(y) do not deform to non-conical curves at leading order: g needs tangent lines of contact ≥ 5, a codimension-2 condition.
- The Dwork mechanism is dead for d ≥ 6 for every g, including Fermat: any deformation whose leading part is even in the vertex coordinate, or more generally keeps the tangent planes along Y′ concurrent, fails at the E₄ pole. (For d ≡ 2 mod 3 the Fermat curve still satisfies the E₃ condition with h₂ = (y₂y₃y₄)^{(d−2)/3}; E₄ is what kills it.)
- What is left: g with hyperflexes and h₁ not of the form D_wg. On the Fermat sextic with a torus-equivariant Φ the possible shapes are, up to permutation, g + c₁x₀y₂³y₃y₄ + c₂x₀²y₃²y₄², g + c₁x₀y₂²y₃²y₄ + c₃x₀³y₄³, and two shapes that are cyclic in y₄. The first two were tested by hand in the variables p_i = q_i⁶ and fail (the second exactly at p₂ = p₃, the first numerically at one asymmetric point; low assurance). The cyclic shapes and non-equivariant Φ are untested.
- Not done: making G0 rigorous (uniform control of the expansion, recentring when the leading part is a translated cone), and the second step from a contact family on the monoid back to a smooth X.

## 5d. Theorem H (the remaining case has solutions: explicit smooth threefolds with non-conical curves of lines, every degree)

**Contact families, general case.** Eliminating κ₁′ with E₂, the equations of §5c become
- κ₁′ = ψμ/2 − κ₂/μ, κ₃ = −(ψμ³/12 + κ₂μ/2)′, κ₄ = (ψμ⁴/24 + κ₂μ²/6)″.

For e = 1 the 4-jet of the ruled surface R is automatically regular wherever M ⊄ Π, so the only conditions sit at the hyperflexes Q_i where M_{Q_i} ⊂ Π. There μ has a pole of order p and regularity of κ₂, κ₃, κ₄ is equivalent to: ψμ, μ(ψμ² + 6κ₂), μ²(ψμ² + 4κ₂) regular. This forces j ≥ 3p, so p = 1 for sextics, and reduces to κ₁′ ≡ (3/4)ψμ mod ξ³. These local conditions are satisfiable, and in fact globally:

Let D_d(s,π) be the polynomial with D_d(α+β, αβ) = α^d + β^d (D₆ = s⁶ − 6s⁴π + 9s²π² − 2π³).

**Theorem H.** Let d ≥ 4, B(x₀,x₁) and f(y₂,y₃) binary forms of degree d with distinct roots, l(y₂,y₃) ≠ 0 a linear form, and
X = X_{B,f,l} := { B(x₀,x₁) + f(y₂,y₃) = D_d(y₄, x₀·l(y₂,y₃)) } ⊂ P⁴.
Put Y′ = {y₄^d = f(y₂,y₃)} ⊂ P², Γ = {B(x₀,x₁) = y₄^d} ⊂ P².
1. For every Q = (q₂,q₃,q₄) ∈ Y′ and every (κ,e) with B(κ,e) = 1, κ·l(q) = q₄, the line
 L_{Q,(κ,e)} = { (κβ, eβ, q₂, q₃, q₄+β) : β ∈ P¹ }
lies on X. These lines form a curve W ≅ Y′ ×_{P¹} Γ (Q ↦ (q₄ : l(q)), (x₀,x₁,y₄) ↦ (x₀ : y₄)), and they are **not concurrent**.
2. X is smooth iff there is no pair x* = (x₀*,x₁*), y* = (y₂*,y₃*) with ∂B/∂x₁(x*) = 0, D_vf(y*) = 0 (v the root of l) and (x₀*·l(y*))^d = B(x*)f(y*). So X is smooth for general (B,f,l). Example: **x₀^d + x₁^d + y₂^d + y₃^d = D_d(y₄, λx₀y₂) is smooth iff λ^d ≠ 1** (λ = 0 is Fermat).
3. For general data W is a smooth curve of genus 1 + d²(d−2), the swept surface has degree 2d² (so it is X∩G with deg G = 2d), and the general line has N_{L/X} = O ⊕ O(3−d): W is a generically reduced component of F₁(X).
4. Exactly 2d²(d−1) lines of W (the ramification of the two projections) are pencil-type, and F₁(X) is singular there. This number equals the defect D(d²−4d+5) − 2(d−3)(γ−1) of the genus formula of Theorem E, as it must (it counts the points where the universal line fails to be an immersion).

For d = 6: smooth sextic threefolds with a non-conical curve of lines of genus 145 sweeping a surface of degree 72, with 360 pencil-type lines. For d = 5: quintics with a curve of genus 76 and degree 50; for d = 4: a component of degree 32 and genus 33 of the Fano curve.

*Proof.* (1) On the line, y₂, y₃ are constant, y₄ = q₄ + β and x₀l(y) = κ l(q) β = q₄β, so the two "roots" are α = q₄ and β: D_d = q₄^d + β^d. Also B(κβ,eβ) = β^d and f = f(q) = q₄^d. Hence F ≡ 0. A common point of all lines would have to be the point β = ∞, namely (κ,e,0,0,1) (the lines have constant (y₂:y₃) elsewhere), and κ = q₄/l(q) is not constant on Y′.
(2) With α+β = y₄, αβ = π = x₀l: ∂D/∂s = d(α^d−β^d)/(α−β), ∂D/∂π = −d(α^{d−1}−β^{d−1})/(α−β). ∂F/∂y₄ = 0 gives α = β = 0 or α = ζβ, ζ^d = 1, ζ ≠ 1, β ≠ 0. In the first case the remaining equations give ∇B = 0, ∇f = 0, so all coordinates vanish. In the second ∂D/∂π = dβ^{d−2}/ζ, and the equations are ∂₁B = 0, ∂₀B = (dβ^{d−2}/ζ)l, ∇f = (dβ^{d−2}/ζ)x₀∇l; by Euler B = f = β^d and F = 0 follows. Normalising β = 1 leaves x = t x*, y = u y* with t^dB(x*) = 1 = u^df(y*) and t u x₀* l(y*) = ζ, which is solvable iff (x₀* l(y*))^d = B(x*)f(y*).
(3) W is a (1,1) hyperplane section of Y′×Γ ⊂ P²×P², so 2γ−2 = (1,1)·(d−2,d−2) = 2d²(d−2). The scroll is the join of the correspondence, of degree d·d + d·d. Normal bundle: with tangent vectors (κ,e,0,0,1), (0,0,q₂,q₃,q₄) and normal frame ∂/∂x₁, ∂/∂x₀, v, the normal gradients along L (α = q₄t, β = s, P₄ := (α^{d−1}−β^{d−1})/(α−β)) are
 (s^{d−1}b₁, s^{d−1}b₀ + d·t·l(q)·P₄, t^{d−1}c₃), b_i = ∂_iB(κ,e), c₃ = D_vf(q).
A linear syzygy must have middle coefficient proportional to s − q₄t (to kill the mixed monomials, using (β−α)P₄ = β^{d−1} − α^{d−1}); this gives a unique syzygy up to scalar, without common zero when b₁c₃ ≠ 0. So h⁰(N) = 1 and N = O ⊕ O(3−d).
(4) b₁ = 0 or c₃ = 0 makes one normal gradient vanish identically, so N ⊇ O(1): pencil-type, tangent space of dimension 2, while dim F₁ ≤ 1 (d ≥ 5; for d = 4 it is a point where F₁ is singular for the same reason). There are d(d−1) ramification points on each of Γ, Y′, each lying on d lines. The identity 2d²(d²−4d+5) − 2(d−3)d²(d−2) = 2d²(d−1) is elementary. ∎

**How this was found, and what it means.**
- It is the cone-deformation lead carried out exactly. For l = 0, X is the triple Thom–Sebastiani sum B + f − y₄^d with cones over Y′; l switches on h₁ = −d·l·y₄^{d−2}, which is not of the form D_wg. The base curve Y′ is cyclic, with d hyperflexes on y₄ = 0 whose tangents are concurrent, exactly the configuration Theorem G demands (e = 1, d plane points). The monoid model is x₀^{d−1}x₁ = D_d(y₄, x₀l) − f, where the lines have total contact; replacing x₀^{d−1}x₁ by any B keeps them, because on these lines (x₀,x₁) is proportional to a fixed vector.
- Mechanism: the hypersurface is the image of {α^d + β^d + … } under (α,β) ↦ (α+β, αβ); the lines are images of lines along which α is constant. The same works with x₀l replaced by any bilinear form xᵀMy.
- **Answer to the weak existence question: yes.** Smooth hypersurface threefolds of every degree d ≥ 4 carry non-conical one-parameter families of lines; for d ≥ 6 we had located no example before.
- **The strong question stays open**: on these X, F₁ is singular at the 2d²(d−1) pencil-type lines, so F₁(X) is not a smooth curve, and Corollary E is unchanged. What is now needed is a family without ramification, i.e. with defect 0 in the genus formula; in the present construction the defect is forced by Riemann–Hurwitz.
- Not checked: other lines on X_{B,f,l}, the scheme structure of F₁ at the special lines, irreducibility of W, and prior art for this family (no search was run for it).

## 6. Remarks and no-gos

1. **Cones never give reduced F₁.** For a cone over W ⊂ P^m with vertex p inside X, each ruling is pencil-type; F₁ carries a non-reduced structure on W with tangent spaces of twice the dimension. Cones produce non-reducedness (Theorem B.2); they cannot save ambient dimension for reduced W.
2. **The smoothness inequality is sufficient, not necessary, for S ⊂ smooth X.** S = X∩G violates it for N ≥ 4. So "N_min(W) = min_S κ(S)+1" is only an upper bound. Realising a smooth curve in P⁴ needs a non-normal complete-intersection ruled surface X∩G (as for the Fano curve of a quartic threefold); Theorem E shows this pins the genus, so almost no curve qualifies. There is no "general hypersurface through a scroll" construction in P⁴: the scroll must itself be X∩G.
3. **Thom–Sebastiani sums f(x)+g(y) do not give non-reducedness for d < N.** Join and cone families have dimension N−3 < 2N−3−d there and lie in the closure of covering components.
4. **A plane Λ ⊂ X ⊂ P⁶ (d = 5) with ∞² planes meeting it in lines** does not exist for F = Σx_iA_i(y)+B(x): it would need a 3-dimensional web of plane quartics containing a surface of fourth powers.
5. **Hyperplane sections with isolated singularities are useless for d < N**: all lines of a non-covering family would pass through finitely many points, giving dimension ≤ N−3.
6. Local equations at a pencil-type line in P⁴ (normal form F = x_a s^{d−1} + x_b t^{d−1} + Σ_{m≥2} x₁^m F_m(s,t) + R): the ideal is generated by the τ^a-coefficients, 2 ≤ a ≤ d−2, of Ψ(τ) = Σ_m F_m(τ,1)(ατ+β)^m, up to terms of order ≥ 4 from R. Writing F_m = Σ_j f_{m,j} s^j t^{d−m−j}, the coefficient f_{m,j} contributes C(m,k) α^k β^{m−k} to equation a = j+k. Interior windows give all of m^m; boundary windows give α^i(α,β)^{m−i}, β^i(α,β)^{m−i}, i ≤ 2.
7. **Curves of lines in P⁴, low g.** A swept surface S = X∩G with deg G ≤ 3 never carries a smooth reduced curve component of F₁ (Theorem E.3: g > 3 + 2/(d−3)). This excludes hyperplane sections (g = 1), quadric sections including rank-3 cones (g = 2), and cubic sections. The governing quantity is the conductor: h·C = dg[g(d−3) − (3d−7)]/(d−3) must be positive.
8. **Quintic threefolds with F₁ a smooth curve** do not exist, by parity (Theorem E.6). Any quintic with smooth F₁ keeps an odd multiple of 25 isolated lines.
9. **Cyclic covers x₄^d = f(y) with total-contact lines** were tried as a source of degree ≥ 6 examples and gave none (the candidate families were conical or forced G to be a cone). Sketch only, not a theorem.

## 7. Not closed

1. **Exact N_min(W).** Between max(dim W, ⌈e/2⌉)+3 and κ(W)+3. Smooth curves: settled by Theorem E up to one question, whether a smooth threefold of degree ≥ 6 in P⁴ can have F₁ a smooth curve (components of genus in Γ_d, ≥ 86 after Theorem F). Not resolved in §5b: neither an example nor an exclusion. Theorem H (§5d) produces non-conical curves of lines on smooth threefolds of every degree, but F₁ is singular at 2d²(d−1) lines there; an example needs a family with zero defect in the genus formula. Still unknown for fat points of embedding dimension 2 (4 vs 5) and for smooth W of dimension ≥ 2.
2. **Removing ℓ from the degree bound.** Needs the true codimension of {h : φ(h) = 0}, i.e. control of multisecant lines of S; conjecturally d ≥ 2N−3+max(1,ρ(W)) suffices for the product construction.
3. **Theorem B, 5 ≤ d ≤ N−1** rests on a preprint and is over C; the independent proof here covers only d ≤ 4. Positive characteristic is untouched.
4. Embedded components: none for d ≤ N, since F₁ is then a local complete intersection of pure expected dimension (d = 4 proved here; all d ≤ N by Yu, Cor. 6.4(i)). For d ≥ N+1 Theorem B only speaks of generic non-reducedness along a component.

## 8. Literature

- **C. Yu, arXiv:2610.38812 (2026, characteristic 0, preprint).** Thm 1.3: for smooth X, d ≤ N gives every component of F₁ of dimension 2N−d−3 (Debarre–de Jong); d ≥ N+1 gives every component ≤ N−3. Thm 1.4: m ≤ max{2y−d−1, N−3}. Cor. 1.5: d ≤ N−1 ⇒ the general line of every component is free. Cor. 6.4: d ≤ N ⇒ F₁ is a local complete intersection, Cohen–Macaulay; d ≤ N−1 ⇒ reduced; d ≤ N−2 ⇒ normal, integral. **This is the impossibility half of Theorem B for 5 ≤ d ≤ N−1.**
- **Fermat quartic threefold, 40 double curves**: Harris–Tschinkel, arXiv:math/9809015, Prop. 8.2 and following. Tennison (1974) and Collino not consulted.
- **Non-reducedness for general d ≥ N**: no source found stating it; Yu §5.2 uses the Fermat cones for sharpness of the dimension bound. Theorem B.2 is probably folklore.
- **Segre** (≤ 2k−2; 2k−3 ⇒ quadric or scroll over a curve, k ≥ 2): as recalled in Mezzetti–Portelli, arXiv:math/0003213.
- **Kleiman–Altman (1979)**: criterion max_e(e + dim Z_e) < N for a smooth hypersurface of large degree through Z, consulted only through secondary sources (arXiv:1510.04733, arXiv:1611.09092). The proof of Theorem C does the count directly.
- **Inputs to Theorem E.** Debarre–Manivel, arXiv:alg-geom/9611033, Thm 2.1(c): F_r(X) is connected for every X when min{δ, n−2r−s} > 0. Harris–Tschinkel, Lemma 8.1: c₅(Sym⁴U^∨) = 320σ₃,₂. Quartic threefolds: genus 801, smooth irreducible for general X, swept surface of degree 320, 81 incident lines, as recalled in Manin, Compositio Math. 85 (1993), §2.4(ii), citing Collino, Bloch–Murre, Tennison, Markushevich (originals not consulted; the number 81 not confirmed at source). Dwork pencil: Candelas–de la Ossa–van Geemen–van Straten, arXiv:1206.4961 (375 lines, two curves of genus 626, 375 + 2·1250 = 2875) and Mustaţă, arXiv:math/0311252 (Hilbert scheme fibre smooth, Plücker degree 250 per curve, swept surface of degree 500 for the two families together). The predicted 52 incident lines is stated in neither. Beheshti, "Lines on projective hypersurfaces", Thm 2.1: for d ≥ n−1 a family of lines sweeping a divisor is not uniruled (so γ ≥ 1; weaker than Theorem E).
- **Genus formula of Theorem E.2**: no published statement located. **Degree ≥ 6**: no non-conical one-parameter family of lines on a smooth threefold in P⁴ located, and no theorem excluding one; the only non-conical examples located in degree 5 are the Dwork pencil.
- **Universality for schemes of lines**: no result located other than hexagon:2612.00619. Theorems A, C, D have no located prior statement; A.1–A.2 are immediate from the normal sequence and likely folklore.
